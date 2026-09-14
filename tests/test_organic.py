"""Exercise actual organic planning functions and rasterize the real NBT blocks."""
import copy,sys,unittest,re,gzip,math
from pathlib import Path
from collections import deque
from test_outline import Engine,OutlineTests,ROOT,snbt
sys.path.insert(0,str(ROOT/'tools'))
from add_footprints import decode,values
class OrganicEngine(Engine):
 def __init__(self,preview,terrain=lambda x,z:64,unloaded=None):
  super().__init__();self.s=copy.deepcopy(preview.s);self.d=copy.deepcopy(preview.d)
  self.d['organic']={'queue':[],'vertex_heights':{},'busy':1,'phase':'edges'}
  self.s.update({'#rx':1,'#rz':1,'#failed':0,'#planned':0,'#built':0,'#convex':0,'#concave':0,'#pinches':0,'#six':6})
  self.terrain=terrain;self.unloaded=unloaded;self.samples=[]
 def exists(self,path):
  if '{' in path and not path.startswith('{'):
   stem,query=path.split('{',1)
   try:v=self.get(stem)
   except KeyError:return False
   return all(v.get(k)==x for k,x in snbt('{'+query).items())
  return super().exists(path)
 def fn(self,name,args=None):
  if name=='outline/display':return self.fn('organic/edge_from_outline')
  if name=='organic/sample_column':
   x,z=args['x'],args['z'];self.samples.append((x,z))
   if self.unloaded==(x,z):self.s['#sample_fail']=1
   else:self.s['#ground']=max(self.s['#ground'],self.terrain(x,z))
   return 1
  return super().fn(name,args)
 def run(self,c):
  # Namespace-aware paths on top of the narrow interpreter used for preview tests.
  c=re.sub(r'storage mint:organic ([^ ]+)',lambda m:'storage mint:outline organic'+('' if m[1].startswith('{') else '.')+m[1],c)
  if c.startswith('execute ') and ' store result ' in c and not c.startswith('execute store result '):
   condition,store=c[8:].split(' store result ',1)
   return super().run('execute '+condition+' run execute store result '+store)
  return super().run(c)
 def plan(self):
  for _ in range(20000):
   if self.d['organic']['phase'] not in ('edges','vertices'):break
   self.fn('organic/plan_work')
  else:raise AssertionError('planner failed to terminate')
  return self.d['organic']['queue']

def rotated(x,z,r):return {'none':(x,z),'180':(-x,-z),'clockwise_90':(-z,x),'counterclockwise_90':(z,-x)}[r]
def template_blocks(name):
 p=ROOT/'data/minecraft/structure/village/desert/walls'/(name+'.nbt')
 _,nbt=decode(gzip.decompress(p.read_bytes()));pal=[v.v['Name'].v for v in nbt.v['palette'].v[1]]
 return [(values(b.v['pos']),pal[b.v['state'].v]) for b in nbt.v['blocks'].v[1]]
class OrganicTests(unittest.TestCase):
 def preview(self,rects,center):return OutlineTests().scenario(rects,center)
 def test_real_templates_form_closed_concave_ring(self):
  preview,inside,_=self.preview([(0,0,12,90),(0,0,90,12)],(6,6))
  e=OrganicEngine(preview);plan=e.plan()
  self.assertEqual(e.d['organic']['phase'],'build')
  self.assertGreater(e.s['#concave'],0)
  self.assertEqual(e.s['#convex']-e.s['#concave'],4)
  self.assertEqual(len(plan),e.s['#planned'])
  self.assertEqual(len(plan),len(preview.edges)+e.s['#convex']+e.s['#concave'])
  # Execute real template block/air writes at base Y in actual placement order.
  solid=set()
  for item in plan:
   for (x,y,z),block in template_blocks(item['template']):
    if y!=0:continue
    dx,dz=rotated(x,z,item['rotation']);point=(item['x']+dx,item['z']+dz)
    if block=='minecraft:air':solid.discard(point)
    elif block!='minecraft:structure_void':solid.add(point)
  ox,oz=e.s['#ox'],e.s['#oz'];nx,nz=e.s['#nx']*6,e.s['#nz']*6
  q=deque([(ox,oz)]);seen=set(q)
  while q:
   x,z=q.popleft()
   for v in [(x-1,z),(x+1,z),(x,z-1),(x,z+1)]:
    if ox<=v[0]<=ox+nx and oz<=v[1]<=oz+nz and v not in solid and v not in seen:seen.add(v);q.append(v)
  for x,z in inside:self.assertNotIn((ox+6*x+3,oz+6*z+3),seen)
 def test_every_rotated_footprint_uses_highest_ground(self):
  preview,_,_=self.preview([(-2600,-2500,-2585,-2490),(-2530,-2420,-2510,-2400)],(-2590,-2495))
  height=lambda x,z:64+(x//7+z//11)%4
  e=OrganicEngine(preview,terrain=height);plan=e.plan()
  self.assertEqual(e.d['organic']['phase'],'build')
  self.assertEqual({p['rotation'] for p in plan if p['template']=='straight'},{'none','180','clockwise_90','counterclockwise_90'})
  for p in plan:
   expected=max(height(p['x']+x,p['z']+z) for x in range(p['lx'],p['hx']+1) for z in range(p['lz'],p['hz']+1))
   if p['template']=='straight':self.assertEqual(p['y'],expected)
   else:self.assertGreaterEqual(p['y'],expected)
 def test_unloaded_sample_blocks_all_construction(self):
  preview,_,_=self.preview([(0,0,12,24)],(6,6))
  first=OrganicEngine(preview);first.plan()
  e=OrganicEngine(preview,unloaded=first.samples[0]);e.plan()
  self.assertEqual(e.d['organic']['phase'],'plan_failed')
  self.assertEqual(e.s['#built'],0)
 def test_static_macro_links(self):
  OutlineTests().test_function_links_and_json()
if __name__=='__main__':unittest.main()
