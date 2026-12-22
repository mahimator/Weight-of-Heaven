"""
Generate a reusable PS1/PSX modular environment starter kit.

Run from the repository root:
    blender --background --python tools/asset-build/build_environment_kit.py

Exports editable .blend sources and Godot-ready .glb files into:
    assets/models/environments/source/
    assets/models/environments/exports/
"""
from pathlib import Path
import bpy
import bmesh
from mathutils import Vector

ROOT = Path(__file__).resolve().parents[2]
SOURCE_DIR = ROOT / "assets" / "models" / "environments" / "source"
EXPORT_DIR = ROOT / "assets" / "models" / "environments" / "exports"
SOURCE_DIR.mkdir(parents=True, exist_ok=True)
EXPORT_DIR.mkdir(parents=True, exist_ok=True)


def reset_scene():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete(use_global=False)
    for collection in (bpy.data.meshes, bpy.data.materials):
        for item in list(collection):
            collection.remove(item)


def add_box(bm, center, size):
    result = bmesh.ops.create_cube(bm, size=1.0)
    cx, cy, cz = center
    sx, sy, sz = size
    for vert in result["verts"]:
        vert.co = Vector((
            cx + vert.co.x * sx,
            cy + vert.co.y * sy,
            cz + vert.co.z * sz,
        ))


def add_cylinder(bm, center, radius, depth, segments=6):
    result = bmesh.ops.create_cone(
        bm,
        segments=segments,
        radius1=radius,
        radius2=radius,
        depth=depth,
        cap_ends=True,
        cap_tris=False,
    )
    offset = Vector(center)
    for vert in result["verts"]:
        vert.co += offset


def create_material(name, color):
    material = bpy.data.materials.new(name)
    material.diffuse_color = (*color, 1.0)
    material.use_nodes = True
    bsdf = material.node_tree.nodes.get("Principled BSDF")
    if bsdf:
        bsdf.inputs["Base Color"].default_value = (*color, 1.0)
        bsdf.inputs["Roughness"].default_value = 0.95
    return material


def build_asset(asset_id, mesh_builder, color):
    reset_scene()
    bm = bmesh.new()
    mesh_builder(bm)
    mesh = bpy.data.meshes.new(asset_id + "_Mesh")
    bm.to_mesh(mesh)
    bm.free()
    mesh.update()

    obj = bpy.data.objects.new(asset_id, mesh)
    bpy.context.collection.objects.link(obj)
    mesh.materials.append(create_material(asset_id + "_Material", color))

    # Geometry is authored with its base at Z=0, keeping the origin on the floor.
    obj.location = (0.0, 0.0, 0.0)
    bpy.ops.object.select_all(action="DESELECT")
    obj.select_set(True)
    bpy.context.view_layer.objects.active = obj

    source_path = SOURCE_DIR / (asset_id + ".blend")
    export_path = EXPORT_DIR / (asset_id + ".glb")

    bpy.ops.wm.save_as_mainfile(filepath=str(source_path))
    bpy.ops.export_scene.gltf(
        filepath=str(export_path),
        export_format="GLB",
        use_selection=True,
        export_apply=False,
    )

    print(
        f"OK {asset_id}: {len(mesh.vertices)} vertices, "
        f"{len(mesh.polygons)} faces -> {export_path}"
    )


def domestic_wall(bm):
    add_box(bm, (0, 0, 1.5), (4.0, 0.22, 3.0))
    add_box(bm, (0, -0.14, 0.12), (4.0, 0.08, 0.24))
    add_box(bm, (0, 0.14, 2.88), (4.0, 0.08, 0.24))


def floor_tile(bm):
    add_box(bm, (0, 0, 0.10), (2.0, 2.0, 0.20))
    add_box(bm, (0, 0, 0.215), (1.92, 1.92, 0.03))


def corridor_wall(bm):
    add_box(bm, (0, 0, 1.5), (3.5, 0.25, 3.0))
    add_box(bm, (-1.68, -0.17, 0.08), (0.14, 0.10, 0.16))
    add_box(bm, (1.68, -0.17, 0.08), (0.14, 0.10, 0.16))


def arch_module(bm):
    add_box(bm, (-1.35, 0, 1.5), (0.42, 0.55, 3.0))
    add_box(bm, (1.35, 0, 1.5), (0.42, 0.55, 3.0))
    add_box(bm, (0, 0, 2.83), (3.12, 0.55, 0.42))
    add_box(bm, (0, 0.02, 2.52), (1.9, 0.52, 0.18))


