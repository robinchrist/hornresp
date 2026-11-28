"""Build isolated local-output traces using the supplied Hornresp PE image."""
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'topologies'

source = (BASE/'native_oracle.c').read_text()
source = 'static int output_stations;\n'+source
anchor = '    if(source_phase && out==(Variant *)0x118745c)'
assert source.count(anchor) == 1
source = source.replace("if (base == 10 && exponent == 6 &&", "if (base==10 && exponent==6 && output_stations) return 1e6;\n    if (base == 10 && exponent == 6 &&", 1)
source = source.replace("if (base == 10 && exponent == -7 &&", "if (base==10 && exponent==-7 && output_stations) return 1e-7;\n    if (base == 10 && exponent == -7 &&", 1)
source = source.replace(anchor, '''    if(output_stations==402 && __builtin_return_address(0)==(void *)0x116cb55) {
        double *result=(double *)0x30010080;
        int indices[]={0,2,3,5};
        for(int i=0;i<4;i++) {
            result[i]=number(source_displays[1]+indices[i]);
            result[i+4]=number(source_displays[2]+indices[i]);
        }
        fail(0);
    }
    if((output_stations==401 || output_stations==403) && out==(Variant *)0x1188764) {
        double *result=(double *)0x30010080;
        for(int i=0;i<2;i++) {
            result[i]=number(source_displays[1]+2*i);
            result[i+2]=number(source_displays[2]+2*i);
        }
        for(int i=0;i<3;i++) result[i+4]=number(source_displays[0]+i);
        result[7]=number((Variant *)0x1188790);
        result[8]=number(out);
        fail(0);
    }
    if(output_stations==404 && __builtin_return_address(0)==(void *)0x10e1367) {
        double *result=(double *)0x30010080;
        for(int i=0;i<3;i++) {
            result[i]=number(source_displays[1]+i+3);
            result[i+3]=number(source_displays[2]+i+3);
            result[i+6]=number(source_displays[0]+i);
        }
        fail(0);
    }
    if(output_stations==405 && __builtin_return_address(0)==(void *)0x10e1367) {
        char *frame=__builtin_frame_address(1);
        double *result=(double *)0x30010080;
        for(int i=0;i<2;i++) {
            result[i]=number(source_displays[1]+2*i);
            result[i+2]=number(source_displays[2]+2*i);
        }
        result[4]=number((Variant *)(frame-0x1b0));
        result[5]=number((Variant *)(frame-0x3b0));
        fail(0);
    }
'''+anchor)
source = source.replace('if (capture_tapped_prefix && __builtin_return_address',
                        'if (!output_stations && capture_tapped_prefix && __builtin_return_address')
start = '    } else if (request.operation >= 126 && request.operation <= 128) {'
assert source.count(start) == 1
source = source.replace(start, '    } else if ((request.operation >= 126 && request.operation <= 128) || request.operation==401) {')
start = '        /* Vtc, Atc, duct area, entered duct length, f; fixed Con main geometry. */'
source = source.replace(start, start+'''
        if (request.operation==401) {
            output_stations=401;
            request.operation=126+(int)request.input[5];
        }''')
start = '        geometry.input[count == 4 ? 11 : 9] = request.input[1];'
source = source.replace(start, start+'''
        if (output_stations) geometry.input[0]=request.input[0];''')
start = '        *(u16 *)(request.operation == 128 ? 0x118842a : 0x1188428) = 0xffff;'
assert source.count(start) == 1
source = source.replace(start, start+'''
        if (output_stations) {
            Request driver={0,{request.input[4],80,.0003,6,15,2,.5,2.83,.1,8192,1,0}};
            prepare_source(&driver);
            source_phase=0;
            capture_ripole_source=1;
        }''')
start = '    } else if (request.operation == 210 || request.operation == 211) {'
assert source.count(start) == 1
source = source.replace(start, start.replace('211)', '211 || request.operation == 402)')+
                        '\n        if (request.operation==402) output_stations=402;')
source = source.replace('capture_ripole_late=request.operation==211;',
                        'capture_ripole_late=request.operation==211 || output_stations==402;')
source = source.replace('if(request.operation>=230 && request.operation<=232) {',
                        '''if((request.operation>=230 && request.operation<=232) || request.operation==403) {
        if(request.operation==403) {
            output_stations=403;
            request.operation=230+(int)request.input[9];
        }''')
anchor = '        *(u16 *)(request.operation==232?0x118842a:0x1188428)=-1;'
assert source.count(anchor) == 1
source = source.replace(anchor, anchor+'''
        if (output_stations) {
            Request driver={0,{request.input[6],80,.0003,6,15,2,.5,2.83,.1,8192,1,0}};
            prepare_source(&driver);
            source_phase=0;
            capture_ripole_source=1;
        }''')
source = source.replace('if (capture_compound_prefix && base == 10', 'if (!output_stations && capture_compound_prefix && base == 10')
source = source.replace('if (capture_compound_prefix && __builtin_return_address(0) == (void *)0x10de729)',
                        'if (!output_stations && capture_compound_prefix && __builtin_return_address(0) == (void *)0x10de729)')
