"""
Batch 4: Shared props from Section 9 of procurement.md
PS1/PSX style, vertex-shaded, consistent scale, Godot-ready GLB.
Organized by subcategory folders under shared_props/.
"""
import bpy, bmesh, math, os
from mathutils import Vector

PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
PROP_SOURCE = os.path.join(PROJECT_ROOT, "assets", "models", "props", "source")
PROP_EXPORTS = os.path.join(PROJECT_ROOT, "assets", "models", "props", "exports")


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


def build_prop(oid, bfn, sub, color=(0.8, 0.8, 0.8)):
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
    os.makedirs(PROP_SOURCE, exist_ok=True)
    os.makedirs(PROP_EXPORTS, exist_ok=True)
    glb = os.path.join(PROP_EXPORTS, oid + '.glb')
    blend = os.path.join(PROP_SOURCE, oid + '.blend')
    ob.select_set(True); bpy.context.view_layer.objects.active = ob
    export_glb(ob, glb)
    bpy.ops.wm.save_as_mainfile(filepath=blend)
    print('OK prop', oid, glb, 'verts=' + str(len(ob.data.vertices)) + ' tris=' + str(len(ob.data.polygons)))


# ===========================================================================
# PAPER, BOOKS AND RECORDS
# ===========================================================================
def mk_closed_book():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.14; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('ClosedBook')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('ClosedBook', me)


def mk_stacked_books():
    bm = bmesh.new()
    for i in range(3):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.03; v.co.y *= 0.12; v.co.z *= 0.08
            v.co.z += 0.04 + i * 0.085
    me = bpy.data.meshes.new('StackedBooks')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('StackedBooks', me)


def mk_loose_page():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.09; v.co.y *= 0.01; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('LoosePage')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('LoosePage', me)


def mk_folded_letter():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.07; v.co.y *= 0.03; v.co.z *= 0.09
        v.co.z += 0.045
    me = bpy.data.meshes.new('FoldedLetter')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('FoldedLetter', me)


def mk_sealed_letter():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.07; v.co.y *= 0.03; v.co.z *= 0.09
        v.co.z += 0.045
    # wax seal
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.04
        v.co.x += 0.035; v.co.z += 0.085
    me = bpy.data.meshes.new('SealedLetter')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('SealedLetter', me)


def mk_petition_bundle():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.04; v.co.z *= 0.16
        v.co.z += 0.08
    me = bpy.data.meshes.new('PetitionBundle')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('PetitionBundle', me)


def mk_ledger():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.16; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('Ledger')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Ledger', me)


def mk_register():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.18; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('Register')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Register', me)


def mk_notebook():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.10; v.co.z *= 0.08
        v.co.z += 0.04
    me = bpy.data.meshes.new('Notebook')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Notebook', me)


def mk_map():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.02; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('Map')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Map', me)


def mk_notice():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.02; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('Notice')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Notice', me)


def mk_poster():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.14; v.co.y *= 0.02; v.co.z *= 0.18
        v.co.z += 0.09
    me = bpy.data.meshes.new('Poster')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Poster', me)


def mk_dossier_folder():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.04; v.co.z *= 0.16
        v.co.z += 0.08
    me = bpy.data.meshes.new('DossierFolder')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('DossierFolder', me)


def mk_torn_dossier():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.02; v.co.z *= 0.08
        v.co.z += 0.04
    me = bpy.data.meshes.new('TornDossier')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('TornDossier', me)


def mk_missing_page():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.01; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('MissingPage')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('MissingPage', me)


def mk_contract_sheet():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.11; v.co.y *= 0.02; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('ContractSheet')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('ContractSheet', me)


def mk_promissory_slip():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.05; v.co.y *= 0.01; v.co.z *= 0.06
        v.co.z += 0.03
    me = bpy.data.meshes.new('PromissorySlip')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('PromissorySlip', me)


def mk_form():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.09; v.co.y *= 0.02; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('Form')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Form', me)


def mk_hearing_notice():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.09; v.co.y *= 0.02; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('HearingNotice')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('HearingNotice', me)


def mk_rehab_record():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.09; v.co.y *= 0.02; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('RehabRecord')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('RehabRecord', me)


