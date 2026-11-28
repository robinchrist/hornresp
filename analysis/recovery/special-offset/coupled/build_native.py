"""Run the original 0x1135b80 coupled-front acoustic and source paths."""

from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
BASE = ROOT / 'analysis/recovery/topologies'
OFFSET = HERE.parent
OUT = HERE / 'native'


def replace_once(source, before, after):
    assert source.count(before) == 1, before
    return source.replace(before, after, 1)


source = (OFFSET / 'native_oracle.c').read_text()
# The separate independent-offset host uses 348 for its record classifier.
# The coupled host reserves that packet for the rear-output selector.
source = replace_once(source, 'if(request.operation==348) {', 'if(request.operation==0x10000) {')
source = replace_once(source, 'static int capture_special_offset;',
                      'static int capture_special_offset;\nstatic int capture_coupled_front;')
source = replace_once(source, '    if(source_phase && out==(Variant *)0x118745c)',
    """    if(capture_coupled_front>=347 && source_phase_stage && out==(Variant *)0x1187740) {
        char *frame=__builtin_frame_address(1);
        u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c,0x11877a4,0x11877b4};
        int offsets[]={0x710,0x1e0,0x460,0x750};
        double *values=(double *)0x30010080;
        for (int i=0; i<6; ++i) values[i]=number((Variant *)globals[i]);
        for (int i=0; i<4; ++i) values[i+6]=number((Variant *)(frame-offsets[i]));
        fail(0);
    }
    if(capture_coupled_front>=343 && capture_coupled_front<=344 && out==(Variant *)0x11877b4) {
        char *frame=__builtin_frame_address(1);
        int offsets[]={0x4f0,0x30,0x710,0x1e0,0x460,0x750,0x3a4,0x6a0};
        int pressure_offsets[]={0x630,0x120,0x374,0x670,0x304,0x610,0x760,0x220};
        int *selected=capture_coupled_front==343?offsets:pressure_offsets;
        double *values=(double *)0x30010080;
        for (int i=0; i<8; ++i) values[i]=number((Variant *)(frame-selected[i]));
        if (capture_coupled_front==343) {
            values[8]=number((Variant *)0x11877a4);
            values[9]=number(out);
        } else {
            values[8]=number((Variant *)0x1188b10);
            values[9]=number((Variant *)0x1188b40);
        }
        fail(0);
    }
    if(source_phase && out==(Variant *)0x118745c)""")
source = replace_once(source, '    if(capture_special_offset && base==10) {',
    """    if(capture_coupled_front==342 && base==10 && exponent==5) {
        char *frame=__builtin_frame_address(1);
        void *pc=__builtin_return_address(0);
        if (pc==(void *)0x1139a44) {
            int offsets[]={0x760,0x220,0x4e0,0x20,0x620,0x110,0x240,0x550,0x560,0xb0};
            for (int i=0; i<10; ++i)
                ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
    }
    if(capture_special_offset && base==10) {""")
source = replace_once(source, '    } else if(request.operation==320',
    """    } else if ((request.operation>=342 && request.operation<=344) ||
                     (request.operation>=347 && request.operation<=350)) {
        /* f, radiation_space, line_profile, front_profile, front_throat, front_mouth,
           front_length, chamber_volume_litres, chamber_depth, flags, side_throat, leakage.
           Flag bits: lumped, end correction, zero-length side port, side profile (2 bits). */
        capture_coupled_front=request.operation;
        capture_special_offset=1;
        capture_compound_prefix=1;
        int line_profile=(int)request.input[2];
        int flags=(int)request.input[9];
        Request geometry={150,{line_profile%3,100,200,400,500,600,30,25,50,40,request.input[0],request.input[1]}};
        dispatch_setup(&geometry);
        if (line_profile==3) {
            for (int i=0; i<3; ++i) dispatch_values[4+4*i]=dispatch_values[5+4*i]=100;
        }
        Request driver={0,{request.input[0],80,.0003,6,15,2,.5,2.83,.1,0,1,0}};
        if (request.operation>=347)
            driver.input[9]=8192 | (request.operation==348 ? 512 : request.operation>=349 ? 16384 : 0);
        prepare_source(&driver);
        if (request.operation==350) put((Variant *)0x118772c,175);
        capture_paraflex_source=1;
        capture_ripole_source=1;
        *(unsigned char*)0x1134990=0x55;
        *(unsigned char*)0x1134991=0x8b;
        *(unsigned char*)0x1134992=0xec;
        *(u16*)0x11871b4=-1;
        *(u16*)0x1188412=-1;
        *(u16*)0x1187576=flags&1?-1:0;
        *(u16*)0x11872ac=flags&2?-1:0;
        dispatch_values[16]=request.input[4];
        dispatch_values[17]=request.input[5];
        dispatch_values[18]=request.input[6];
        put((Variant*)0x1187ab8,1000*request.input[7]);
        put((Variant*)0x1187100,request.input[8]>0?1000*request.input[7]/request.input[8]:0);
        put((Variant*)0x1187554,request.input[8]);
        /* Cac = V/(rho*c^2), native cgs. */
        put((Variant*)0x118717c,1000*request.input[7]/(.001205*34400*34400));
        put((Variant*)0x118785c,request.input[11]);
        put((Variant*)0x11870c0,80);
        put((Variant*)0x1187534,flags&4?0:13);
        put((Variant*)0x1187118,request.input[10]);
        u16 *profiles[]={dispatch_con,dispatch_exp,dispatch_par};
        dispatch_neck_profile=profiles[(flags>>3)&3];
        typedef void(STD *Fn)(void);
        ((Fn)0x1135b80)();
        fail(99);
    } else if(request.operation==320""")
source = replace_once(source, '    *out = self->index == 18 &&',
    """    if (capture_coupled_front && self->index == 18) {
        Request *request=(Request *)0x30010000;
        u16 *profiles[]={dispatch_con,dispatch_exp,dispatch_par};
        *out=profiles[(int)request->input[3]%3];
        return 0;
    }
    *out = self->index == 18 &&""")

OUT.mkdir(exist_ok=True)
builder = (BASE / 'build_native.py').read_text()
builder = replace_once(builder, 'for start, end in [', 'for start, end in [(0x1135b80, 0x1140b20), ')
with TemporaryDirectory(prefix='hornresp-coupled-') as directory:
    work = Path(directory)
    harness = work / 'native_oracle.c'
    harness.write_text(source)
    build_output = work / 'native'
    builder = replace_once(builder, "out = root / 'analysis/recovery/topologies/native'",
                           f'out = Path({str(build_output)!r})')
    builder = replace_once(builder, 'print(out / \'oracle\')', '')
    builder = replace_once(builder, "str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(harness)))
    exec(compile(builder, str(BASE / 'build_native.py'), 'exec'), {'__file__': str(BASE / 'build_native.py')})
    for artifact in ('oracle', 'image.bin', 'helpers.bin'):
        copy2(build_output / artifact, OUT / artifact)
print(OUT / 'oracle')
