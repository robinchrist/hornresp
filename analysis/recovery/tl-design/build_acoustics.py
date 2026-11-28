"""Pin original TL-designed OD loads through the main rear-None prefix."""
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
BASE=ROOT/'analysis/recovery/topologies'
HERE=Path(__file__).resolve().parent/'acoustics'
OUT=HERE/'native'
OUT.mkdir(parents=True,exist_ok=True)
source=(BASE/'native_oracle.c').read_text()
addition='''if(request.operation==310) {
        /* S1,S2,S3,L12,L23,f,Sd,space. TL is Par/Par, OD at S2. */
        capture_compound_prefix=1;
        Request geometry={110,{2,request.input[0],request.input[1],request.input[2],
            request.input[2],request.input[3],request.input[4],0,request.input[5],request.input[7],0,2}};
        dispatch_setup(&geometry);
        *(u16*)0x1188418=-1;
        *(u32*)0x11878dc=0x457efc;
        put((Variant*)0x1187950,request.input[6]);
        put((Variant*)0x1187acc,0);put((Variant*)0x1187118,0);
        put((Variant*)0x118783c,0);put((Variant*)0x1187bc0,0);
        put((Variant*)0x1187adc,6.2831853071795864769*request.input[5]);
        put((Variant*)0x11874a8,6.2831853071795864769*request.input[5]/34400);
        typedef void(STD *Fn)(void);
        ((Fn)0x10c0d20)();((Fn)0x10d8070)();fail(99);
    } else '''
needle='if (request.operation == 210 || request.operation == 211) {'
assert needle in source
(HERE/'native_oracle.c').write_text(source.replace(needle,addition+needle,1))
builder=(BASE/'build_native.py').read_text()
builder=builder.replace("out = root / 'analysis/recovery/topologies/native'",f"out = Path({str(OUT)!r})")
builder=builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')",f"str(Path({str(HERE/'native_oracle.c')!r}))")
exec(compile(builder,str(BASE/'build_native.py'),'exec'),{'__file__':str(BASE/'build_native.py')})