def mk_stamp():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('Stamp')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Stamp', me)


def mk_stamp_pad():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.04; v.co.z *= 0.03
        v.co.z += 0.015
    me = bpy.data.meshes.new('StampPad')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('StampPad', me)


def mk_file_box():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.14; v.co.y *= 0.10; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('FileBox')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('FileBox', me)


def mk_paper_tray():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.08; v.co.z *= 0.04
        v.co.z += 0.02
    me = bpy.data.meshes.new('PaperTray')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('PaperTray', me)


def mk_archive_bundle():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.16; v.co.y *= 0.06; v.co.z *= 0.20
        v.co.z += 0.10
    me = bpy.data.meshes.new('ArchiveBundle')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('ArchiveBundle', me)


# ===========================================================================
# DOMESTIC AND MARKET PROPS
# ===========================================================================
def mk_plate():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.02
        v.co.z += 0.01
    me = bpy.data.meshes.new('Plate')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Plate', me)


def mk_bowl():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.08; v.co.z *= 0.06
        v.co.z += 0.03
    me = bpy.data.meshes.new('Bowl')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Bowl', me)


def mk_cooking_vessel():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('CookingVessel')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('CookingVessel', me)


def mk_basket():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.8, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.12; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('Basket')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Basket', me)


def mk_crate():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.14; v.co.y *= 0.14; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('Crate')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Crate', me)


def mk_sack():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.6, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.20
        v.co.z += 0.10
    me = bpy.data.meshes.new('Sack')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Sack', me)


def mk_water_vessel():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.7, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.08; v.co.z *= 0.16
        v.co.z += 0.08
    me = bpy.data.meshes.new('WaterVessel')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('WaterVessel', me)


def mk_cloth_bundle():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.08; v.co.z *= 0.18
        v.co.z += 0.09
    me = bpy.data.meshes.new('ClothBundle')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('ClothBundle', me)


def mk_simple_furniture():
    bm = bmesh.new()
    # stool
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.16; v.co.y *= 0.16; v.co.z *= 0.04
        v.co.z += 0.42
    # leg
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.44
        v.co.x -= 0.13; v.co.y -= 0.13; v.co.z += 0.22
    me = bpy.data.meshes.new('SimpleFurniture')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('SimpleFurniture', me)


# ===========================================================================
# CIVIC AND INDUSTRIAL PROPS
# ===========================================================================
def mk_public_notice_board():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.24; v.co.z *= 0.30
        v.co.z += 0.15
    me = bpy.data.meshes.new('PublicNoticeBoard')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('PublicNoticeBoard', me)


def mk_banner_cloth():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.28; v.co.z *= 0.16
        v.co.z += 0.08
    me = bpy.data.meshes.new('BannerCloth')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('BannerCloth', me)


def mk_desk():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.25; v.co.y *= 0.18; v.co.z *= 0.04
        v.co.z += 0.75
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.77
        v.co.x -= 0.21; v.co.y -= 0.14; v.co.z += 0.385
    me = bpy.data.meshes.new('Desk')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Desk', me)


def mk_counter():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.40; v.co.y *= 0.12; v.co.z *= 0.04
        v.co.z += 1.00
    me = bpy.data.meshes.new('Counter')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Counter', me)


def mk_waiting_bench():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.30; v.co.y *= 0.10; v.co.z *= 0.03
        v.co.z += 0.45
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.46
        v.co.x -= 0.27; v.co.z += 0.23
    me = bpy.data.meshes.new('WaitingBench')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('WaitingBench', me)


def mk_filing_drawer():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.16; v.co.y *= 0.12; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('FilingDrawer')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('FilingDrawer', me)


def mk_cabinet():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.18; v.co.y *= 0.14; v.co.z *= 0.40
        v.co.z += 0.20
    me = bpy.data.meshes.new('Cabinet')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Cabinet', me)


def mk_chain():
    bm = bmesh.new()
    for i in range(5):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.03; v.co.y *= 0.01; v.co.z *= 0.04
            v.co.z += 0.02 + i * 0.05
    me = bpy.data.meshes.new('Chain')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Chain', me)


