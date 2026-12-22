"""
Batch 2: Remaining characters CH-004 through CH-016
PS1/PSX style, single mesh, vertex-shaded, minimal rig, Blender animations.
Consistent human scale across all models.
"""
import bpy, bmesh, math, os
from mathutils import Vector

PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CHAR_SOURCE = os.path.join(PROJECT_ROOT, "assets", "models", "characters", "source")
CHAR_EXPORTS = os.path.join(PROJECT_ROOT, "assets", "models", "characters", "exports")
H = 1.75


def reset():
    bpy.ops.object.select_all(action='SELECT')
    bpy.ops.object.delete(use_global=False)
    for blk in (bpy.data.meshes, bpy.data.materials, bpy.data.armatures, bpy.data.actions):
        for it in list(blk):
            blk.remove(it)


def base_human(name, h=H):
    bh = h * 0.13; th = h * 0.30; al = h * 0.32; ll = h * 0.42
    sw = h * 0.26; hw = h * 0.16; lr = h * 0.045
    hz = h * 0.52
    bm = bmesh.new()

    def cube(loc, sx, sy, sz):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= sx; v.co.y *= sy; v.co.z *= sz; v.co += Vector(loc)

    def cyl(loc, rx, ry, rz, seg=8):
        bmesh.ops.create_cone(bm, segments=seg, radius1=1.0, radius2=1.0,
                              depth=1.0, cap_ends=True, cap_tris=False)
        for v in bm.verts:
            v.co.x *= rx; v.co.y *= ry; v.co.z *= rz; v.co += Vector(loc)

    cube((0, 0, hz), sw * 0.95, th, sw * 0.62)
    cube((0, 0, hz + th + bh), bh * 0.85, bh, bh * 0.80)
    cyl((-sw / 2 - al / 2, 0, hz + th * 0.55), lr, al, lr)
    cyl((sw / 2 + al / 2, 0, hz + th * 0.55), lr, al, lr)
    cyl((-hw / 2, 0, hz - ll / 2), lr, ll, lr)
    cyl((hw / 2, 0, hz - ll / 2), lr, ll, lr)
    fr = lr * 1.8
    cube((-hw / 2, 0, lr * 0.6), fr, lr * 0.6, fr * 1.4)
    cube((hw / 2, 0, lr * 0.6), fr, lr * 0.6, fr * 1.4)

    me = bpy.data.meshes.new(name + "Mesh")
    bm.to_mesh(me); bm.free()
    ob = bpy.data.objects.new(name, me)
    bpy.context.collection.objects.link(ob)

    bpy.context.view_layer.objects.active = ob
    ob.select_set(True)
    bpy.ops.object.mode_set(mode='EDIT')
    bpy.ops.mesh.select_all(action='SELECT')
    bpy.ops.mesh.remove_doubles(threshold=0.002)
    bpy.ops.mesh.normals_make_consistent(inside=False)
    bpy.ops.object.mode_set(mode='OBJECT')
    bpy.ops.object.mode_set(mode='EDIT')
    bpy.ops.mesh.select_all(action='SELECT')
    bpy.ops.uv.smart_project(angle_limit=66, island_margin=0.03)
    bpy.ops.object.mode_set(mode='OBJECT')
    return ob


def vcol_mesh(obj, regions):
    me = obj.data
    if len(me.vertex_colors) == 0:
        me.vertex_colors.new(name='Col')
    cl = me.vertex_colors['Col']
    for p in me.polygons:
        for li in p.loop_indices:
            cl.data[li].color = (0.8, 0.8, 0.8, 1.0)
    for idx, c in regions:
        for p in me.polygons:
            for li in p.loop_indices:
                if me.loops[li].vertex_index in idx:
                    cl.data[li].color = c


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


