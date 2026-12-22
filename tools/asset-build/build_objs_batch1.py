"""
Batch 3a: Objects INT-002 through INT-018
PS1/PSX style, vertex-shaded, consistent scale, Godot-ready GLB.
"""
import bpy, bmesh, math, os
from mathutils import Vector

PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
OBJ_SOURCE = os.path.join(PROJECT_ROOT, "assets", "models", "mechanisms", "source")
OBJ_EXPORTS = os.path.join(PROJECT_ROOT, "assets", "models", "mechanisms", "exports")


def reset():
    bpy.ops.object.select_all(action='SELECT')
    bpy.ops.object.delete(use_global=False)
    for blk in (bpy.data.meshes, bpy.data.materials):
        for it in list(blk):
            blk.remove(it)


def vcol_mat(name='VCol'):
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out = nt.nodes.new('ShaderNodeOutputMaterial')
    bsdf = nt.nodes.new('ShaderNodeBsdfPrincipled')
    vc = nt.nodes.new('ShaderNodeVertexColor')
    vc.layer_name = 'Col'
    out.location = (500, 0); bsdf.location = (200, 0); vc.location = (-200, 0)
    nt.links.new(vc.outputs['Color'], bsdf.inputs['Base Color'])
    nt.links.new(bsdf.outputs['BSDF'], out.inputs['Surface'])
    bsdf.inputs['Roughness'].default_value = 0.9
    return mat


def export_glb(ob, fp):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.gltf(filepath=fp, export_format='GLB', use_selection=True)


def build_obj(oid, bfn, sub, color=(0.8, 0.8, 0.8)):
    reset()
    ob = bfn()
    bpy.context.collection.objects.link(ob)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.origin_set(type='ORIGIN_GEOMETRY', center='BOUNDS')
    ob.data.materials.append(vcol_mat(oid))
    # vertex color
    me = ob.data
    if len(me.vertex_colors) == 0:
        me.vertex_colors.new(name='Col')
    cl = me.vertex_colors['Col']
    for p in me.polygons:
        for li in p.loop_indices:
            cl.data[li].color = (*color, 1.0)
    os.makedirs(OBJ_SOURCE, exist_ok=True)
    os.makedirs(OBJ_EXPORTS, exist_ok=True)
    glb = os.path.join(OBJ_EXPORTS, oid + '.glb')
    blend = os.path.join(OBJ_SOURCE, oid + '.blend')
    ob.select_set(True); bpy.context.view_layer.objects.active = ob
    export_glb(ob, glb)
    bpy.ops.wm.save_as_mainfile(filepath=blend)
    print('OK obj', oid, glb, 'verts=' + str(len(ob.data.vertices)) + ' tris=' + str(len(ob.data.polygons)))


# ---- cube helper ----
def cube(sx, sy, sz, loc=(0, 0, 0)):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= sx; v.co.y *= sy; v.co.z *= sz; v.co += Vector(loc)
    me = bpy.data.meshes.new('Cube')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('tmp', me)


# ---- INT-002: Moving banner ----
def mk_banner():
    bm = bmesh.new()
    # cloth plane
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.30; v.co.z *= 0.20
        v.co.z += 0.10
    # pole
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.015; v.co.y *= 0.015; v.co.z *= 0.35
        v.co.x -= 0.16; v.co.z += 0.175
    me = bpy.data.meshes.new('Banner')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-002_MovingBanner', me)


# ---- INT-003: Gate latch mechanism ----
def mk_gate_latch():
    bm = bmesh.new()
    # gate frame
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.20; v.co.z *= 0.30
        v.co.z += 0.15
    # latch lever
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.12
        v.co.x += 0.06; v.co.z += 0.15
    # hinge
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.06
        v.co.x -= 0.06; v.co.z += 0.18
    me = bpy.data.meshes.new('GateLatch')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-003_GateLatch', me)


# ---- INT-004: River crossing pieces (stepping stones + small boat) ----
def mk_river_crossing():
    bm = bmesh.new()
    # stepping stone 1
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.18; v.co.y *= 0.18; v.co.z *= 0.05
        v.co.x -= 0.25; v.co.y -= 0.25; v.co.z += 0.025
    # stepping stone 2
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.18; v.co.y *= 0.18; v.co.z *= 0.05
        v.co.x += 0.25; v.co.y += 0.05; v.co.z += 0.025
    # small boat
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.25; v.co.y *= 0.10; v.co.z *= 0.08
        v.co.x += 0.45; v.co.z += 0.04
    me = bpy.data.meshes.new('RiverCrossing')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-004_RiverCrossing', me)


