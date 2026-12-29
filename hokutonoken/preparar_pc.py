"""Optional lossless ISO packing on PC. No game content is supplied."""
from pathlib import Path
import hashlib, os, struct, sys, zlib, tempfile, collections, concurrent.futures
SIZE = 4610785280
ISO_SHA = "a0dbc21778cb7c07b1b3f105af9a1aeaab89ded87f5d56fe39f79c783ab3f54c"
BLOCK = 131072
def pack_block(b):
    c=zlib.compressobj(4,zlib.DEFLATED,-15)
    data=c.compress(b)+c.flush()
    return (data,1) if len(data)*100<len(b)*97 else (b,0)
def convert(source, target=None):
    if source.stat().st_size!=SIZE:raise ValueError("Tamano de ISO incorrecto")
    image=hashlib.sha256()
    packed=hashlib.sha256()
    index=bytearray()
    used={}
    off=0
    def emit(b):
        nonlocal off
        if target:target.write(b)
        packed.update(b)
        off+=len(b)
    def flush(item):
        digest,job=item
        if digest not in used:
            data,method=job.result()
            if method and hashlib.sha256(zlib.decompress(data,-15)).digest()!=digest:raise IOError("Error de compresion")
            used[digest]=(off,len(data),method)
            emit(data)
        index.extend(struct.pack('<QIB3x',*used[digest]))
    queue=collections.deque()
    with source.open('rb') as f, concurrent.futures.ThreadPoolExecutor(3)as pool:
        while b:=f.read(BLOCK):
            image.update(b)
            digest=hashlib.sha256(b).digest()
            job=None if digest in used else pool.submit(pack_block,b)
            queue.append((digest,job))
            if len(queue)>20:flush(queue.popleft())
            if f.tell()%(256*1024*1024)==0:print("%d%%"%(100*f.tell()/SIZE),flush=True)
        while queue:flush(queue.popleft())
    if image.hexdigest()!=ISO_SHA:raise ValueError("La ISO no corresponde a SLPM_666.60 NTSC-J")
    start=off
    emit(struct.pack('<4sIII',b'BLK1',BLOCK,len(index)//16,0))
    emit(index)
    toc=struct.pack('<BBHIQQQ',1,1,0,0,0,0,SIZE)+struct.pack('<BBHIQQQ',2,0,0,0,SIZE,start,off-start)
    end=off
    emit(toc)
    emit(struct.pack('<8sQQQQII16s',b'PS2PACK2',0,end,len(toc),SIZE//2048,0,2,b'SLPM_666.60'))
    return off,packed.hexdigest()
if __name__=='__main__':
    if len(sys.argv)<2:raise SystemExit("Uso: python preparar_pc.py juego.iso [carpeta de destino]")
    src=Path(sys.argv[1])
    folder=Path(sys.argv[2]) if len(sys.argv)>2 else Path(__file__).resolve().parent/'gamedata'
    folder.mkdir(parents=True,exist_ok=True)
    dest=folder/'hokuto.p2d'
    if dest.exists():raise SystemExit("Ya existe hokuto.p2d. Se conserva.")
    with tempfile.NamedTemporaryFile(dir=folder,delete=False,suffix='.p2d.tmp') as f:
        tmp=Path(f.name)
    try:
        with tmp.open('wb') as f:
            n,h=convert(src,f)
            f.flush();os.fsync(f.fileno())
        check=hashlib.sha256()
        with tmp.open('rb') as f:
            for b in iter(lambda:f.read(1048576),b''):check.update(b)
        if n!=tmp.stat().st_size or h!=check.hexdigest():raise IOError("Error al verificar el paquete")
        if dest.exists():raise FileExistsError(dest)
        tmp.rename(dest)
        (folder/'hokuto.p2d.sha256').write_bytes((h+'  hokuto.p2d\n').encode())
        print(dest,n,h)
    finally:
        if tmp.exists():tmp.unlink()
