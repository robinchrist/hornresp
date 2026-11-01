"""Bind native lazy DLL thunks to API names and documented 32-bit stack ABIs."""
import hashlib,json,re,struct
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
b=(ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(b).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
# Handles and opaque structures retain pointer width without inventing their fields.
signatures={
 'SelectObject':('gdi32','void *','void *dc, void *object',8,'wingdi'),
 'LineTo':('gdi32','int','void *dc, int x, int y',12,'wingdi'),
 'BitBlt':('gdi32','int','void *destination, int x, int y, int width, int height, void *source, int source_x, int source_y, unsigned int raster_operation',36,'wingdi'),
 'Rectangle':('gdi32','int','void *dc, int left, int top, int right, int bottom',20,'wingdi'),
 'MoveToEx':('gdi32','int','void *dc, int x, int y, void *previous_point',16,'wingdi'),
 'CreatePen':('gdi32','void *','int style, int width, unsigned int color',12,'wingdi'),
 'CreateCompatibleDC':('gdi32','void *','void *dc',4,'wingdi'),
 'CreateCompatibleBitmap':('gdi32','void *','void *dc, int width, int height',12,'wingdi'),
 'GetCursorPos':('user32','int','void *point',4,'winuser'),
 'CreateBrushIndirect':('gdi32','void *','const void *brush_description',4,'wingdi'),
 'DeleteUrlCacheEntryA':('wininet.dll','int','const char *url',4,'wininet'),
 'URLDownloadToFileA':('urlmon','int','void *caller, const char *url, const char *filename, unsigned int reserved, void *callback',20,'urlmon'),
 'ShellExecuteA':('shell32.dll','void *','void *window, const char *operation, const char *filename, const char *parameters, const char *directory, int show_command',24,'shellapi'),
}
def cstring(address):
 assert 0x400000<=address<0x1187000
 off=address-0x400000;end=b.index(0,off,off+128)
 return b[off:end].decode('ascii')
records=[]
pattern=rb'\xa1(.{4})\x0b\xc0\x74\x02\xff\xe0\x68(.{4})\xb8\x10\x72\x41\x00\xff\xd0\xff\xe0'
for m in re.finditer(pattern,b,re.S):
 address=m.start()+0x400000;cache=struct.unpack('<I',m[1])[0];descriptor=struct.unpack('<I',m[2])[0]
 assert 0x400000<=descriptor<0x1187000-24 and 0x1187000<=cache<0x1190000
 fields=struct.unpack_from('<6I',b,descriptor-0x400000)
 dll,name=map(cstring,fields[:2]);expected,returns,args,cleanup,header=signatures[name]
 assert dll==expected and fields[2]==0x40000 and cache==fields[3]+8 and fields[4:]==(0,0)
 assert cleanup==4*len(args.split(','))
 url=f'https://learn.microsoft.com/en-us/windows/win32/api/{header}/nf-{header}-{name.lower()}'
 if name=='URLDownloadToFileA':url='https://learn.microsoft.com/en-us/previous-versions/windows/internet-explorer/ie-developer/platform-apis/ms775123(v=vs.85)'
 records.append(dict(function=hex(address),name=name,dll=dll,descriptor=hex(descriptor),descriptor_bytes=b[descriptor-0x400000:descriptor-0x400000+24].hex(),instruction=m[0].hex(),cache=hex(cache),declaration=f'{returns} __stdcall {name}({args});',expected_cleanup=cleanup,source_url=url))
assert len(records)==13 and {r['name'] for r in records}==set(signatures)
objects=json.loads((ROOT/'analysis/initial/evidence/vb6-objects.json').read_text())['objects']
assert sum(o['api_declares'] for o in objects)==len(records)
(ROOT/'analysis/initial/evidence/vb6-api-thunks.json').write_text(json.dumps(records,indent=2)+'\n')
print(f'{len(records)} byte-verified DLL thunks')
