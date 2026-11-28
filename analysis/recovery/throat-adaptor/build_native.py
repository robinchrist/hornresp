"""Trace original throat-adaptor load and station propagation in a private image."""

from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'topologies'


def replace_once(source, anchor, replacement):
    assert source.count(anchor) == 1, anchor
    return source.replace(anchor, replacement)


source = 'static int throat_adaptor_fixture;\n'+(BASE/'native_oracle.c').read_text()
source = replace_once(source, 'static void missing(void) { fail(91); }',
                      'static void missing(void) { *(u32 *)0x30010110=(u32)__builtin_return_address(0); fail(91); }')
source = replace_once(source, 'static void install(u32 addr, void *function)',
                      '''static int round_x87_to_i4(void) {
    int result;
    __asm__ volatile("fistpl %0" : "=m"(result));
    return result;
}
static void install(u32 addr, void *function)''')
source = replace_once(source, 'if (base == 10 && exponent == 6 &&',
                      'if (throat_adaptor_fixture && base==10 && exponent==6) return 1e6;\n'
                      '    if (base == 10 && exponent == 6 &&')
source = replace_once(source, 'if (base == 10 && exponent == -7 &&',
                      'if (throat_adaptor_fixture && base==10 && exponent==-7) return 1e-7;\n'
                      '    if (base == 10 && exponent == -7 &&')
anchor = '    if (capture_compound_prefix && __builtin_return_address(0) == (void *)0x10de729)'
source = replace_once(source, anchor, '''
    if(throat_adaptor_fixture && __builtin_return_address(0)==(void *)0x10de729) {
        char *frame=__builtin_frame_address(1);
        double *result=(double *)0x30010080;
        result[0]=number((Variant *)(frame-0xb0));
        result[1]=number((Variant *)(frame-0x294));
        return out;
    }
    if(throat_adaptor_fixture && __builtin_return_address(0)==(void *)0x10e1367) {
        char *frame=__builtin_frame_address(1);
        double *result=(double *)0x30010080;
        if(throat_adaptor_fixture==407) {
            int offsets[]={0x220,0x420,0x490,0xd0};
            for(int i=0;i<4;i++) result[i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
        result[2]=number((Variant *)(frame-0x1b0));
        result[3]=number((Variant *)(frame-0x3b0));
        result[4]=number(source_displays[1]);
        result[5]=number(source_displays[2]);
        result[6]=number(source_displays[1]+2);
        result[7]=number(source_displays[2]+2);
        result[8]=number((Variant *)0x11877a4);
        fail(0);
    }
'''+anchor)
source = replace_once(source, 'if (capture_compound_prefix && base == 10 && exponent == 5',
                      'if (!throat_adaptor_fixture && capture_compound_prefix && base == 10 && exponent == 5')
anchor = '    } else if (request.operation >= 200 && request.operation <= 203) {'
source = replace_once(source, anchor, '''
    } else if (request.operation == 406 || request.operation == 407) {
        /* f, Vtc, Atc, Ap1, Lp, lumped, profile, topology, Ap1 caption. */
        throat_adaptor_fixture=request.operation;
        double f=request.input[0], volume=request.input[1], area=request.input[2];
        int mode=(int)request.input[7], profile=(int)request.input[6];
        Request geometry={111,{mode,100,200,400,500,600,30,25,50,40,f,2}};
        if(mode>=4) geometry=(Request){130,{mode-3,100,200,400,500,30,25,50,f,150,300,60}};
        dispatch_setup(&geometry);
        capture_compound_prefix=1;
        Request driver={0,{f,80,.0003,6,15,2,.5,2.83,.1,8192,1,0}};
        prepare_source(&driver);
        source_phase=0;
        capture_ripole_source=1;
        install(0x401288,round_x87_to_i4);
        if(profile<0 || profile>3) fail(95);
        u16 *profiles[]={dispatch_con,dispatch_exp,dispatch_par,dispatch_cyl};
        dispatch_neck_profile=profiles[profile];
        dispatch_neck_enabled=request.input[8]!=0;
        dispatch_neck_caption=0x457d00;
        *(u32 *)0x11878dc=0x457efc;
        put((Variant *)0x11870c0,request.input[3]);
        put((Variant *)0x1187534,request.input[4]);
        put((Variant *)0x1187acc,volume);
        put((Variant *)0x1187118,area);
        put((Variant *)0x1187564,area ? volume/area : 0);
        put((Variant *)0x118718c,volume/(.001205*34400*34400));
        *(u16 *)0x1187576=request.input[5] ? -1 : 0;
        put((Variant *)0x1187adc,6.2831853071795864769*f);
        put((Variant *)0x11874a8,6.2831853071795864769*f/34400);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)(); ((Fn)0x10d8070)(); fail(99);
'''+anchor)

with TemporaryDirectory(prefix='hornresp-throat-adaptor-') as temp:
    fixture = Path(temp)/'fixture.c'
    fixture.write_text(source)
    builder = (BASE/'build_native.py').read_text()
    builder = replace_once(builder, 'for start, end in [',
                           'for start, end in [(0x10b3460,0x10bffc0),(0x11308b0,0x1134280),')
    builder = replace_once(builder, "out = root / 'analysis/recovery/topologies/native'",
                           f'out = Path({str(HERE/"native")!r})')
    builder = replace_once(builder, "str(root / 'analysis/recovery/topologies/native_oracle.c')",
                           repr(str(fixture)))
    exec(compile(builder, str(BASE/'build_native.py'), 'exec'), {'__file__': str(BASE/'build_native.py')})
