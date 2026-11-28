"""Build the private 0x1135b80 source/load and output selector fixture."""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
BASE=ROOT/'analysis/recovery/topologies'
HERE=Path(__file__).resolve().parent
OUT=HERE/'native';OUT.mkdir(exist_ok=True)
s=(BASE/'native_oracle.c').read_text()
classifier=(HERE/'classifier_fixture.inc').read_text()
s=s.replace('void run(void) {',classifier+'\nvoid run(void) {',1)
rounding=(ROOT/'analysis/recovery/tl-design/native_oracle.c').read_text()
rounding=rounding[rounding.index('static Variant *STD design_round'):rounding.index('static u32 form_vtable')]
s=s.replace('static Variant *STD rounded_fixture',rounding+'static Variant *STD rounded_fixture',1)
s=s.replace('double x = number(value);\n    if ((capture_paraflex_source', 'double x = number(value);\n    if(capture_special_offset) return design_round(out,value,digits);\n    if ((capture_paraflex_source',1)
s=s.replace('static int capture_compound_prefix;','static int capture_compound_prefix;\nstatic int capture_special_offset;')
s=s.replace('    if (r == 0) fail(93);', '''    if (r == 0) {
        *(u32 *)0x30010110=(u32)__builtin_return_address(0);
        if (((Request *)0x30010000)->operation==347) {
            double *answer=(double *)0x30010080;
            u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c,0x11877a4,0x11877b4};
            for(int i=0;i<6;i++) answer[i]=number((Variant *)globals[i]);
            answer[6]=(u32)__builtin_return_address(0);
            answer[7]=*(u16 *)0x11871e8!=0;
            fail(0);
        }
        fail(93);
    }''',1)