anchor = '    } else if (request.operation >= 150 && request.operation <= 153) {'
assert source.count(anchor) == 1
source = source.replace(anchor, '''    } else if ((request.operation >= 150 && request.operation <= 153) || request.operation==404) {
        if(request.operation==404) {
            output_stations=404;
            request.operation=152;
        }''')
anchor = '''        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)();
        ((Fn)0x10d8070)();
        fail(99);'''
assert source.count(anchor) == 1
source = source.replace(anchor, '''
        if (output_stations==404) {
            Request driver={0,{request.input[10],80,.0003,6,15,2,.5,2.83,.1,8704,1,0}};
            prepare_source(&driver);
            source_phase=0;
            capture_ripole_source=1;
            *(u32 *)0x11878dc=0x45cb9c;
            put((Variant *)0x1187ab8,8000);
            put((Variant *)0x1187100,8000./17);
            put((Variant *)0x1187554,17);
        }
'''+anchor)
anchor = '    } else if ((request.operation >= 150 && request.operation <= 153) || request.operation==404) {'
assert source.count(anchor) == 1
source = source.replace(anchor, '''    } else if (request.operation==405) {
        output_stations=405;
        Request geometry={111,{request.input[3],100,200,400,500,600,30,25,50,40,request.input[0],2}};
        Request driver={0,{request.input[0],80,.0003,6,15,2,.5,2.83,.1,8192,1,0}};
        dispatch_setup(&geometry);
        capture_compound_prefix=1;
        prepare_source(&driver);
        source_phase=0;
        capture_ripole_source=1;
        *(u32 *)0x11878dc=0x457efc;
        put((Variant *)0x1187acc,request.input[1]);
        put((Variant *)0x1187118,request.input[2]);
        put((Variant *)0x1187564,request.input[2] ? request.input[1]/request.input[2] : 0);
        put((Variant *)0x118718c,request.input[1]/(.001205*34400*34400));
        *(u16 *)0x1187576=request.input[4] ? -1:0;
        put((Variant *)0x1187adc,6.2831853071795864769*request.input[0]);
        put((Variant *)0x11874a8,6.2831853071795864769*request.input[0]/34400);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)(); ((Fn)0x10d8070)(); fail(99);
'''+anchor)

with TemporaryDirectory(prefix='hornresp-output-stations-') as temp:
    work = Path(temp)
    native = work/'native'
    (work/'fixture.c').write_text(source)
    builder = (BASE/'build_native.py').read_text()
    builder = builder.replace('for start, end in [', 'for start, end in [(0x10b3460,0x10bffc0),',1)
    builder = builder.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(native)!r})')
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(work/'fixture.c')))
    builder = builder.replace("print(out / 'oracle')", "")
    exec(compile(builder, str(BASE/'build_native.py'), 'exec'), {'__file__': str(BASE/'build_native.py')})
    (HERE/'native').mkdir(exist_ok=True)
    for name in ('oracle','image.bin','helpers.bin'):
        copy2(native/name,HERE/'native'/name)

# Reuse the qualified coupled-CH1 and OD source preparation, then stop on the
# original numeric station writes before the radiation renderer.
coupled_builder = HERE.parent/'special-offset/coupled/build_native.py'
station_hook = """
    if(capture_coupled_front>=347 && __builtin_return_address(0)==(void *)0x113ea07) {
        double *result=(double *)0x30010080;
        result[0]=number(source_displays[1]+3);
        result[1]=number(source_displays[1]+5);
        result[2]=number(source_displays[2]+3);
        result[3]=number(source_displays[2]+5);
        for(int i=0;i<3;i++) result[i+4]=number(source_displays[0]+i);
        result[7]=number((Variant *)0x1188790);
        result[8]=number((Variant *)0x1188764);
        fail(0);
    }
    if(capture_special_offset==340 && __builtin_return_address(0)==(void *)0x113e6a4) {
        double *result=(double *)0x30010080;
        result[0]=number(out);
        result[1]=number(source_displays[1]+3);
        for(int i=0;i<3;i++) result[i+2]=number(source_displays[0]+i);
        fail(0);
    }
"""
script = coupled_builder.read_text().replace(
    'OUT = HERE / \'native\'', f'OUT = Path({str(HERE / "native/special")!r})')
script = script.replace(
    'OUT.mkdir(exist_ok=True)',
    'source = source.replace("if(request.operation==348) {", "if(request.operation==450) {", 1)\n'
    'source = replace_once(source, "    if(capture_coupled_front>=347 && source_phase_stage", '
    + repr(station_hook)+' + "    if(capture_coupled_front>=347 && source_phase_stage")\n'
    'OUT.mkdir(exist_ok=True)')
exec(compile(script, str(coupled_builder), 'exec'), {'__file__': str(coupled_builder)})