def rig(name, h=H):
    arm = bpy.data.armatures.new(name)
    ao = bpy.data.objects.new(name, arm)
    bpy.context.collection.objects.link(ao)
    hz = h * 0.52; th = h * 0.30; al = h * 0.32; ll = h * 0.42
    sw = h * 0.26; hw = h * 0.16; hz2 = hz + th + h * 0.13
    bpy.context.view_layer.objects.active = ao
    ao.select_set(True)
    bpy.ops.object.mode_set(mode='EDIT')
    eb = arm.edit_bones

    def bn(nm, hd, tl, par=None):
        b = eb.new(nm)
        b.head = Vector(hd); b.tail = Vector(tl)
        if par: b.parent = par
        return b

    root = bn('mch::root', (0, 0, 0), (0, 0, 0.05))
    hips = bn('mch::hips', (0, 0, hz), (0, 0, hz + 0.08), root)
    spine = bn('mch::spine', (0, 0, hz + 0.08), (0, 0, hz + th * 0.5), hips)
    neck = bn('mch::neck', (0, 0, hz + th * 0.5), (0, 0, hz2 - h * 0.04), spine)
    hd = bn('mch::head', (0, 0, hz2 - h * 0.04), (0, 0, hz2 + h * 0.04), neck)
    ls = bn('mch::shoulder.L', (-sw / 2, 0, hz + th * 0.55),
            (-sw / 2 - 0.05, 0, hz + th * 0.55), spine)
    la = bn('mch::upper_arm.L', (-sw / 2, 0, hz + th * 0.55),
            (-sw / 2 - al, 0, hz + th * 0.55), ls)
    lh = bn('mch::hand.L', (-sw / 2 - al, 0, hz + th * 0.55),
            (-sw / 2 - al - 0.05, 0, hz + th * 0.55), la)
    rs = bn('mch::shoulder.R', (sw / 2, 0, hz + th * 0.55),
            (sw / 2 + 0.05, 0, hz + th * 0.55), spine)
    ra = bn('mch::upper_arm.R', (sw / 2, 0, hz + th * 0.55),
            (sw / 2 + al, 0, hz + th * 0.55), rs)
    rh = bn('mch::hand.R', (sw / 2 + al, 0, hz + th * 0.55),
            (sw / 2 + al + 0.05, 0, hz + th * 0.55), ra)
    lt = bn('mch::thigh.L', (-hw / 2, 0, hz), (-hw / 2, 0, hz - ll * 0.5), hips)
    lsh = bn('mch::shin.L', (-hw / 2, 0, hz - ll * 0.5), (-hw / 2, 0, hz - ll), lt)
    lf = bn('mch::foot.L', (-hw / 2, 0, hz - ll), (-hw / 2, 0, hz - ll + 0.05), lsh)
    rt = bn('mch::thigh.R', (hw / 2, 0, hz), (hw / 2, 0, hz - ll * 0.5), hips)
    rsh = bn('mch::shin.R', (hw / 2, 0, hz - ll * 0.5), (hw / 2, 0, hz - ll), rt)
    rf = bn('mch::foot.R', (hw / 2, 0, hz - ll), (hw / 2, 0, hz - ll + 0.05), rsh)
    bpy.ops.object.mode_set(mode='OBJECT')
    return ao


def bind(mo, ao):
    mo.select_set(False); ao.select_set(False)
    bpy.context.view_layer.objects.active = mo
    mo.select_set(True); ao.select_set(True)
    bpy.context.view_layer.objects.active = ao
    bpy.ops.object.parent_set(type='ARMATURE_AUTO')


def export_glb(ob, fp):
    # Character export must include both the armature and every mesh bound to it.
    bpy.ops.object.select_all(action='DESELECT')
    export_objects = [ob]
    if ob.type == 'ARMATURE':
        export_objects.extend([
            obj for obj in bpy.context.scene.objects
            if obj.type == 'MESH' and any(
                modifier.type == 'ARMATURE' and modifier.object == ob
                for modifier in obj.modifiers
            )
        ])
        if len(export_objects) == 1:
            raise RuntimeError(
                "No mesh is bound to armature %s; refusing to export a skeleton-only GLB" % ob.name
            )
    for obj in export_objects:
        obj.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.gltf(
        filepath=fp,
        export_format='GLB',
        use_selection=True,
        export_skins=True,
        export_animations=True,
        export_nla_strips=True
    )

def _store_action_in_nla(armature, action):
    animation_data = armature.animation_data
    if animation_data is None:
        animation_data = armature.animation_data_create()
    track = animation_data.nla_tracks.new()
    track.name = action.name
    track.strips.new(action.name, int(action.frame_range[0]), action)
    animation_data.action = None


def anim_idle(ao, h, fr=30):
    ac = bpy.data.actions.new(ao.name + '_Idle')
    ao.animation_data_create(); ao.animation_data.action = ac
    hp = ao.pose.bones.get('mch::hips')
    if not hp: return
    for f in range(fr + 1):
        hp.location.z = math.sin(f / fr * 2 * math.pi) * 0.008
        hp.keyframe_insert(data_path='location', index=2, frame=f)
    _store_action_in_nla(ao, ac)