copy_hook="""    if(capture_special_offset==340) {
        Request *packet=(Request *)0x30010000;
        char *frame=__builtin_frame_address(1);
        if(packet->operation==346 && out==(Variant *)0x1187bd0) {
            /* Replace only inputs of the original selector for exact branch cases. */
            int offsets[]={0x4f0,0x30,0x460,0x750,0x440,0x730};
            for(int i=0;i<6;i++) put((Variant *)(frame-offsets[i]),packet->input[i+2]);
            put((Variant *)0x11877a4,packet->input[8]); put((Variant *)0x11877b4,packet->input[9]);
            put((Variant *)0x11889e0,packet->input[10]);
        }
        int cancelled=*(u16 *)0x11871e8!=0;
        if((source_phase_stage && out==(Variant *)0x1187740) ||
           (cancelled && out==(Variant *)0x11887a0)) {
            double *answer=(double *)0x30010080;
            u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c,0x11877a4,0x11877b4};
            int offsets[]={0x4f0,0x30,0x460,0x750};
            for(int i=0;i<6;i++) answer[i]=number((Variant *)globals[i]);
            for(int i=0;i<4;i++) answer[6+i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
    }
    if(capture_special_offset==324 && out==(Variant *)0x1187cf8) {
        char *frame=__builtin_frame_address(1);
        int offsets[]={0x4f0,0x30,0x460,0x750,0x500,0x6c0};
        for(int i=0;i<6;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
        ((double *)0x30010080)[6]=number((Variant *)0x11877a4);
        ((double *)0x30010080)[7]=number((Variant *)0x11877b4);
        ((double *)0x30010080)[8]=number((Variant *)0x1188b10);
        ((double *)0x30010080)[9]=number((Variant *)0x1188b40);
        fail(0);
    }
"""
s=s.replace('    if(source_phase && out==(Variant *)0x118745c)',copy_hook+'    if(source_phase && out==(Variant *)0x118745c)',1)
needle='static double STD power(double base, double exponent) {'
hook='''
    if(capture_special_offset && base==10) {
        void *pc=__builtin_return_address(0);
        char *frame=__builtin_frame_address(1);
        if(capture_special_offset==320 && exponent==5 && pc==(void *)0x1139ad1) {
            int offsets[]={0x374,0x670,0x4e0,0x20,0x620,0x110,0x240,0x550,0x560,0xb0};
            for(int i=0;i<10;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
        if((capture_special_offset==321 || capture_special_offset==325) && exponent==-7) {
            int offsets[]={0x374,0x670,0x4e0,0x20,0x4f0,0x30,0x460,0x750,0x304,0x610};
            if(capture_special_offset==325) {
                int pressure_offsets[]={0x4f0,0x30,0x6b0,0x180,0x630,0x120,0x1f0,0x4d0,0x130,0x400};
                for(int i=0;i<10;i++) offsets[i]=pressure_offsets[i];
            }
            for(int i=0;i<10;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
        if(exponent==6) return 1e6;
        if(exponent==-7) return 1e-7;
    }
'''
assert needle in s;s=s.replace(needle,needle+hook,1)
addition='''if(request.operation==348) {
        run_offset_classifier(&request);
    } else if(request.operation==320 || request.operation==321 || request.operation==324 ||
       request.operation==325 || (request.operation>=330 && request.operation<=335) ||
       (request.operation>=340 && request.operation<=347)) {
        /* f,terminationMode,driverEntry,lineProfile,portProfile,Vrc,Lrc,Rleak,extra,Ap,Lp,Atc */
        int output_packet=request.operation>=340;
        int selector_packet=request.operation==346;
        int zero_packet=request.operation==347;
        capture_special_offset=output_packet?340:request.operation>=330?324:request.operation;
        int source_packet=request.operation>=330;
        Request driver=request;
        if(source_packet) {
            int code=selector_packet?1:zero_packet?request.input[5]-1:request.operation-(output_packet?340:330);
            double f=selector_packet || zero_packet?100:request.input[0];
            request=(Request){324,{f,1+code%3,1+code/3,0,0,0,0,0,0,80,10,0}};
            if(selector_packet) driver=(Request){0,{f,80,.0003,6,15,2,.5,2.83,.1,0,1,0}};
            if(zero_packet) driver=(Request){0,{f,80,.0003,6,15,2,.5,0,.1,0,1,0}};
            if(output_packet) driver.input[9]=(int)driver.input[9]|8192;
        }
        capture_compound_prefix=1;
        Request geometry={150,{(int)request.input[3]%3,100,200,400,500,600,30,25,50,40,request.input[0],2}};
        dispatch_setup(&geometry);
        if(request.input[3]==3) for(int i=0;i<4;i++) {dispatch_values[4+4*i]=100;dispatch_values[5+4*i]=100;}
        if(!source_packet) driver=(Request){0,{request.input[0],80,.0003,6,15,2,.5,2.83,.1,0,1,0}};
        prepare_source(&driver);capture_paraflex_source=1;capture_ripole_source=1;
        if(output_packet) {
            Request *packet=(Request *)0x30010000;
            double spacing=(int)driver.input[9]&(1<<20)?175:0;
            if(selector_packet) {
                *(int *)0x1187cf4=(int)packet->input[0];
                spacing=packet->input[1];
                put((Variant *)0x118745c,packet->input[11]);
                put((Variant *)0x118744c,.125);
            }
            if(zero_packet) {
                *(int *)0x1187cf4=(int)packet->input[4];
                spacing=packet->input[6];
                u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c};
                for(int i=0;i<4;i++) put((Variant *)globals[i],packet->input[i]);
            }
            put((Variant *)0x118772c,spacing);
        }
        *(unsigned char*)0x1134990=0x55;*(unsigned char*)0x1134991=0x8b;*(unsigned char*)0x1134992=0xec;
        *(int*)0x11876b8=(int)request.input[1];
        *(u16*)((int)request.input[2]%10==1?0x1188418:0x118841a)=-1;
        if(request.input[2]>=10) dispatch_values[18]=0;
        if(request.input[5]>0 && request.input[6]>0) *(u16*)0x11876a6=-1;
        put((Variant*)0x1187100,request.input[6]>0?1000*request.input[5]/request.input[6]:0);
        put((Variant*)0x1187554,request.input[6]);
        put((Variant*)0x118785c,request.input[7]);
        *(u16*)0x11872ac=request.input[8]?-1:0;
        put((Variant*)0x11870c0,request.input[9]);
        put((Variant*)0x1187534,request.input[10]);
        put((Variant*)0x1187118,request.input[11]);
        put((Variant*)0x1188534,request.input[9]);
        put((Variant*)0x1188524,2);put((Variant*)0x1188504,.08);
        put((Variant*)0x11884f4,.0003);put((Variant*)0x11884e4,1);put((Variant*)0x1188514,0);
        dispatch_neck_profile=(int)request.input[4]==1?dispatch_exp:(int)request.input[4]==2?dispatch_par:dispatch_con;
        typedef void(STD *Fn)(void);((Fn)0x1135b80)();fail(99);
    } else '''
needle='if (request.operation == 210 || request.operation == 211) {'
assert needle in s;s=s.replace(needle,addition+needle,1)
(HERE/'native_oracle.c').write_text(s)
b=(BASE/'build_native.py').read_text()
b=b.replace('for start, end in [','for start, end in [(0x1135b80,0x1140b20),',1)
b=b.replace("out = root / 'analysis/recovery/topologies/native'",f'out = Path({str(OUT)!r})')
b=b.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')",f'str(Path({str(HERE/"native_oracle.c")!r}))')
exec(compile(b,str(BASE/'build_native.py'),'exec'),{'__file__':str(BASE/'build_native.py')})
