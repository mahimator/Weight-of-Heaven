"""
The Weight of Heaven - PS1/PSX Asset Builder
Builds character models (single mesh, vertex-shaded) and object props,
with minimal Godot-friendly rigs and Blender-authored animations (no Mixamo).
Exports editable sources and Godot-ready GLBs into the repository's assets/models folders.

Run from the repository root: blender --background --python tools/asset-build/build_ps1_assets.py
"""
import bpy, bmesh, math, os
from mathutils import Vector

PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CHAR_SOURCE = os.path.join(PROJECT_ROOT, "assets", "models", "characters", "source")
CHAR_EXPORTS = os.path.join(PROJECT_ROOT, "assets", "models", "characters", "exports")
MECH_SOURCE = os.path.join(PROJECT_ROOT, "assets", "models", "mechanisms", "source")
MECH_EXPORTS = os.path.join(PROJECT_ROOT, "assets", "models", "mechanisms", "exports")
H = 1.75  # consistent human scale (meters)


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

    cube((0, 0, hz), sw * 0.95, th, sw * 0.62)          # torso
    cube((0, 0, hz + th + bh), bh * 0.85, bh, bh * 0.80) # head
    cyl((-sw / 2 - al / 2, 0, hz + th * 0.55), lr, al, lr)  # L arm
    cyl((sw / 2 + al / 2, 0, hz + th * 0.55), lr, al, lr)   # R arm
    cyl((-hw / 2, 0, hz - ll / 2), lr, ll, lr)              # L leg
    cyl((hw / 2, 0, hz - ll / 2), lr, ll, lr)               # R leg
    fr = lr * 1.8
    cube((-hw / 2, 0, lr * 0.6), fr, lr * 0.6, fr * 1.4)    # L foot
    cube((hw / 2, 0, lr * 0.6), fr, lr * 0.6, fr * 1.4)     # R foot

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


def build_obj(oid, bfn, sub):
    reset()
    ob = bfn()
    bpy.context.collection.objects.link(ob)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.origin_set(type='ORIGIN_GEOMETRY', center='BOUNDS')
    ob.data.materials.append(vcol_mat(oid))
    os.makedirs(MECH_SOURCE, exist_ok=True)
    os.makedirs(MECH_EXPORTS, exist_ok=True)
    glb = os.path.join(MECH_EXPORTS, oid + '.glb')
    blend = os.path.join(MECH_SOURCE, oid + '.blend')
    ob.select_set(True); bpy.context.view_layer.objects.active = ob
    export_glb(ob, glb)
    bpy.ops.wm.save_as_mainfile(filepath=blend)
    print('OK obj', oid, glb, 'verts=' + str(len(ob.data.vertices)) +
          ' tris=' + str(len(ob.data.polygons)))


def mk_book():
    bm = bmesh.new()
    for s in (-1, 1):
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.04; v.co.y *= 0.18; v.co.z *= 0.14
            v.co.x += s * 0.05; v.co.z += 0.08
    me = bpy.data.meshes.new('Book')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-001_OpenBook', me)


def mk_bm():
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.02; v.co.y *= 0.03; v.co.z *= 0.16; v.co.z += 0.08
    me = bpy.data.meshes.new('Bm')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-001_Bookmark', me)


def mk_cup():
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, segments=8, radius1=1.0, radius2=1.0, depth=1.0,
                          cap_ends=True, cap_tris=False)
    for v in bm.verts:
        v.co.x *= 0.09; v.co.y *= 0.09; v.co.z *= 0.13; v.co.z += 0.065
    me = bpy.data.meshes.new('Cup')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-001_RepairedCup', me)


def mk_ration():
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.14; v.co.y *= 0.06; v.co.z *= 0.22; v.co.z += 0.11
    me = bpy.data.meshes.new('Rat')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-007_RationBag', me)


def mk_ev():
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.11; v.co.y *= 0.006; v.co.z *= 0.15; v.co.z += 0.075
    me = bpy.data.meshes.new('Ev')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-014_EvidenceFragment', me)


def mk_letter():
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.12; v.co.y *= 0.07; v.co.z *= 0.10; v.co.z += 0.05
    me = bpy.data.meshes.new('Let')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-019_LetterBundle', me)


def mk_garland():
    bm = bmesh.new()
    segs = 12; r = 0.30
    cv = bm.verts.new(Vector((0, 0, 0)))
    verts = []
    for i in range(segs):
        a = i / segs * 2 * math.pi
        verts.append(bm.verts.new(Vector((math.cos(a) * r, math.sin(a) * r, 0.0))))
    for i in range(segs):
        bm.faces.new((cv, verts[i], verts[(i + 1) % segs]))
    me = bpy.data.meshes.new('Gar')
    bm.to_mesh(me); bm.free()
    ob = bpy.data.objects.new('INT-029_RotatingGarland', me)
    bpy.context.collection.objects.link(ob)
    return ob


def mk_loom():
    bm = bmesh.new()
    for px, py in [(-0.12, -0.12), (0.12, -0.12), (-0.12, 0.12), (0.12, 0.12)]:
        bmesh.ops.create_cube(bm, size=1.0)
        for v in bm.verts:
            v.co.x *= 0.03; v.co.y *= 0.03; v.co.z *= 0.5
            v.co.x += px; v.co.y += py; v.co.z += 0.25
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= 0.28; v.co.y *= 0.03; v.co.z *= 0.04; v.co.z += 0.52
    me = bpy.data.meshes.new('Loom')
    bm.to_mesh(me); bm.free()
    return bpy.data.objects.new('INT-030_Loom', me)


if __name__ == "__main__":
    print("=" * 60)
    print("PS1 Asset Builder - The Weight of Heaven")
    print("=" * 60)
    # Characters (P0)
    build_char('CH-001_Dev', 'Dev', 1.72, (0.78, 0.60, 0.46), (0.45, 0.38, 0.34))
    build_char('CH-002_Gayatri', 'Gayatri', 1.62, (0.84, 0.66, 0.52), (0.70, 0.50, 0.40))
    build_char('CH-003_Virgil', 'Virgil', 1.80, (0.72, 0.58, 0.44), (0.30, 0.34, 0.40))
    # NPC shared bases
    build_char('NPC-001_Slim', 'NPC Slim', 1.68, (0.80, 0.62, 0.48), (0.50, 0.44, 0.40))
    build_char('NPC-002_Average', 'NPC Avg', 1.75, (0.78, 0.60, 0.46), (0.42, 0.46, 0.50))
    build_char('NPC-003_Broad', 'NPC Broad', 1.80, (0.76, 0.58, 0.44), (0.35, 0.38, 0.42))
    build_char('NPC-004_Older', 'NPC Older', 1.66, (0.82, 0.64, 0.50), (0.45, 0.42, 0.45))
    # Objects
    build_obj('INT-001_OpenBook', mk_book, 'INT-001_Inspectables')
    build_obj('INT-001_Bookmark', mk_bm, 'INT-001_Inspectables')
    build_obj('INT-001_RepairedCup', mk_cup, 'INT-001_Inspectables')
    build_obj('INT-007_RationBag', mk_ration, 'INT-007_RationBag')
    build_obj('INT-014_EvidenceFragment', mk_ev, 'INT-014_EvidenceObject')
    build_obj('INT-019_LetterBundle', mk_letter, 'INT-019_LetterBundle')
    build_obj('INT-029_RotatingGarland', mk_garland, 'INT-029_RotatingGarlands')
    build_obj('INT-030_Loom', mk_loom, 'INT-030_WorkingLoom')
    print("=" * 60)
    print("DONE - All P0 assets exported to ./models/")
    print("=" * 60)