def mk_pulley():
    bm = bmesh.new()
    bmesh.ops.create_circle(bm, cap_ends=False, segments=12, radius=1.0)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.08; v.co.z *= 0.02
        v.co.z += 0.12
    me = bpy.data.meshes.new('Pulley')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Pulley', me)


def mk_hook():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.2, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('Hook')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Hook', me)


def mk_wheel():
    bm = bmesh.new()
    bmesh.ops.create_circle(bm, cap_ends=False, segments=12, radius=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.03
    me = bpy.data.meshes.new('Wheel')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Wheel', me)


def mk_weight_block():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.08; v.co.z *= 0.06
        v.co.z += 0.03
    me = bpy.data.meshes.new('WeightBlock')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('WeightBlock', me)


def mk_metal_plate():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.10; v.co.z *= 0.02
        v.co.z += 0.01
    me = bpy.data.meshes.new('MetalPlate')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('MetalPlate', me)


def mk_pipe():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.30
        v.co.z += 0.15
    me = bpy.data.meshes.new('Pipe')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Pipe', me)


def mk_valve():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.06; v.co.z *= 0.04
        v.co.z += 0.02
    me = bpy.data.meshes.new('Valve')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Valve', me)


def mk_sluice_wheel():
    bm = bmesh.new()
    bmesh.ops.create_circle(bm, cap_ends=False, segments=12, radius=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.12; v.co.z *= 0.04
    me = bpy.data.meshes.new('SluiceWheel')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('SluiceWheel', me)


def mk_lamp():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.3, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.06; v.co.y *= 0.06; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('Lamp')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Lamp', me)


def mk_screen():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.20; v.co.z *= 0.14
        v.co.z += 0.07
    me = bpy.data.meshes.new('Screen')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Screen', me)


def mk_speaker():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.08; v.co.y *= 0.08; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('Speaker')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Speaker', me)


def mk_rope():
    bm = bmesh.new()
    for i in range(8):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.06
            v.co.z += i * 0.07
    me = bpy.data.meshes.new('Rope')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Rope', me)


def mk_post():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.40
        v.co.z += 0.20
    me = bpy.data.meshes.new('Post')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Post', me)


def mk_railing():
    bm = bmesh.new()
    for i in range(4):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.25
            v.co.x += i * 0.08; v.co.z += 0.125
    me = bpy.data.meshes.new('Railing')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Railing', me)


# ===========================================================================
# NATURAL AND TERRAIN PROPS
# ===========================================================================
def mk_rock_cluster():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.18; v.co.y *= 0.14; v.co.z *= 0.10
        v.co.z += 0.05
    me = bpy.data.meshes.new('RockCluster')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('RockCluster', me)


def mk_dead_branches():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.2, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.30
        v.co.z += 0.15
    me = bpy.data.meshes.new('DeadBranches')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('DeadBranches', me)


def mk_roots():
    bm = bmesh.new()
    for i in range(4):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.04; v.co.y *= 0.02; v.co.z *= 0.10
            v.co.x += (i - 1.5) * 0.05; v.co.z += 0.05
    me = bpy.data.meshes.new('Roots')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('Roots', me)


def mk_thorn_branches():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.1, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.25
        v.co.z += 0.125
    me = bpy.data.meshes.new('ThornBranches')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('ThornBranches', me)


def mk_mountain_plants():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=0.2, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.04; v.co.y *= 0.04; v.co.z *= 0.12
        v.co.z += 0.06
    me = bpy.data.meshes.new('MountainPlants')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('MountainPlants', me)


def mk_sparse_flowers():
    bm = bmesh.new()
    for i in range(3):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.02; v.co.y *= 0.02; v.co.z *= 0.04
            v.co.x += (i - 1) * 0.03; v.co.z += 0.02
    me = bpy.data.meshes.new('SparseFlowers')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('SparseFlowers', me)


def mk_ice_chunks():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.08; v.co.z *= 0.06
        v.co.z += 0.03
    me = bpy.data.meshes.new('IceChunks')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('IceChunks', me)


def mk_salt_rocks():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.06; v.co.z *= 0.08
        v.co.z += 0.04
    me = bpy.data.meshes.new('SaltRocks')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('SaltRocks', me)


def mk_tide_pool_rocks():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.14; v.co.y *= 0.10; v.co.z *= 0.05
        v.co.z += 0.025
    me = bpy.data.meshes.new('TidePoolRocks')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('TidePoolRocks', me)


def mk_ash_burnt_ground():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.20; v.co.y *= 0.20; v.co.z *= 0.02
        v.co.z += 0.01
    me = bpy.data.meshes.new('AshBurntGround')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('AshBurntGround', me)


def mk_small_debris():
    bm = bmesh.new()
    for i in range(5):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.04; v.co.y *= 0.03; v.co.z *= 0.03
            v.co.x += (i - 2) * 0.04; v.co.z += 0.015
    me = bpy.data.meshes.new('SmallDebris')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('SmallDebris', me)


def mk_broken_masonry():
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.10; v.co.y *= 0.08; v.co.z *= 0.06
        v.co.z += 0.03
    me = bpy.data.meshes.new('BrokenMasonry')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('BrokenMasonry', me)


# ===========================================================================
# BUILD ALL
# ===========================================================================
paper_props = [
    ('ClosedBook', mk_closed_book, 'books', (0.85, 0.80, 0.70)),
    ('StackedBooks', mk_stacked_books, 'books', (0.85, 0.80, 0.70)),
    ('LoosePage', mk_loose_page, 'papers', (0.90, 0.85, 0.75)),
    ('FoldedLetter', mk_folded_letter, 'papers', (0.88, 0.82, 0.70)),
    ('SealedLetter', mk_sealed_letter, 'papers', (0.88, 0.82, 0.70)),
    ('PetitionBundle', mk_petition_bundle, 'papers', (0.85, 0.80, 0.70)),
    ('Ledger', mk_ledger, 'books', (0.70, 0.60, 0.50)),
    ('Register', mk_register, 'books', (0.70, 0.60, 0.50)),
    ('Notebook', mk_notebook, 'books', (0.80, 0.75, 0.65)),
    ('Map', mk_map, 'papers', (0.85, 0.80, 0.70)),
    ('Notice', mk_notice, 'papers', (0.90, 0.85, 0.75)),
    ('Poster', mk_poster, 'papers', (0.85, 0.80, 0.70)),
    ('DossierFolder', mk_dossier_folder, 'papers', (0.75, 0.65, 0.55)),
    ('TornDossier', mk_torn_dossier, 'papers', (0.75, 0.65, 0.55)),
    ('MissingPage', mk_missing_page, 'papers', (0.90, 0.85, 0.75)),
    ('ContractSheet', mk_contract_sheet, 'papers', (0.85, 0.80, 0.70)),
    ('PromissorySlip', mk_promissory_slip, 'papers', (0.90, 0.85, 0.75)),
    ('Form', mk_form, 'papers', (0.88, 0.82, 0.70)),
    ('HearingNotice', mk_hearing_notice, 'papers', (0.90, 0.85, 0.75)),
    ('RehabRecord', mk_rehab_record, 'papers', (0.88, 0.82, 0.70)),
    ('Stamp', mk_stamp, 'papers', (0.60, 0.55, 0.50)),
    ('StampPad', mk_stamp_pad, 'papers', (0.50, 0.45, 0.40)),
    ('FileBox', mk_file_box, 'containers', (0.70, 0.60, 0.50)),
    ('PaperTray', mk_paper_tray, 'containers', (0.65, 0.55, 0.45)),
    ('ArchiveBundle', mk_archive_bundle, 'containers', (0.70, 0.60, 0.50)),
]

domestic_props = [
    ('Plate', mk_plate, 'cups', (0.85, 0.80, 0.75)),
    ('Bowl', mk_bowl, 'cups', (0.85, 0.80, 0.75)),
    ('CookingVessel', mk_cooking_vessel, 'containers', (0.50, 0.45, 0.40)),
    ('Basket', mk_basket, 'containers', (0.60, 0.50, 0.40)),
    ('Crate', mk_crate, 'containers', (0.55, 0.48, 0.42)),
    ('Sack', mk_sack, 'containers', (0.75, 0.70, 0.60)),
    ('WaterVessel', mk_water_vessel, 'cups', (0.60, 0.65, 0.70)),
    ('ClothBundle', mk_cloth_bundle, 'containers', (0.65, 0.55, 0.45)),
    ('SimpleFurniture', mk_simple_furniture, 'containers', (0.55, 0.48, 0.42)),
]

civic_props = [
    ('PublicNoticeBoard', mk_public_notice_board, 'containers', (0.70, 0.65, 0.60)),
    ('BannerCloth', mk_banner_cloth, 'containers', (0.75, 0.60, 0.50)),
    ('Desk', mk_desk, 'containers', (0.55, 0.48, 0.42)),
    ('Counter', mk_counter, 'containers', (0.50, 0.45, 0.40)),
    ('WaitingBench', mk_waiting_bench, 'containers', (0.55, 0.50, 0.45)),
    ('FilingDrawer', mk_filing_drawer, 'containers', (0.60, 0.55, 0.50)),
    ('Cabinet', mk_cabinet, 'containers', (0.55, 0.50, 0.45)),
    ('Chain', mk_chain, 'containers', (0.40, 0.40, 0.42)),
    ('Pulley', mk_pulley, 'containers', (0.45, 0.44, 0.46)),
    ('Hook', mk_hook, 'containers', (0.42, 0.40, 0.42)),
    ('Wheel', mk_wheel, 'containers', (0.40, 0.38, 0.36)),
    ('WeightBlock', mk_weight_block, 'containers', (0.35, 0.36, 0.38)),
    ('MetalPlate', mk_metal_plate, 'containers', (0.55, 0.55, 0.58)),
    ('Pipe', mk_pipe, 'containers', (0.45, 0.44, 0.46)),
    ('Valve', mk_valve, 'containers', (0.42, 0.40, 0.42)),
    ('SluiceWheel', mk_sluice_wheel, 'containers', (0.45, 0.44, 0.46)),
    ('Lamp', mk_lamp, 'containers', (0.55, 0.50, 0.45)),
    ('Screen', mk_screen, 'containers', (0.60, 0.55, 0.50)),
    ('Speaker', mk_speaker, 'containers', (0.35, 0.34, 0.36)),
    ('Rope', mk_rope, 'containers', (0.55, 0.50, 0.45)),
    ('Post', mk_post, 'containers', (0.60, 0.55, 0.50)),
    ('Railing', mk_railing, 'containers', (0.45, 0.42, 0.40)),
]

natural_props = [
    ('RockCluster', mk_rock_cluster, 'containers', (0.55, 0.52, 0.48)),
    ('DeadBranches', mk_dead_branches, 'containers', (0.45, 0.40, 0.36)),
    ('Roots', mk_roots, 'containers', (0.42, 0.38, 0.34)),
    ('ThornBranches', mk_thorn_branches, 'containers', (0.48, 0.42, 0.38)),
    ('MountainPlants', mk_mountain_plants, 'containers', (0.45, 0.50, 0.42)),
    ('SparseFlowers', mk_sparse_flowers, 'containers', (0.70, 0.55, 0.60)),
    ('IceChunks', mk_ice_chunks, 'containers', (0.85, 0.90, 0.95)),
    ('SaltRocks', mk_salt_rocks, 'containers', (0.88, 0.88, 0.85)),
    ('TidePoolRocks', mk_tide_pool_rocks, 'containers', (0.60, 0.62, 0.65)),
    ('AshBurntGround', mk_ash_burnt_ground, 'containers', (0.30, 0.28, 0.26)),
    ('SmallDebris', mk_small_debris, 'containers', (0.45, 0.42, 0.40)),
    ('BrokenMasonry', mk_broken_masonry, 'containers', (0.50, 0.48, 0.46)),
]

all_props = paper_props + domestic_props + civic_props + natural_props
for oid, bfn, sub, color in all_props:
    build_prop(oid, bfn, sub, color)

print('BATCH 4 DONE - Shared props (' + str(len(all_props)) + ' assets)')
