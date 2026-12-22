"""
Batch 3b: Objects INT-020 through INT-034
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


# ---- INT-020: Ice carry object (missing page, stable surface, hand-hold) ----
def mk_ice_carry():
    bm = bmesh.new()
    # missing page (thin slab)
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.14; v.co.y *= 0.02; v.co.z *= 0.10
        v.co.z += 0.05
    # stable readable surface
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.16; v.co.y *= 0.10; v.co.z *= 0.03
        v.co.x += 0.17; v.co.z += 0.015
    # hand-hold placement
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.06; v.co.z *= 0.08
        v.co.x -= 0.20; v.co.z += 0.04
    me = bpy.data.meshes.new('IceCarry')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-020_IceCarry', me)


# ---- INT-021: Stone movement set ----
def mk_stone_movement():
    bm = bmesh.new()
    for i in range(4):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.14; v.co.y *= 0.14; v.co.z *= 0.12
            v.co.x += (i - 1.5) * 0.20; v.co.z += 0.06
    me = bpy.data.meshes.new('StoneMovement')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-021_StoneMovement', me)


# ---- INT-022: Shared resting place (two sockets / plinths) ----
def mk_resting_place():
    bm = bmesh.new()
    for i in range(2):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.20; v.co.y *= 0.20; v.co.z *= 0.08
            v.co.x += (i - 0.5) * 0.30; v.co.z += 0.04
    me = bpy.data.meshes.new('RestingPlace')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-022_RestingPlace', me)


# ---- INT-023: Weight redistribution set ----
def mk_weight_redist():
    bm = bmesh.new()
    # containers
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.10; v.co.z *= 0.14
        v.co.x -= 0.18; v.co.z += 0.07
    # weights
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.06; v.co.z *= 0.06
        v.co.x += 0.18; v.co.z += 0.03
    # placement surfaces
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.30; v.co.y *= 0.20; v.co.z *= 0.03
        v.co.z += 0.015
    me = bpy.data.meshes.new('WeightRedist')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-023_WeightRedist', me)


# ---- INT-024: Orchard water route ----
def mk_orchard_water():
    bm = bmesh.new()
    # channel pieces
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.40; v.co.y *= 0.08; v.co.z *= 0.04
        v.co.z += 0.02
    # water-control point
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.08
        v.co.x += 0.22; v.co.z += 0.04
    # false-sign variant
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.02; v.co.z *= 0.12
        v.co.x -= 0.22; v.co.z += 0.06
    me = bpy.data.meshes.new('OrchardWater')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-024_OrchardWater', me)


# ---- INT-025: Identity-label wall ----
def mk_identity_wall():
    bm = bmesh.new()
    # removable tags/plaques
    for i in range(6):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.08; v.co.y *= 0.02; v.co.z *= 0.06
            v.co.x += (i - 2.5) * 0.12; v.co.z += 0.15
    me = bpy.data.meshes.new('IdentityWall')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-025_IdentityWall', me)


# ---- INT-026: Two stream choice points ----
def mk_stream_choice():
    bm = bmesh.new()
    # interaction point 1
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.12; v.co.z *= 0.04
        v.co.x -= 0.14; v.co.z += 0.02
    # interaction point 2 (distinct)
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.08; v.co.z *= 0.06
        v.co.x += 0.14; v.co.z += 0.03
    me = bpy.data.meshes.new('StreamChoice')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-026_StreamChoice', me)


# ---- INT-027: Classroom records ----
def mk_classroom_records():
    bm = bmesh.new()
    # desk
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.25; v.co.y *= 0.15; v.co.z *= 0.08
        v.co.z += 0.04
    # book
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.12; v.co.z *= 0.09
        v.co.x -= 0.14; v.co.z += 0.085
    # school form
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.02; v.co.z *= 0.06
        v.co.x += 0.14; v.co.z += 0.07
    # clerk's signed form
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.02; v.co.z *= 0.06
        v.co.x += 0.28; v.co.z += 0.07
    me = bpy.data.meshes.new('ClassroomRecords')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-027_ClassroomRecords', me)


# ---- INT-028: Water repair assembly ----
def mk_water_repair():
    bm = bmesh.new()
    # pipe sections
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.16
        v.co.x -= 0.10; v.co.z += 0.08
    # joint
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.05; v.co.y *= 0.05; v.co.z *= 0.06
        v.co.x += 0.10; v.co.z += 0.08
    # valve
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.06; v.co.z *= 0.04
        v.co.x += 0.16; v.co.z += 0.08
    # repair tools
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.08; v.co.z *= 0.10
        v.co.x -= 0.16; v.co.z += 0.05
    me = bpy.data.meshes.new('WaterRepair')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-028_WaterRepair', me)


# ---- INT-031: Celestial balance ----
def mk_celestial_balance():
    bm = bmesh.new()
    # large balance structure
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.40; v.co.y *= 0.04; v.co.z *= 0.04
        v.co.z += 0.25
    # movable elements (pans)
    for i in range(2):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.03
            v.co.x += (i - 0.5) * 0.22; v.co.z += 0.27
    me = bpy.data.meshes.new('CelestialBalance')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-031_CelestialBalance', me)


# ---- INT-032: Glass ladder ----
def mk_glass_ladder():
    bm = bmesh.new()
    # modular climbable ladder
    # side rails
    for i in range(2):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.50
            v.co.x += (i - 0.5) * 0.10; v.co.z += 0.25
    # rungs
    for i in range(6):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.08; v.co.y *= 0.02; v.co.z *= 0.02
            v.co.z += 0.05 + i * 0.08
    me = bpy.data.meshes.new('GlassLadder')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-032_GlassLadder', me)


# ---- INT-033: Final threshold ----
def mk_final_threshold():
    bm = bmesh.new()
    # doorway / threshold
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.30; v.co.z *= 0.28
        v.co.x -= 0.06; v.co.z += 0.14
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.30; v.co.z *= 0.28
        v.co.x += 0.06; v.co.z += 0.14
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.16; v.co.y *= 0.03; v.co.z *= 0.04
        v.co.z += 0.02
    me = bpy.data.meshes.new('FinalThreshold')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-033_FinalThreshold', me)


# ---- INT-034: Primum Mobile rings ----
def mk_primum_mobile():
    bm = bmesh.new()
    # nine ring meshes around central point
    for i in range(9):
        r = 0.20 + i * 0.08
        segs = 12
        verts = []
        for j in range(segs):
            a = j / segs * 2 * math.pi
            verts.append(bm.verts.new(Vector((math.cos(a) * r, math.sin(a) * r, 0.0))))
        for j in range(segs):
            bm.faces.new((bm.verts.new(Vector((0, 0, 0))), verts[j], verts[(j + 1) % segs]))
    me = bpy.data.meshes.new('PrimumMobile')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-034_PrimumMobile', me)


# ===========================================================================
# BUILD ALL
# ===========================================================================
build_obj('INT-020_IceCarry', mk_ice_carry, 'INT-020_IceCarry', (0.85, 0.90, 0.95))
build_obj('INT-021_StoneMovement', mk_stone_movement, 'INT-021_StoneMovement', (0.55, 0.52, 0.48))
build_obj('INT-022_RestingPlace', mk_resting_place, 'INT-022_RestingPlace', (0.60, 0.58, 0.55))
build_obj('INT-023_WeightRedist', mk_weight_redist, 'INT-023_WeightRedist', (0.42, 0.44, 0.46))
build_obj('INT-024_OrchardWater', mk_orchard_water, 'INT-024_OrchardWater', (0.50, 0.55, 0.60))
build_obj('INT-025_IdentityWall', mk_identity_wall, 'INT-025_IdentityWall', (0.55, 0.52, 0.50))
build_obj('INT-026_StreamChoice', mk_stream_choice, 'INT-026_StreamChoice', (0.45, 0.50, 0.55))
build_obj('INT-027_ClassroomRecords', mk_classroom_records, 'INT-027_ClassroomRecords', (0.70, 0.60, 0.50))
build_obj('INT-028_WaterRepair', mk_water_repair, 'INT-028_WaterRepair', (0.40, 0.42, 0.45))
build_obj('INT-031_CelestialBalance', mk_celestial_balance, 'INT-031_CelestialBalance', (0.75, 0.70, 0.80))
build_obj('INT-032_GlassLadder', mk_glass_ladder, 'INT-032_GlassLadder', (0.80, 0.85, 0.90))
build_obj('INT-033_FinalThreshold', mk_final_threshold, 'INT-033_FinalThreshold', (0.50, 0.48, 0.46))
build_obj('INT-034_PrimumMobile', mk_primum_mobile, 'INT-034_PrimumMobile', (0.85, 0.80, 0.75))

print('BATCH 3b DONE - Objects INT-020 through INT-034')
