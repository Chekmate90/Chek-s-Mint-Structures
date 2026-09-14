"""Execute the actual outline raster/flood/render mcfunctions in a small test interpreter.
Minecraft selectors, terrain sampling and display rendering still require an in-game test.
"""
import copy,json,math,re,unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class Returned(Exception):pass
def snbt(s):
 s=re.sub(r'([\{,])\s*([A-Za-z_][\w]*):',r'\1"\2":',s)
 s=re.sub(r'(-?\d+(?:\.\d+)?)[bdf](?=[,\]}]|$)',r'\1',s)
 return json.loads(s)
class Engine:
 def __init__(self):
  self.s={};self.d={};self.edges=[];self.bounds=None;self.commands=0
 def tokens(self,path):return [int(x) if x.isdigit() else x for x in re.findall(r'[^.\[\]]+',path)]
 def get(self,path):
  v=self.d
  for k in self.tokens(path):v=v[k]
  return v
 def exists(self,path):
  if path.startswith('{'):
   return all(self.d.get(k)==v for k,v in snbt(path).items())
  try:self.get(path);return True
  except (KeyError,IndexError):return False
 def set(self,path,value):
  keys=self.tokens(path);v=self.d
  for k in keys[:-1]:
   if isinstance(v,dict):v=v.setdefault(k,{})
   else:v=v[k]
  v[keys[-1]]=copy.deepcopy(value)
 def remove(self,path):
  keys=self.tokens(path);v=self.d
  for k in keys[:-1]:v=v[k]
  del v[keys[-1]]
 def fn(self,name,args=None):
  if name=='outline/corners':
   x0,z0,x1,z1=self.bounds
   self.s.update({'#pminx':x0,'#pminz':z0,'#pmaxx':x1,'#pmaxz':z1});return 1
  if name=='outline/display':
   self.edges.append(copy.deepcopy(self.d['edge']));self.s['#edges']+=1;return 1
  text=(ROOT/'data/mint/function'/(name+'.mcfunction')).read_text()
  try:
   for line in text.splitlines():
    if not line or line.startswith('#'):continue
    if line.startswith('$'):
     line=re.sub(r'\$\((\w+)\)',lambda m:str(args[m[1]]),line[1:])
    self.run(line)
  except Returned:pass
  return 1
 def run(self,c):
  self.commands+=1
  assert self.commands<4000000,'unbounded execution'
  a=c.split()
  if c.startswith('return'):
   if c.startswith('return run '):self.run(c[11:])
   raise Returned()
  if c.startswith('execute '):
   prefix,cmd=c[8:].split(' run ',1)
   if prefix.startswith('store result '):
    b=prefix.split();value=self.run(cmd)
    if b[2]=='score':self.s[b[3]]=value
    else:self.set(b[4],int(value))
    return value
   if prefix.startswith(('at ','positioned ','rotated ')):return self.run(cmd)
   b=prefix.split();invert=b[0]=='unless'
   if b[1]=='score':
    lhs=self.s.get(b[2],0);op=b[4]
    if op=='matches':
     spec=b[5]
     if '..' in spec:
      lo,hi=spec.split('..');ok=(not lo or lhs>=int(lo)) and (not hi or lhs<=int(hi))
     else:ok=lhs==int(spec)
    else:
     rhs=self.s.get(b[5],0);ok={'=':lhs==rhs,'<':lhs<rhs,'>':lhs>rhs,'<=':lhs<=rhs,'>=':lhs>=rhs}[op]
   elif b[1:3]==['data','storage']:ok=self.exists(b[4])
   else:raise AssertionError(prefix)
   if ok!=invert:return self.run(cmd)
   return 0
  if a[:2]==['scoreboard','players']:
   verb,target=a[2],a[3]
   if verb=='get':return self.s[target]
   if verb=='set':self.s[target]=int(a[5])
   elif verb=='add':self.s[target]=self.s.get(target,0)+int(a[5])
   elif verb=='remove':self.s[target]=self.s.get(target,0)-int(a[5])
   elif verb=='operation':
    op=a[5];v=self.s[a[6]];old=self.s.get(target,0)
    self.s[target]={'=':lambda:v,'+=':lambda:old+v,'-=':lambda:old-v,'*=':lambda:old*v,'/=':lambda:math.trunc(old/v),'<':lambda:min(old,v),'>':lambda:max(old,v)}[op]()
   else:raise AssertionError(c)
   return self.s[target]
  if a[:3]==['data','get','storage']:
   v=self.get(a[4]);return len(v) if isinstance(v,(list,dict)) else math.floor(v)
  if a[:3]==['data','remove','storage']:self.remove(a[4]);return 1
  if a[:3]==['data','modify','storage']:
   path=a[4]
   if ' set value ' in c:self.set(path,snbt(c.split(' set value ',1)[1]))
   elif ' append from storage ' in c:self.get(path).append(copy.deepcopy(self.get(a[-1])))
   else:raise AssertionError(c)
   return 1
  if a[0]=='function':
   args=self.get(a[-1]) if 'with storage' in c else None
   return self.fn(a[1].removeprefix('mint:'),args)
  if a[0] in ('tellraw','tag'):return 1
  raise AssertionError(c)
