import gzip,struct,io,pathlib,copy,datetime,shutil,json
ROOT=pathlib.Path(__file__).resolve().parents[1]
class Tag:
 def __init__(self,k,v):self.k,self.v=k,v
 def __eq__(self,o):return isinstance(o,Tag) and (self.k,self.v)==(o.k,o.v)
def decode(raw):
 f=io.BytesIO(raw)
 def n(s):return struct.unpack('>'+s,f.read(struct.calcsize('>'+s)))[0]
 def st():return f.read(n('H')).decode('utf-8')
 def read(k):
  if 1<=k<=6:v=n({1:'b',2:'h',3:'i',4:'q',5:'f',6:'d'}[k])
  elif k==7:v=f.read(n('i'))
  elif k==8:v=st()
  elif k==9:
   a=n('B');v=(a,[read(a) for _ in range(n('i'))])
  elif k==10:
   v={}
   while True:
    a=n('B')
    if not a:break
    name=st();v[name]=read(a)
  elif k in (11,12):v=[n('i' if k==11 else 'q') for _ in range(n('i'))]
  else:raise ValueError(k)
  return Tag(k,v)
 k=n('B');name=st();return name,read(k)
def encode(name,root):
 def n(s,v):return struct.pack('>'+s,v)
 def st(s):
  b=s.encode('utf-8');return n('H',len(b))+b
 def write(t):
  k,v=t.k,t.v
  if 1<=k<=6:return n({1:'b',2:'h',3:'i',4:'q',5:'f',6:'d'}[k],v)
  if k==7:return n('i',len(v))+v
  if k==8:return st(v)
  if k==9:return n('B',v[0])+n('i',len(v[1]))+b''.join(write(x) for x in v[1])
  if k==10:return b''.join(n('B',x.k)+st(key)+write(x) for key,x in v.items())+b'\0'
  if k in (11,12):return n('i',len(v))+b''.join(n('i' if k==11 else 'q',x) for x in v)
 return n('B',root.k)+st(name)+write(root)
def values(t):return [x.v for x in t.v[1]]
def main():
 backup=ROOT/'backups'/('footprints-'+datetime.datetime.now().strftime('%Y%m%d-%H%M%S'))
 base=ROOT/'data/minecraft/structure/village/desert';total=0
 for group in ('houses','streets','town_centers'):
  for p in sorted((base/group).glob('*.nbt')):
   name,root=decode(gzip.decompress(p.read_bytes()));original=copy.deepcopy(root)
   size=values(root.v['size']);entities=root.v['entities'].v[1]
   markers=[e for e in entities if e.v['nbt'].v.get('id',Tag(8,'')).v=='minecraft:marker' and 'mint_village_piece' in values(e.v['nbt'].v['Tags'])]
   assert len(markers)==1,(p,len(markers))
   e=markers[0];pos=values(e.v['pos']);nbt=e.v['nbt'].v
   data=nbt.setdefault('data',Tag(10,{}));assert data.k==10
   payload={'version':Tag(3,1),'structure':Tag(8,'minecraft:village/desert/'+p.relative_to(base).with_suffix('').as_posix()),'width':Tag(3,size[0]),'depth':Tag(3,size[2]),'min_x':Tag(6,0.5-pos[0]),'min_z':Tag(6,0.5-pos[2]),'max_x':Tag(6,size[0]-0.5-pos[0]),'max_z':Tag(6,size[2]-0.5-pos[2])}
   data.v['mint_footprint']=Tag(10,payload)
   # Baseline south-facing local coordinates; natural jigsaw rotation rotates this yaw.
   nbt['Rotation']=Tag(9,(5,[Tag(5,0.0),Tag(5,0.0)]))
   if root==original:continue
   out=encode(name,root);assert decode(out)==(name,root)
   for key in original.v:
    if key!='entities':assert original.v[key]==root.v[key],(p,key)
   for old,new in zip(original.v['entities'].v[1],root.v['entities'].v[1]):
    for key in old.v:
     if key!='nbt':assert old.v[key]==new.v[key]
    for key in old.v['nbt'].v:
     if key not in ('data','Rotation'):assert old.v['nbt'].v[key]==new.v['nbt'].v[key]
   target=backup/p.relative_to(ROOT);target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,target)
   p.write_bytes(gzip.compress(out));assert decode(gzip.decompress(p.read_bytes()))==(name,root)
   total+=1
 print('Updated templates:',total)
 print('Backup:',backup)
if __name__=='__main__':main()