def column_module(bm):
    add_box(bm, (0, 0, 0.12), (0.9, 0.9, 0.24))
    add_cylinder(bm, (0, 0, 1.45), 0.28, 2.5, 6)
    add_box(bm, (0, 0, 2.78), (0.82, 0.82, 0.24))


def stair_segment(bm):
    for index in range(4):
        height = 0.22 * (index + 1)
        depth = 0.56
        center_y = -0.84 + index * 0.56
        add_box(
            bm,
            (0, center_y, height * 0.5),
            (2.2, depth, height),
        )


def bridge_segment(bm):
    add_box(bm, (0, 0, 0.18), (4.0, 2.0, 0.36))
    add_box(bm, (0, -0.92, 0.82), (4.0, 0.16, 1.28))
    add_box(bm, (0, 0.92, 0.82), (4.0, 0.16, 1.28))
    for x in (-1.5, 0.0, 1.5):
        add_box(bm, (x, -0.92, 0.25), (0.16, 0.18, 0.5))
        add_box(bm, (x, 0.92, 0.25), (0.16, 0.18, 0.5))


def cliff_block(bm):
    add_box(bm, (0, 0, 0.65), (2.6, 2.4, 1.3))
    add_box(bm, (-0.58, -0.1, 1.48), (1.45, 1.8, 0.72))
    add_box(bm, (0.66, 0.28, 1.25), (1.35, 1.45, 0.85))
    add_box(bm, (0.05, 0.25, 1.93), (0.92, 1.0, 0.58))


def retaining_wall(bm):
    add_box(bm, (0, 0, 0.55), (3.6, 0.55, 1.1))
    for index in range(4):
        x = -1.35 + index * 0.9
        add_box(bm, (x, -0.31, 1.15), (0.82, 0.12, 0.18))
    add_box(bm, (0, 0, 1.24), (3.8, 0.66, 0.18))


def office_counter(bm):
    add_box(bm, (0, 0, 0.48), (2.8, 0.9, 0.96))
    add_box(bm, (0, -0.02, 1.02), (3.0, 1.0, 0.16))
    add_box(bm, (0, 0.38, 0.88), (2.2, 0.16, 0.54))


def gate_frame(bm):
    add_box(bm, (-1.5, 0, 1.8), (0.5, 0.7, 3.6))
    add_box(bm, (1.5, 0, 1.8), (0.5, 0.7, 3.6))
    add_box(bm, (0, 0, 3.55), (3.5, 0.75, 0.5))


def crypt_tomb(bm):
    add_box(bm, (0, 0, 0.24), (2.4, 1.2, 0.48))
    add_box(bm, (0, 0, 0.76), (2.1, 1.0, 0.56))
    add_box(bm, (0, -0.04, 1.08), (2.25, 1.1, 0.16))


ASSETS = [
    ("ENV-001_DomesticWall", domestic_wall, (0.43, 0.37, 0.32)),
    ("ENV-002_FloorTile", floor_tile, (0.28, 0.24, 0.22)),
    ("ENV-003_CorridorWall", corridor_wall, (0.34, 0.30, 0.28)),
    ("ENV-004_ArchModule", arch_module, (0.42, 0.35, 0.29)),
    ("ENV-005_ColumnModule", column_module, (0.38, 0.32, 0.27)),
    ("ENV-006_StairSegment", stair_segment, (0.34, 0.30, 0.27)),
    ("ENV-007_BridgeSegment", bridge_segment, (0.30, 0.25, 0.22)),
    ("ENV-008_CliffBlock", cliff_block, (0.28, 0.25, 0.24)),
    ("ENV-009_RetainingWall", retaining_wall, (0.36, 0.31, 0.27)),
    ("ENV-010_OfficeCounter", office_counter, (0.34, 0.29, 0.25)),
    ("ENV-011_GateFrame", gate_frame, (0.31, 0.25, 0.21)),
    ("ENV-012_CryptTomb", crypt_tomb, (0.28, 0.26, 0.25)),
]


for asset_id, builder, color in ASSETS:
    build_asset(asset_id, builder, color)

print(f"ENVIRONMENT KIT DONE - {len(ASSETS)} modular assets generated.")