class OutlineTests(unittest.TestCase):
 def scenario(self,rects,center):
  e=Engine();minx=min(a for a,b,c,d in rects);minz=min(b for a,b,c,d in rects);maxx=max(c for a,b,c,d in rects);maxz=max(d for a,b,c,d in rects)
  ox,oz=minx-24,minz-24;nx,nz=(maxx-minx+54)//6,(maxz-minz+54)//6
  e.s.update({'#ox':ox,'#oz':oz,'#nx':nx,'#nz':nz,'#cx':(center[0]-ox)//6,'#cz':(center[1]-oz)//6,'#six':6,'#two':2,'#edges':0,'#skipped':0})
  e.d.update(rectangles=[],solid={},outside={},queue=[],busy=1,phase='raster')
  for rect in rects:e.bounds=rect;e.fn('outline/piece')
  e.fn('outline/next_rectangle')
  batches=0
  while e.d['busy']:
   e.fn('outline/batch');batches+=1
   self.assertLess(batches,2000)
  solid={tuple(map(int,k[1:].split('_'))) for k in e.d['solid']}
  outside={tuple(map(int,k[1:].split('_'))) for k in e.d['outside']}
  inside={(x,z) for x in range(nx) for z in range(nz)}-outside
  self.assertTrue(solid<=inside)
  # Every occupied cell must belong to a single connected enclosure.
  todo=[next(iter(inside))];seen=set(todo)
  while todo:
   x,z=todo.pop()
   for v in [(x-1,z),(x+1,z),(x,z-1),(x,z+1)]:
    if v in inside and v not in seen:seen.add(v);todo.append(v)
  self.assertEqual(seen,inside)
  expected=set()
  for x,z in inside:
   for neighbor,edge in [((x-1,z),(ox+x*6,oz+z*6,.15,6.0)),((x+1,z),(ox+(x+1)*6,oz+z*6,.15,6.0)),((x,z-1),(ox+x*6,oz+z*6,6.0,.15)),((x,z+1),(ox+x*6,oz+(z+1)*6,6.0,.15))]:
    if neighbor in outside:expected.add(edge)
  actual=[(v['x'],v['z'],v['sx'],v['sz']) for v in e.edges]
  self.assertEqual(set(actual),expected);self.assertEqual(len(actual),len(expected))
  self.assertLessEqual(len(actual),512)
  return e,inside,solid
 def test_l_shape_preserves_concavity(self):
  e,inside,_=self.scenario([(0,0,12,90),(0,0,90,12)],(6,6))
  bbox=(max(x for x,z in inside)-min(x for x,z in inside)+1)*(max(z for x,z in inside)-min(z for x,z in inside)+1)
  self.assertLess(len(inside),bbox)
 def test_courtyard_hole_is_filled(self):
  e,inside,solid=self.scenario([(0,0,96,6),(0,90,96,96),(0,0,6,96),(90,0,96,96)],(3,3))
  self.assertGreater(len(inside),len(solid))
 def test_separated_negative_coordinate_buildings_connect(self):
  self.scenario([(-2600,-2500,-2585,-2490),(-2530,-2420,-2510,-2400)],(-2590,-2495))
 def test_single_piece_minimal_grid(self):self.scenario([(0,0,0,0)],(0,0))
 def test_function_links_and_json(self):
  root=ROOT/'data/mint/function'
  for p in root.rglob('*.mcfunction'):
   for line in p.read_text().splitlines():
    if line.startswith('#'):continue
    for ref in re.findall(r'function mint:([\w/]+)',line):self.assertTrue((root/(ref+'.mcfunction')).exists(),(p,ref))
    m=re.search(r'tellraw @\w(?:\[[^\]]*\])? (.*)',line)
    if m:json.loads(m[1])
if __name__=='__main__':unittest.main()
