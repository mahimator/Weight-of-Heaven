"""
Repair and re-export all character GLBs from their editable Blender sources.

Run from the repository root:
    blender --background --python tools/asset-build/reexport_characters.py

The original character GLBs were exported with only the armature selected.
This script exports both the skinned meshes and their armature, and creates
separate Idle and Walk NLA clips for the shared character skeleton.
"""
from pathlib import Path
import math
import bpy

ROOT = Path(__file__).resolve().parents[2]
SOURCE_DIR = ROOT / "assets" / "models" / "characters" / "source"
EXPORT_DIR = ROOT / "assets" / "models" / "characters" / "exports"
EXPORT_DIR.mkdir(parents=True, exist_ok=True)


def _add_nla_action(armature, name, build_keys, frame_end=30):
    animation_data = armature.animation_data_create()
    animation_data.action = None

    action = bpy.data.actions.new(name)
    animation_data.action = action
    scene = bpy.context.scene
    scene.frame_start = 1
    scene.frame_end = frame_end

    build_keys(armature, scene, frame_end)

    track = animation_data.nla_tracks.new()
    track.name = name
    track.strips.new(name, 1, action)
    animation_data.action = None


def _build_idle(armature, scene, frame_end):
    hips = armature.pose.bones.get("mch::hips")
    if hips is None:
        return
    for frame in range(1, frame_end + 1):
        scene.frame_set(frame)
        phase = (frame - 1) / float(frame_end - 1)
        hips.location.z = math.sin(phase * 2.0 * math.pi) * 0.008
        hips.keyframe_insert(data_path="location", index=2, frame=frame)


def _build_walk(armature, scene, frame_end):
    thigh_l = armature.pose.bones.get("mch::thigh.L")
    thigh_r = armature.pose.bones.get("mch::thigh.R")
    shin_l = armature.pose.bones.get("mch::shin.L")
    shin_r = armature.pose.bones.get("mch::shin.R")
    if not all((thigh_l, thigh_r, shin_l, shin_r)):
        return

    for frame in range(1, frame_end + 1):
        scene.frame_set(frame)
        phase = (frame - 1) / float(frame_end - 1)
        swing = math.sin(phase * 2.0 * math.pi) * 0.35
        thigh_l.rotation_euler.x = swing
        thigh_r.rotation_euler.x = -swing
        shin_l.rotation_euler.x = -swing * 0.6
        shin_r.rotation_euler.x = swing * 0.6
        for bone in (thigh_l, thigh_r, shin_l, shin_r):
            bone.keyframe_insert(data_path="rotation_euler", frame=frame)


sources = sorted(SOURCE_DIR.glob("*.blend"))
if not sources:
    raise SystemExit(f"No character .blend files found in {SOURCE_DIR}")

success = []
failed = []

for source in sources:
    try:
        bpy.ops.wm.open_mainfile(filepath=str(source))
        mesh_objects = [obj for obj in bpy.context.scene.objects if obj.type == "MESH"]
        armatures = [obj for obj in bpy.context.scene.objects if obj.type == "ARMATURE"]

        if not mesh_objects or not armatures:
            failed.append((source.name, "source scene needs at least one mesh and one armature"))
            continue

        armature = armatures[0]
        for mesh in mesh_objects:
            has_modifier = any(
                modifier.type == "ARMATURE" and modifier.object == armature
                for modifier in mesh.modifiers
            )
            if not has_modifier:
                modifier = mesh.modifiers.new(name="CharacterRig", type="ARMATURE")
                modifier.object = armature

        _add_nla_action(armature, armature.name + "_Idle", _build_idle)
        _add_nla_action(armature, armature.name + "_Walk", _build_walk)
        bpy.context.scene.frame_set(1)

        bpy.ops.object.select_all(action="DESELECT")
        for obj in mesh_objects + armatures:
            obj.select_set(True)
        bpy.context.view_layer.objects.active = armature

        output = EXPORT_DIR / f"{source.stem}.glb"
        bpy.ops.export_scene.gltf(
            filepath=str(output),
            export_format="GLB",
            use_selection=True,
            export_skins=True,
            export_animations=True,
            export_nla_strips=True,
            export_apply=False,
        )

        if output.exists() and output.stat().st_size > 0:
            success.append((source.name, output.stat().st_size, len(mesh_objects)))
        else:
            failed.append((source.name, "export did not create a non-empty GLB"))

    except Exception as exc:
        failed.append((source.name, repr(exc)))

print("\nCHARACTER RE-EXPORT SUMMARY")
for name, size, mesh_count in success:
    print(f"OK  {name}: {mesh_count} mesh(es), {size:,} bytes")
for name, reason in failed:
    print(f"FAIL {name}: {reason}")
print(f"Completed: {len(success)} succeeded, {len(failed)} failed.")

if failed:
    raise SystemExit(1)
