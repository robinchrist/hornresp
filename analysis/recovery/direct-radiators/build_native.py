"""Build a private original-x86 open-baffle prefix fixture from existing stubs."""
from pathlib import Path

root = Path(__file__).resolve().parents[3]
base = root / 'analysis/recovery/topologies'
out = Path(__file__).resolve().parent / 'native'
out.mkdir(exist_ok=True)
source = (base / 'native_oracle.c').read_text()
rounder = """static Variant *STD baffle_round(Variant *out, Variant *value, int digits) {
    if(digits!=1) fail(92);
    volatile double scaled=number(value)*10;
    double rounded;
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(scaled) : "st");
    return put(out,rounded/10);
}
"""
source=source.replace('static void missing(void)',rounder+'static void missing(void)',1)
addition = '''if (request.operation == 303) {
        /* f,area,length,Qre,Qim,Pre,Pim. Original cylindrical forward propagator. */
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x11874a8,6.2831853071795864769*request.input[0]/34400);
        for(int i=0;i<4;i++) copy(&outputs[i],&inputs[3+i]);
        typedef void(STD *Fn)(Variant*,Variant*,Variant*,Variant*,Variant*,Variant*);
        ((Fn)0x10fca10)(&inputs[1],&inputs[2],&outputs[0],&outputs[1],&outputs[2],&outputs[3]);
    } else if (request.operation == 301) {
        /* space, baffle area, effective driver area, front/rear entered lengths. */
        *(u16 *)0x11873e2=request.input[3]<=.1?0xffff:0;
        *(u16 *)0x11873e4=request.input[4]<=.1?0xffff:0;
        install(0x4011c8,baffle_round); install(0x4011c4,to_double);
        typedef void(STD *Fn)(Variant*,Variant*,Variant*,Variant*,Variant*,Variant*);
        ((Fn)0x1180330)(&inputs[0],&inputs[1],&inputs[2],&inputs[3],&inputs[4],&outputs[0]);
        copy(&outputs[1],(Variant*)0x1188870);copy(&outputs[2],(Variant*)0x1188880);
    } else if (request.operation == 300 || request.operation == 302) {
        /* f, Sd, baffle area, entered front length, entered rear length, space. */
        capture_compound_prefix = 1;
        double area=request.input[2], lf=request.input[3], lr=request.input[4];
        Request geometry={150,{0,area,area,area,area,area,lf,0,0,lr,request.input[0],request.input[5]}};
        dispatch_setup(&geometry);
        *(u16 *)0x1188410=0xffff;
        if(request.operation==302) {
            *(u16*)0x1188410=0; *(u16*)0x118728a=-1;
            for(int i=4;i<20;i++) dispatch_values[i]=0;
            static u16 l12[]={'L','1','2',0}; dispatch_profile=l12;
        }
        *(u16 *)0x11873e0=request.operation==302?0:0xffff;
        *(u16 *)0x11873e2=request.operation!=302 && lf<=.1?0xffff:0;
        *(u16 *)0x11873e4=request.operation!=302 && lr<=.1?0xffff:0;
        *(u32 *)0x11878dc=0x457efc;
        put((Variant *)0x1187950,request.input[1]);
        put((Variant *)0x118783c,0); put((Variant *)0x1187bc0,0);
        put((Variant *)0x1187acc,0); put((Variant *)0x1187118,0);
        put((Variant *)0x1187adc,6.2831853071795864769*request.input[0]);
        put((Variant *)0x11874a8,6.2831853071795864769*request.input[0]/34400);
        typedef void(STD *Fn)(void);
        ((Fn)0x10c0d20)(); ((Fn)0x10d8070)(); fail(99);
    } else '''
needle='if (request.operation == 210 || request.operation == 211) {'
assert needle in source
source=source.replace(needle,addition+needle,1)
(out/'generated.c').write_text(source)
builder=(base/'build_native.py').read_text().replace("out = root / 'analysis/recovery/topologies/native'",f"out = Path({str(out)!r})")
builder=builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')",f"str(Path({str(out/'generated.c')!r}))")
builder=builder.replace('(0x10f7290, 0x10f7570)', '(0x1180330, 0x1180d30), (0x10f7290, 0x10f7570)')
exec(compile(builder,str(base/'build_native.py'),'exec'),{'__file__':str(base/'build_native.py')})
