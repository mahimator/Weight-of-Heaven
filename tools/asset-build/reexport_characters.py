"""
Re-export the character source scenes with their mesh AND armature selected.

Run from the repository root:
    blender --background --python tools/asset-build/reexport_characters.py

The first asset builder exported only the armature object. That produced GLBs
with skeletons and animation data but no visible mesh. This script repairs the
exports from the editable .blend source files without modifying those sources.
"""
from pathlib import Path
import bpy

ROOT = Path(__file__).resolve().parents[2]
SOURCE_DIR = ROOT / "assets" / "models" / "characters" / "source"
EXPORT_DIR = ROOT / "assets" / "models" / "characters" / "exports"
EXPORT_DIR.mkdir(parents=True, exist_ok=True)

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