def anim_walk(ao, h, fr=30):
    ac = bpy.data.actions.new(ao.name + '_Walk')
    ao.animation_data_create(); ao.animation_data.action = ac
    tl = ao.pose.bones.get('mch::thigh.L'); tr = ao.pose.bones.get('mch::thigh.R')
    sl = ao.pose.bones.get('mch::shin.L'); sr = ao.pose.bones.get('mch::shin.R')
    if not (tl and tr and sl and sr): return
    for f in range(fr + 1):
        t = math.sin(f / fr * 2 * math.pi) * 0.35
        tl.rotation_euler.x = t; tr.rotation_euler.x = -t
        sl.rotation_euler.x = -t * 0.6; sr.rotation_euler.x = t * 0.6
        for bb in (tl, tr, sl, sr):
            bb.keyframe_insert(data_path='rotation_euler', frame=f)
    _store_action_in_nla(ao, ac)


def build_char(cid, dn, h, cskin, ccloth):
    reset()
    me = base_human(cid, h)
    vs = [v.index for v in me.data.vertices if v.co.z > h * 0.5 and abs(v.co.x) < h * 0.12]
    cs = [v.index for v in me.data.vertices if v.co.z <= h * 0.52]
    as_ = [v.index for v in me.data.vertices if abs(v.co.x) > h * 0.12 and v.co.z > h * 0.52]
    vcol_mesh(me, [(vs, (*cskin, 1.0)), (cs, (*ccloth, 1.0)), (as_, (*cskin, 1.0))])
    me.data.materials.append(vcol_mat())
    bpy.context.view_layer.objects.active = me
    bpy.ops.object.origin_set(type='ORIGIN_GEOMETRY', center='BOUNDS')
    ao = rig(cid + '_Rig', h)
    bind(me, ao)
    anim_idle(ao, h)
    anim_walk(ao, h)
    os.makedirs(CHAR_SOURCE, exist_ok=True)
    os.makedirs(CHAR_EXPORTS, exist_ok=True)
    glb = os.path.join(CHAR_EXPORTS, cid + '.glb')
    blend = os.path.join(CHAR_SOURCE, cid + '.blend')
    ao.select_set(True); me.select_set(True)
    bpy.context.view_layer.objects.active = ao
    export_glb(ao, glb)
    bpy.ops.wm.save_as_mainfile(filepath=blend)
    print('OK', dn, '(' + cid + '):', glb, 'tris=' + str(len(me.data.polygons)))


# ===========================================================================
# CHARACTERS CH-004 through CH-016
# ===========================================================================
# (id, name, height, skin RGB, cloth RGB)
chars = [
    ('CH-004_Beatrice', 'Beatrice', 1.65, (0.86, 0.70, 0.55), (0.40, 0.45, 0.60)),
    ('CH-005_Brijeshwar_Lahiri', 'Brijeshwar Lahiri', 1.70, (0.72, 0.55, 0.42), (0.30, 0.32, 0.38)),
    ('CH-006_Giridhar_Lakshmipati', 'Giridhar Lakshmipati', 1.72, (0.76, 0.58, 0.44), (0.25, 0.28, 0.34)),
    ('CH-007_Piuba', 'Piuba', 1.60, (0.78, 0.60, 0.46), (0.55, 0.40, 0.35)),
    ('CH-008_Manish_Lodhi', 'Manish Lodhi', 1.75, (0.74, 0.56, 0.42), (0.45, 0.48, 0.52)),
    ('CH-009_Mahant_Bhanudaas', 'Mahant Bhanudaas', 1.68, (0.80, 0.62, 0.48), (0.50, 0.30, 0.30)),
    ('CH-010_Court_Poet', 'Court Poet', 1.70, (0.78, 0.60, 0.46), (0.35, 0.38, 0.45)),
    ('CH-011_Singer_Western_Province', 'Singer of the Western Province', 1.63, (0.82, 0.64, 0.50), (0.70, 0.50, 0.60)),
    ('CH-012_The_Weaver', 'The Weaver', 1.65, (0.76, 0.58, 0.44), (0.40, 0.45, 0.40)),
    ('CH-013_Princess_Singer', 'Princess Singer', 1.60, (0.88, 0.72, 0.58), (0.60, 0.40, 0.50)),
    ('CH-014_Reforming_Lexicographer', 'Reforming Lexicographer', 1.68, (0.80, 0.62, 0.48), (0.38, 0.42, 0.48)),
    ('CH-015_Teacher_Poet', 'Teacher Poet', 1.70, (0.78, 0.60, 0.46), (0.42, 0.46, 0.50)),
    ('CH-016_The_Ancestor', 'The Ancestor', 1.72, (0.70, 0.54, 0.40), (0.32, 0.34, 0.38)),
]

for cid, dn, h, cskin, ccloth in chars:
    build_char(cid, dn, h, cskin, ccloth)

print('BATCH 2 DONE - Characters CH-004 through CH-016')