# ---- INT-005: Library inspectables (books + erased title book + notice + personal object) ----
def mk_library_inspectables():
    bm = bmesh.new()
    # closed book
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.14; v.co.z *= 0.10
        v.co.x -= 0.20; v.co.z += 0.05
    # erased title book (leaning)
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.14; v.co.z *= 0.10
        v.co.x += 0.20; v.co.z += 0.05
    # notice
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.01; v.co.y *= 0.16; v.co.z *= 0.12
        v.co.x += 0.40; v.co.z += 0.06
    # teacher's personal object (small)
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.05; v.co.y *= 0.05; v.co.z *= 0.08
        v.co.x -= 0.40; v.co.z += 0.04
    me = bpy.data.meshes.new('LibraryInspectables')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-005_LibraryInspectables', me)


# ---- INT-006: Wind-shelter pieces ----
def mk_wind_shelter():
    bm = bmesh.new()
    # shelter panel
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.40; v.co.z *= 0.25
        v.co.z += 0.125
    # door
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.25; v.co.z *= 0.20
        v.co.x += 0.025; v.co.y += 0.075; v.co.z += 0.10
    me = bpy.data.meshes.new('WindShelter')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-006_WindShelter', me)


# ---- INT-008: Freight locks ----
def mk_freight_locks():
    bm = bmesh.new()
    # lock block
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.15; v.co.y *= 0.06; v.co.z *= 0.12
        v.co.z += 0.06
    # rail
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.30
        v.co.x += 0.17; v.co.z += 0.15
    # turning wheel
    bmesh.ops.create_circle(bm, cap_ends=False, segments=12, radius=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.02
        v.co.x += 0.17; v.co.z += 0.21
    me = bpy.data.meshes.new('FreightLocks')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-008_FreightLocks', me)


# ---- INT-009: Counterweights ----
def mk_counterweights():
    bm = bmesh.new()
    # weight block 1
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.08
        v.co.x -= 0.15; v.co.z += 0.04
    # weight block 2
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.08
        v.co.x += 0.15; v.co.z += 0.04
    # track
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.40; v.co.y *= 0.03; v.co.z *= 0.02
        v.co.z += 0.01
    me = bpy.data.meshes.new('Counterweights')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-009_Counterweights', me)


# ---- INT-010: Furnace / slip feed ----
def mk_furnace():
    bm = bmesh.new()
    # furnace opening
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.18; v.co.y *= 0.04; v.co.z *= 0.20
        v.co.z += 0.10
    # promissory slip
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.08; v.co.z *= 0.10
        v.co.x += 0.20; v.co.z += 0.05
    me = bpy.data.meshes.new('Furnace')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-010_Furnace', me)


# ---- INT-011: Sluice gate controls ----
def mk_sluice_gate():
    bm = bmesh.new()
    # turning wheel
    bmesh.ops.create_circle(bm, cap_ends=False, segments=12, radius=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.12; v.co.z *= 0.02
        v.co.z += 0.20
    # gate panel
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.20; v.co.z *= 0.15
        v.co.x += 0.16; v.co.z += 0.075
    # water channel
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.30; v.co.y *= 0.10; v.co.z *= 0.04
        v.co.x += 0.20; v.co.z += 0.02
    me = bpy.data.meshes.new('SluiceGate')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-011_SluiceGate', me)


# ---- INT-012: Cover / pressure objects ----
def mk_cover_pressure():
    bm = bmesh.new()
    # cover stone
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.20; v.co.y *= 0.20; v.co.z *= 0.06
        v.co.z += 0.03
    # pressure plate
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.15; v.co.y *= 0.15; v.co.z *= 0.03
        v.co.x += 0.25; v.co.z += 0.015
    me = bpy.data.meshes.new('CoverPressure')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-012_CoverPressure', me)


# ---- INT-013: Record return point (thorn tree attachment + paper) ----
def mk_record_return():
    bm = bmesh.new()
    # thorn attachment point (small branch nub)
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.12
        v.co.z += 0.06
    # recoverable paper
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.02; v.co.z *= 0.08
        v.co.x += 0.06; v.co.z += 0.10
    me = bpy.data.meshes.new('RecordReturn')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-013_RecordReturn', me)


# ---- INT-015: Archive routing machine ----
def mk_archive_routing():
    bm = bmesh.new()
    # multi-stage desk
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.40; v.co.y *= 0.20; v.co.z *= 0.10
        v.co.z += 0.05
    # route tracks
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.30; v.co.y *= 0.03; v.co.z *= 0.04
        v.co.z += 0.12
    # drawers
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.10; v.co.z *= 0.08
        v.co.x -= 0.16; v.co.z += 0.09
    # destination indicators
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.06
        v.co.x += 0.16; v.co.z += 0.12
    me = bpy.data.meshes.new('ArchiveRouting')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-015_ArchiveRouting', me)


# ---- INT-016: Office stamp ----
def mk_office_stamp():
    bm = bmesh.new()
    # hand stamp
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.04; v.co.z *= 0.12
        v.co.z += 0.06
    # status plate
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.01; v.co.z *= 0.04
        v.co.x += 0.09; v.co.z += 0.12
    me = bpy.data.meshes.new('OfficeStamp')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-016_OfficeStamp', me)


# ---- INT-017: Record incinerator ----
def mk_incinerator():
    bm = bmesh.new()
    # slot
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.04; v.co.z *= 0.08
        v.co.x -= 0.12; v.co.z += 0.14
    # tray
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.15; v.co.y *= 0.12; v.co.z *= 0.03
        v.co.x += 0.12; v.co.z += 0.015
    me = bpy.data.meshes.new('Incinerator')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-017_Incinerator', me)


# ---- INT-018: Memory display pedestals ----
def mk_memory_pedestals():
    bm = bmesh.new()
    # seven modular stands
    for i in range(7):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.06; v.co.y *= 0.06; v.co.z *= 0.18
            v.co.x += (i - 3) * 0.10; v.co.z += 0.09
    me = bpy.data.meshes.new('MemoryPedestals')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-018_MemoryPedestals', me)


# ===========================================================================
# BUILD ALL
# ===========================================================================
build_obj('INT-002_MovingBanner', mk_banner, 'INT-002_MovingBanner', (0.70, 0.50, 0.40))
build_obj('INT-003_GateLatch', mk_gate_latch, 'INT-003_GateLatch', (0.45, 0.42, 0.38))
build_obj('INT-004_RiverCrossing', mk_river_crossing, 'INT-004_RiverCrossing', (0.60, 0.55, 0.50))
build_obj('INT-005_LibraryInspectables', mk_library_inspectables, 'INT-005_LibraryInspectables', (0.75, 0.65, 0.55))
build_obj('INT-006_WindShelter', mk_wind_shelter, 'INT-006_WindShelter', (0.50, 0.45, 0.40))
build_obj('INT-008_FreightLocks', mk_freight_locks, 'INT-008_FreightLocks', (0.40, 0.42, 0.45))
build_obj('INT-009_Counterweights', mk_counterweights, 'INT-009_Counterweights', (0.35, 0.36, 0.38))
build_obj('INT-010_Furnace', mk_furnace, 'INT-010_Furnace', (0.30, 0.32, 0.34))
build_obj('INT-011_SluiceGate', mk_sluice_gate, 'INT-011_SluiceGate', (0.42, 0.44, 0.46))
build_obj('INT-012_CoverPressure', mk_cover_pressure, 'INT-012_CoverPressure', (0.55, 0.52, 0.48))
build_obj('INT-013_RecordReturn', mk_record_return, 'INT-013_RecordReturn', (0.65, 0.60, 0.55))
build_obj('INT-015_ArchiveRouting', mk_archive_routing, 'INT-015_ArchiveRouting', (0.48, 0.46, 0.44))
build_obj('INT-016_OfficeStamp', mk_office_stamp, 'INT-016_OfficeStamp', (0.40, 0.38, 0.36))
build_obj('INT-017_Incinerator', mk_incinerator, 'INT-017_Incinerator', (0.32, 0.34, 0.36))
build_obj('INT-018_MemoryPedestals', mk_memory_pedestals, 'INT-018_MemoryPedestals', (0.50, 0.48, 0.46))

print('BATCH 3a DONE - Objects INT-002 through INT-018')
