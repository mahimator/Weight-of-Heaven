import bpy, bmesh, math, os
from mathutils import Vector

SP='/Users/madhavtrivedi/weight-of-heaven/models/shared_props/containers'

# Clean scene
bpy.ops.object.select_all(action='SELECT')
bpy.ops.object.delete(use_global=False)
for ob in list(bpy.data.objects):
    bpy.data.objects.remove(ob, do_unlink=True)
for blk in (bpy.data.meshes, bpy.data.materials, bpy.data.actions):
    for it in list(blk):
        blk.remove(it)

def vcol_mat(name):
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out = nt.nodes.new('ShaderNodeOutputMaterial')
    bsdf = nt.nodes.new('ShaderNodeBsdfPrincipled')
    vc = nt.nodes.new('ShaderNodeVertexColor')
    vc.layer_name = 'Col'
    nt.links.new(vc.outputs['Color'], bsdf.inputs['Base Color'])
    nt.links.new(bsdf.outputs['BSDF'], out.inputs['Surface'])
    bsdf.inputs['Roughness'].default_value = 0.9
    return mat

def export_glb(ob, fp):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.gltf(filepath=fp, export_format='GLB', use_selection=True)

def build(oid, bfn, sub, color):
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
    od = os.path.join(SP, sub)
    os.makedirs(od, exist_ok=True)
    export_glb(ob, os.path.join(od, oid + '.glb'))
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(od, oid + '.blend'))
    print('OK', oid, 'verts=', len(ob.data.vertices), 'tris=', len(ob.data.polygons))

def mk_pulley():
    bm = bmesh.new()
    segs = 12
    r = 0.08
    outer = []
    for i in range(segs):
        a = i / segs * 2 * math.pi
        outer.append(bm.verts.new(Vector((math.cos(a)*r, math.sin(a)*r, 0.0))))
    inner = []
    for i in range(segs):
        a = i / segs * 2 * math.pi
        inner.append(bm.verts.new(Vector((math.cos(a)*r*0.5, math.sin(a)*r*0.5, 0.0))))
    for i in range(segs):
        bm.faces.new((outer[i], outer[(i+1)%segs], inner[(i+1)%segs], inner[i]))
    me = bpy.data.meshes.new('PulleyMesh')
    bm.to_mesh(me)
    bm.free()
    return bpy.data.objects.new('PulleyObj', me)

def mk_wheel():
    bm = bmesh.new()
    segs = 12
    r = 0.10
    cv = bm.verts.new(Vector((0, 0, 0)))
    outer = []
    for i in range(segs):
        a = i / segs * 2 * math.pi
        outer.append(bm.verts.new(Vector((math.cos(a)*r, math.sin(a)*r, 0.0))))
    for i in range(segs):
        bm.faces.new((cv, outer[i], outer[(i+1)%segs]))
    me = bpy.data.meshes.new('WheelMesh')
    bm.to_mesh(me)
    bm.free()
    return bpy.data.objects.new('WheelObj', me)

def mk_sluice_wheel():
    bm = bmesh.new()
    segs = 12
    r = 0.12
    cv = bm.verts.new(Vector((0, 0, 0)))
    outer = []
    for i in range(segs):
        a = i / segs * 2 * math.pi
        outer.append(bm.verts.new(Vector((math.cos(a)*r, math.sin(a)*r, 0.0))))
    for i in range(segs):
        bm.faces.new((cv, outer[i], outer[(i+1)%segs]))
    me = bpy.data.meshes.new('SluiceWheelMesh')
    bm.to_mesh(me)
    bm.free()
    return bpy.data.objects.new('SluiceWheelObj', me)

build('Pulley', mk_pulley, 'containers', (0.45, 0.44, 0.46))
build('Wheel', mk_wheel, 'containers', (0.40, 0.38, 0.36))
build('SluiceWheel', mk_sluice_wheel, 'containers', (0.45, 0.44, 0.46))
print('DONE FIXING 3 PROPS')
