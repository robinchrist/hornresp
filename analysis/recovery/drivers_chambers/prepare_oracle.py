"""Build a private copy of the established numeric VB6 oracle, adding driver calls."""
from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
base=(ROOT/'tools/native_oracle.c').read_text()
base=base.replace('static Variant *FAST copy(Variant *out, Variant *v) { return put(out, number(v)); }', '''static int thermal_fixture, thermal_enabled, thermal_advanced;
static double thermal_re, thermal_r0;
static __attribute__((noreturn)) void thermal_driver_continue(void);
static int rear_output_fixture;
static int vented_output_fixture, rear_cylinder_calls, rear_cylinders_expected;
static Variant rear_speed_display[6], rear_pressure_display[6];
static Variant rear_output_values[4];
static int main_driver_fixture;
static int main_driver_output;
static int main_driver_limited;
static int main_driver_passive;
static Variant limit_currents[6];
static int limit_enabled[6];
static int unlined_fixture;
static int lining_setup_fixture;
static int radiation_fixture;
static int front_fixture;
static int lined_fixture;
static int factor_fixture;
static double factor_output;
static int coupling_fixture;
static int passive_fixture;
static int scaling_fixture;
static int correction_fixture;
static u32 driver_frame;
static int injected_driver_load;
static double driver_loads[4];
static double driver_values[7];
static Variant driver_select[2];
static Variant *FAST copy(Variant *out, Variant *v) {
    u32 pc=(u32)__builtin_return_address(0);
    if(pc==0xa20060) driver_frame=(u32)out+0x160;
    if(pc==0xa200e9 && injected_driver_load) {
        put((Variant*)(driver_frame-0x80),driver_loads[0]);
        put((Variant*)(driver_frame-0x170),driver_loads[1]);
        put((Variant*)(driver_frame-0x290),driver_loads[2]);
        put((Variant*)(driver_frame-0x100),driver_loads[3]);
    }
    if(pc>=0xa1feb0 && pc<0xa21b60 && driver_frame) {
        u32 offset=driver_frame-(u32)out;
        if(offset==0x250) driver_values[0]=number(v);
        if(offset==0x1f0) driver_values[1]=number(v);
        if(offset==0x130) driver_values[2]=number(v);
        if(offset==0x220) driver_values[3]=number(v);
        if(offset==0xf0) driver_values[4]=number(v);
        if(offset==0x1e0) driver_values[5]=number(v);
        if(offset==0x230) driver_values[6]=number(v);
    }
    put(out, number(v));
    if(thermal_fixture && (pc==0x83c57b || pc==0x83c656)) thermal_driver_continue();
    if(rear_output_fixture && pc==0x10fcc61) ++rear_cylinder_calls;
    if(rear_output_fixture && ((!vented_output_fixture && (pc==0x10b64d2 || pc==0x10fcc61)) ||
       (vented_output_fixture && pc==0x10fcc61 && rear_cylinder_calls==rear_cylinders_expected))) {
        for(int i=0;i<4;i++) ((double*)0x30010080)[i]=number(&rear_output_values[i]);
        fail(0);
    }
    if(main_driver_fixture && pc==0x10e122d) {
        u32 frame=(u32)out+0x3b0;
        int offsets[]={0x4a0,0x3c0,0x450,0x4c0,0x2f0,0x264,0x1b0,0x3b0};
        for(int i=0;i<8;i++) ((double*)0x30010080)[i]=number((Variant*)(frame-offsets[i]));
        ((double*)0x30010080)[8]=number((Variant*)0x1187d18);
        ((double*)0x30010080)[9]=number((Variant*)0x1187cf8);
        if(main_driver_output) {
            u32 addresses[]={0x11877a4,0x11877b4,0x1187aa8,0x1187274,0x1187d08,0x1187cf8,0x1187d18};
            for(int i=0;i<7;i++) ((double*)0x30010080)[i]=number((Variant*)addresses[i]);
            ((double*)0x30010080)[7]=number((Variant*)(frame-0x1b0));
            ((double*)0x30010080)[8]=number((Variant*)(frame-0x3b0));
            ((double*)0x30010080)[9]=number((Variant*)0x118785c);
        }
        if(main_driver_passive) {
            int offsets[]={0x140,0x360};
            for(int i=0;i<2;i++) ((double*)0x30010080)[i]=number((Variant*)(frame-offsets[i]));
            ((double*)0x30010080)[2]=number((Variant*)0x11889a8);
            ((double*)0x30010080)[3]=number((Variant*)0x11889e0);
            int currents[]={0x2f0,0x264,0x1b0,0x3b0};
            for(int i=0;i<4;i++) ((double*)0x30010080)[4+i]=number((Variant*)(frame-currents[i]));
            ((double*)0x30010080)[8]=number((Variant*)0x1187d18);
            ((double*)0x30010080)[9]=number((Variant*)0x1187cf8);
        }
        if(main_driver_limited) {
            for(int i=0;i<5;i++) ((double*)0x30010080)[i]=number(&limit_currents[i+1]);
            ((double*)0x30010080)[5]=*(int*)0x118844c;
            u32 addresses[]={0x1187d08,0x1187d18,0x1187cf8,0x1187274};
            for(int i=0;i<4;i++) ((double*)0x30010080)[6+i]=number((Variant*)addresses[i]);
        }
        fail(0);
    }
    if(unlined_fixture && (pc==0x10db3dc || pc==0x10db4df)) {
        ((double*)0x30010080)[0]=0;
        ((double*)0x30010080)[1]=number(out);
        fail(0);
    }
    if(lining_setup_fixture && pc==0x7ad96d) {
        ((double*)0x30010080)[0]=number((Variant*)0x118786c);
        ((double*)0x30010080)[1]=number((Variant*)0x1187128);
        ((double*)0x30010080)[2]=number((Variant*)0x1187138);
        fail(0);
    }
    if(radiation_fixture && (pc==0x10e1845 || pc==0x10e1990 || pc==0x10e14ac)) {
        ((double*)0x30010080)[0]=pc==0x10e14ac?0:number(out);
        fail(0);
    }
    if(front_fixture && (pc==0x10d9090 || pc==0x10d90e3)) {
        u32 frame=(u32)out+0x294;
        ((double*)0x30010080)[0]=number((Variant*)(frame-0xb0));
        ((double*)0x30010080)[1]=number(out);
        fail(0);
    }
    if(lined_fixture && pc==0x10db967) {
        u32 frame=(u32)out+0x1f0;
        ((double*)0x30010080)[0]=number((Variant*)(frame-0x590));
        ((double*)0x30010080)[1]=number(out);
        ((double*)0x30010080)[2]=number((Variant*)(frame-0x1c0));
        fail(0);
    }
    if(factor_fixture && pc>=0xa1e9f9 && pc<=0xa1ebb3) factor_output=number(out);
    if(coupling_fixture && pc==0x10e8f76) {
        u32 frame=(u32)out+0x2d0;
        int offsets[]={0xe0,0x3f4,0x860,0x2d0,0xa0,0x810,0x130,0x890};
        for(int i=0;i<8;i++) ((double*)0x30010080)[i]=number((Variant*)(frame-offsets[i]));
        fail(0);
    }
    if(scaling_fixture && pc==0xa1e9f9) {
        u32 addresses[]={0x1187950,0x1187650,0x11871d0,0x11878cc,0x1187158,0x11878fc,0x1187504};
        for(int i=0;i<7;i++) ((double*)0x30010080)[i]=number((Variant*)addresses[i]);
        fail(0);
    }
    if(correction_fixture && pc==0xa1f1a8) {
        ((double*)0x30010080)[0]=number((Variant*)((char*)out+0x10));
        ((double*)0x30010080)[1]=number(out);
        fail(0);
    }
    if(passive_fixture && pc==0x10dbbeb) {
        ((double*)0x30010080)[0]=number((Variant*)0x118783c);
        ((double*)0x30010080)[1]=number((Variant*)0x1187bc0);
        fail(0);
    }
    return out;
}''')
base=base.replace('fail(94);\n}', 'if(base==10 && exponent==-4) return 1e-4;\n    if(base==10 && exponent==5) return 1e5;\n    if(base==10 && exponent==-3) return 1e-3;\n    fail(94);\n}',1)
base=base.replace('static short STD equal(Variant *right, Variant *left) {', 'static short STD equal(Variant *right, Variant *left) {\n    if(thermal_fixture && (u32)__builtin_return_address(0)==0x83c54c) return thermal_enabled?0:-1;',1)
base=base.replace('static void setup(void) {', r"""static unsigned char component_frame[0x2100] __attribute__((used));
static __attribute__((naked,noreturn)) void rear_output_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; xor %eax,%eax; mov $2,%edi; mov 0x4010d0,%ebx; mov 0x401020,%esi; jmp 0x10b6367");
}
static __attribute__((naked,noreturn)) void thermal_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%ebx; jmp 0x83c4cc");
}
static __attribute__((naked,noreturn)) void main_driver_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10de729");
}
static Variant *STD thermal_round_capture(Variant *out, Variant *value, int digits) {
    (void)out;
    if(digits!=2) fail(92);
    ((double*)0x30010080)[0]=number((Variant*)0x1187a34);
    ((double*)0x30010080)[1]=number(value);
    ((double*)0x30010080)[2]=*(short*)0x1187a6c;
    ((double*)0x30010080)[3]=*(short*)0x1188450;
    fail(0);
}
static __attribute__((noreturn)) void thermal_driver_continue(void) {
    put((Variant*)0x1187adc,100*6.283185307179586);
    put((Variant*)0x11878cc,thermal_re); put((Variant*)0x118855c,thermal_r0);
    put((Variant*)0x1187650,.08); put((Variant*)0x11871d0,.0003);
    put((Variant*)0x1187158,15); put((Variant*)0x11878fc,2); put((Variant*)0x1187504,.0005);
    put((Variant*)0x1187970,1); put((Variant*)0x1187714,1);
    *(u16*)0x118862e=0; *(u16*)0x118862c=thermal_advanced?-1:0;
    put((Variant*)0x118857c,.0003); put((Variant*)0x118859c,.001);
    put((Variant*)0x11885bc,.03); put((Variant*)0x11885dc,20);
    put((Variant*)0x118785c,0);
    int offsets[]={0xb0,0x294,0x590,0x1f0};
    double loads[]={.01,.02,.004,-.01};
    for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-offsets[i]),loads[i]);
    put((Variant*)(component_frame+0x2000-0x274),.05);
    put((Variant*)(component_frame+0x2000-0x4b0),1);
    put((Variant*)(component_frame+0x2000-0x3a0),1);
    main_driver_entry();
}
static Variant *STD prepared_round(Variant *out, Variant *value, int digits) {
    double x=number(value);
    if(digits!=2 || x!=x || x<0 || x>1000) fail(92);
    volatile double prepared=(double)(int)(x*100+.5)/100;
    if(x!=prepared) fail(92);
    return copy(out,value);
}
static __attribute__((naked,noreturn)) void unlined_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; xor %eax,%eax; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10db376");
}
static __attribute__((naked)) void adjusted_sqrt(void) { __asm__ volatile("fsqrt; ret"); }
static __attribute__((naked,noreturn)) void lining_setup_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; jmp 0x7acd72");
}
static __attribute__((naked,noreturn)) void radiation_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10e13e1");
}
static __attribute__((naked,noreturn)) void front_lumped_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10d8e06");
}
static __attribute__((naked,noreturn)) void front_distributed_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10d90b2");
}
static __attribute__((naked,noreturn)) void lined_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10db568");
}
static __attribute__((naked,noreturn)) void passive_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; xor %eax,%eax; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10db9c7");
}
static __attribute__((naked,noreturn)) void scaling_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x4011c0,%ebx; jmp 0xa1e61a");
}
static __attribute__((naked,noreturn)) void correction_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x4011c0,%ebx; jmp 0xa1f022");
}
static __attribute__((naked,noreturn)) void coupling_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%edi; mov 0x4011a0,%esi; mov 0x401270,%ebx; jmp 0x10e8404");
}
static __attribute__((naked,noreturn)) void factor_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x4011c0,%ebx; jmp 0xa1e9f9");
}
static void setup(void) {""")
base=base.replace('static double STD power(double base, double exponent) {', '''static double STD power(double base, double exponent) {
    if(factor_fixture && (u32)__builtin_return_address(0)==0xa1ebc7) {
        ((double*)0x30010080)[0]=factor_output; fail(0);
    }''')
base=base.replace('if(base==10 && exponent==-3) return 1e-3;', 'if(base==10 && exponent==-3) return 1e-3; if(base==10 && exponent==-5) return 1e-5; if(base==10 && exponent==3) return 1e3; if(base==10 && exponent==6) return 1e6; if(base==10 && exponent==99) return 1e99;')
marker='    if (request.operation <= 1) {' 
addition='''    if(request.operation==570 || request.operation==571) {
        thermal_fixture=1; thermal_enabled=request.input[1]!=0;
        thermal_advanced=request.operation==571;
        thermal_re=request.input[2]; thermal_r0=request.input[3];
        put((Variant*)0x1187a5c,request.input[0]);
        *(u16*)0x1188450=-1; *(u16*)0x1187a6c=thermal_enabled?0:-1;
        install(0x4011c8,thermal_round_capture);
        thermal_entry();
    } else if(request.operation==240 || request.operation==241 || request.operation==580 || request.operation==581) {
        rear_output_fixture=1;
        vented_output_fixture=request.operation>=580;
        rear_cylinders_expected=request.operation==580?1:2;
        if(vented_output_fixture) {
            put((Variant*)0x11870c0,request.input[9]);
            put((Variant*)0x1187534,request.input[10]);
            put((Variant*)0x11872dc,request.input[11]);
            *(Variant**)0x118873c=rear_speed_display;
            *(Variant**)0x1188720=rear_pressure_display;
            *(u16*)0x1188410=0; *(u16*)0x1188412=0;
            *(u16*)0x1188414=0; *(u16*)0x1188416=0; *(u16*)0x1187728=0;
        }
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x118717c,request.input[1]);
        put((Variant*)0x1187100,request.input[2]); put((Variant*)0x1187554,request.input[3]);
        put((Variant*)0x118785c,request.input[4]);
        *(u16*)0x1187576=request.operation==240 || request.operation==580?-1:0;
        for(int i=0;i<4;i++) {
            put(&rear_output_values[i],request.input[5+i]);
            *(Variant**)(component_frame+0x2000+0x30+4*i)=&rear_output_values[i];
        }
        rear_output_entry();
    } else if((request.operation>=140 && request.operation<=235) || (request.operation>=250 && request.operation<=457) || (request.operation>=470 && request.operation<=565)) {
        main_driver_fixture=1;
        int mode=request.operation>=470?(request.operation-470)%16:request.operation>=250?(request.operation-250)%16:(request.operation-140)%16;
        main_driver_output=request.operation>=156;
        install(0x4011c8,prepared_round);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11878cc,request.input[4]); put((Variant*)0x1187650,request.input[2]/1000);
        put((Variant*)0x11871d0,request.input[3]); put((Variant*)0x1187158,request.input[5]);
        put((Variant*)0x11878fc,request.input[6]); put((Variant*)0x1187504,request.input[7]/1000);
        put((Variant*)0x1187a34,1); put((Variant*)0x11872b0,2.83); put((Variant*)0x11878e8,.1);
        put((Variant*)0x1187970,(mode&4)?2:1); put((Variant*)0x1187714,(mode&4)?3:1);
        put((Variant*)0x11889a8,(mode&8)?.6:1); put((Variant*)0x11889e0,(mode&8)?.4:0);
        put((Variant*)0x118785c,((request.operation>=172 && request.operation<=187) || (request.operation>=220 && request.operation<=235))?.05:0);
        *(int*)0x11872a8=request.operation>=188 && request.operation<=203?2:request.operation>=204 && request.operation<=219?3:1;
        *(u16*)0x1187728=request.operation>=220 && request.operation<=235?-1:0;
        put((Variant*)(component_frame+0x2000-0x160),.2);
        put((Variant*)(component_frame+0x2000-0x1d0),.5);
        *(u16*)0x118862e=(mode&1)?-1:0; *(u16*)0x118862c=(mode&2)?-1:0;
        put((Variant*)0x11885fc,request.input[6]); put((Variant*)0x118861c,.0002);
        put((Variant*)0x118855c,request.input[4]); put((Variant*)0x118857c,.0003);
        put((Variant*)0x118859c,.001); put((Variant*)0x11885bc,.03); put((Variant*)0x11885dc,20);
        int offsets[]={0xb0,0x294,0x590,0x1f0};
        for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-offsets[i]),request.input[8+i]);
        put((Variant*)(component_frame+0x2000-0x274),request.input[1]*1e-4);
        put((Variant*)(component_frame+0x2000-0x4b0),(mode&8)?.73:1);
        put((Variant*)(component_frame+0x2000-0x3a0),1);
        if(request.operation>=250 && request.operation<=457) {
            main_driver_limited=1;
            int group=(request.operation-250)/16;
            double thresholds[]={100,50,10,80,5};
            if(group>=1 && group<=5) thresholds[group-1]=.001;
            if(group==12) for(int i=0;i<5;i++) thresholds[i]=0;
            u32 addresses[]={0x1188468,0x11884b4,0x118842c,0x1187794,0x1187be0};
            for(int i=0;i<5;i++) {
                put((Variant*)addresses[i],thresholds[i]);
                limit_enabled[i+1]=group==6?0:group>=7 && group<=11?group==i+7:1;
            }
            *(int**)0x11884a8=limit_enabled;
            *(Variant**)(component_frame+0x2000-0x2d0)=limit_currents;
            *(u16*)0x1188450=-1;
            *(int*)0x11874a4=(mode&4)?2:1; *(int*)0x118749c=(mode&4)?3:1;
            put((Variant*)0x1187960,(mode&4)?3:1); put((Variant*)0x1187704,(mode&4)?2:1);
        }
        if(request.operation>=470) {
            main_driver_passive=1; passive_fixture=1;
            int group=(request.operation-470)/16;
            *(u16*)0x11889a6=-1; *(int*)0x11889f0=group%2?4:3;
            put((Variant*)0x1187320,request.input[0]);
            static Variant components[25], connections[5];
            static u16 series[]={'S',0}, parallel[]={'P',0};
            const double base[]={2,47,1.5,8,100,.8,1,22,2.2,12,68,.3};
            const double cleach[]={2,47,22,1.5,8,100,1,22,2.2,12,68,.3};
            if(group%2==0) {
                for(int n=0;n<4;n++) {
                    connections[n+1].type=8;
                    connections[n+1].value.p=group==4 && n%2==0?parallel:series;
                    for(int c=0;c<3;c++) put(&components[3*n+c+1],group==2 || (group==4 && c==n%3)?0:base[3*n+c]);
                }
                *(Variant**)0x1188998=connections;
            } else {
                for(int n=0;n<12;n++) put(&components[n+13],group==3 || (group==5 && n%3==1)?0:cleach[n]);
            }
            *(Variant**)0x1188a08=components;
        }
        main_driver_entry();
    } else if(request.operation==133 || request.operation==134) {
        unlined_fixture=1;
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x1187554,request.input[2]);
        put((Variant*)0x1187100,request.input[1]*1000/request.input[2]);
        put((Variant*)0x118717c,request.input[1]*1000/(.001205*34400*34400));
        *(u16*)0x1187576=request.operation==134?-1:0;
        unlined_entry();
    } else if(request.operation==132) {
        lining_setup_fixture=1;
        install(0x401190,adjusted_sqrt); install(0x4011c4,to_double);
        put((Variant*)0x1187ab8,request.input[0]*1000);
        put((Variant*)0x1187100,request.input[0]*1000/request.input[1]);
        put((Variant*)0x1187554,request.input[1]); put((Variant*)0x1187a08,request.input[2]);
        put((Variant*)0x1187950,request.input[3]); put((Variant*)0x1187360,request.input[4]);
        *(u16*)0x1187576=0;
        lining_setup_entry();
    } else if(request.operation==131) {
        radiation_fixture=1;
        put((Variant*)0x1187034,344); put((Variant*)0x1187054,1.205);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x11877a4,request.input[1]); put((Variant*)0x11877b4,request.input[2]);
        int offsets[]={0x220,0x420,0x130,0x350};
        for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-offsets[i]),request.input[3+i]);
        put((Variant*)(component_frame+0x2000-0x480),request.input[7]*3.141592653589793);
        put((Variant*)0x118772c,request.input[8]);
        radiation_entry();
    } else if(request.operation==129 || request.operation==130) {
        front_fixture=1; install(0x4011c4,to_double);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x118783c,request.input[1]); put((Variant*)0x1187bc0,request.input[2]);
        put((Variant*)0x1187118,request.input[4]);
        put((Variant*)0x1187564,request.input[3]/request.input[4]);
        put((Variant*)0x118718c,request.input[3]/(.001205*34400*34400));
        if(request.operation==129) front_distributed_entry(); else front_lumped_entry();
    } else if(request.operation==128) {
        lined_fixture=1; struve_fixture=1;
        u32 addresses[]={0x1187320,0x118717c,0x118786c,0x1187128,0x1187a08,0x1187100,0x1187554,0x1187950};
        for(int i=0;i<8;i++) put((Variant*)addresses[i],request.input[i]);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        *(u16*)0x118728a=request.input[8]?-1:0;
        lined_entry();
    } else if(request.operation==127) {
        factor_fixture=1;
        put((Variant*)0x11878cc,request.input[0]); put((Variant*)0x1187504,request.input[1]/1000);
        *(u16*)0x1187532=request.input[2]?-1:0;
        factor_entry();
    } else if(request.operation>=123 && request.operation<=126) {
        coupling_fixture=1;
        int offsets[]={0x330,0x700,0x110,0x6f0, 0x2b0,0x690,0x80,0x680, 0x3c4,0x790,0x1a0,0x780};
        for(int i=0;i<12;i++) put((Variant*)(component_frame+0x2000-offsets[i]),request.input[i]);
        double loads[4][4]={{.03,.02,.04,-.03},{1e99,1e99,.001,.02},{.1,-.2,.01,.03},{.002,.3,.02,0}};
        int load_offsets[]={0x210,0xc0,0x6e0,0x590};
        for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-load_offsets[i]),loads[request.operation-123][i]);
        coupling_entry();
    } else if(request.operation==121) {
        scaling_fixture=1;
        u32 addresses[]={0x1187950,0x1187650,0x11871d0,0x11878cc,0x1187158,0x11878fc,0x1187504};
        for(int i=0;i<7;i++) put((Variant*)addresses[i],request.input[i]);
        *(int*)0x11874a4=(int)request.input[7]; *(int*)0x118749c=(int)request.input[8];
        put((Variant*)0x1187960,request.input[9]); put((Variant*)0x1187704,request.input[10]);
        *(int*)0x11871e0=(int)request.input[11];
        scaling_entry();
    } else if(request.operation==122) {
        correction_fixture=1;
        put((Variant*)0x1187094,request.input[1]); *(u16*)0x11872ac=request.input[2]?-1:0;
        put((Variant*)(component_frame+0x2000-0x104),request.input[0]);
        correction_entry();
    } else if(request.operation==120) {
        passive_fixture=1; struve_fixture=1;
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187094,request.input[7]);
        double count=request.input[6];
        put((Variant*)0x1188534,request.input[1]*count);
        put((Variant*)0x1188504,request.input[2]*.001*count);
        put((Variant*)0x11884f4,request.input[3]/count);
        put((Variant*)0x1188524,request.input[4]*count);
        put((Variant*)0x11884e4,request.input[5]); put((Variant*)0x1188514,count);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        passive_entry();
    } else if (request.operation >= 100 && request.operation <= 115) {
        struve_fixture=1;
        if(request.operation>=104) {
            injected_driver_load=1;
            for(int i=0;i<4;i++) driver_loads[i]=request.input[8+i];
            *(unsigned char*)0xa200e9=0xe9;
            *(int*)0xa200ea=0xa20868-0xa200ee;
        }
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,0.001205);
        put((Variant*)0x1187034,344); put((Variant*)0x1187054,1.205);
        put((Variant*)0x1187094,2); put((Variant*)0x1187950,request.input[1]);
        put((Variant*)0x1187650,request.input[2]/1000); put((Variant*)0x11871d0,request.input[3]);
        put((Variant*)0x11878cc,request.input[4]); put((Variant*)0x1187158,request.input[5]);
        put((Variant*)0x11878fc,request.input[6]); put((Variant*)0x1187504,request.input[7]/1000);
        put((Variant*)0x118717c,request.input[8]*1000/(0.001205*34400*34400));
        put((Variant*)0x11870c0,request.input[9]); put((Variant*)0x1187534,request.input[10]);
        put((Variant*)0x118785c,request.input[11]); put((Variant*)0x11878e8,0.1);
        put((Variant*)0x11872b0,2.83); *(int*)0x11872a8=request.operation>=112?3:request.operation>=108?2:1;
        put(&driver_select[0],0); put(&driver_select[1],0); *(Variant**)0x1187990=driver_select;
        *(u16*)0x1187576=0; *(u16*)0x11872ac=0; *(u16*)0x1188450=0;
        *(u16*)0x118862e=(request.operation&1)?-1:0;
        *(u16*)0x118862c=(request.operation&2)?-1:0;
        put((Variant*)0x11885fc,request.input[6]); put((Variant*)0x118861c,0.0002);
        put((Variant*)0x118855c,request.input[4]); put((Variant*)0x118857c,0.0003);
        put((Variant*)0x118859c,0.001); put((Variant*)0x11885bc,0.03); put((Variant*)0x11885dc,20);
        put(&inputs[1],0); put(&inputs[2],1);
        install(0x4011c4,to_double);
        typedef void(STD *Fn)(void*,Variant*,Variant*,Variant*,Variant*);
        ((Fn)0xa1feb0)(0,&inputs[1],&inputs[2],&inputs[0],&outputs[0]);
        copy(&outputs[1],(Variant*)0x1187aa8); copy(&outputs[2],(Variant*)0x11877a4);
        for(int i=0;i<4;i++) put(&outputs[3+i],driver_values[i]);
        put(&outputs[7],driver_values[6]);
        put(&inputs[2],driver_values[4]); put(&inputs[3],driver_values[5]);
    } else if (request.operation <= 1) {'''
assert marker in base
base=base.replace(marker,addition,1)
(OUT/'native_oracle.c').write_text(base)
build=(ROOT/'tools/build_native_oracle.py').read_text()
build=build.replace("root = Path(__file__).resolve().parents[1]",f"root = Path({str(ROOT)!r})")
build=build.replace("out = root / 'analysis/native-oracle'",f"out = Path({str(OUT/'native')!r})")
build=build.replace('for start, end in [','for start, end in [(0xa1feb0,0xa21b60),(0x10c01f0,0x10c0550),(0x10fca10,0x10fccf0),',1)
build=re.sub(r'assert len\(patches\) == [0-9]+, patches', 'assert len(patches) >= 179, patches',build)
build=build.replace("str(root / 'tools/native_oracle.c')",f"str(Path({str(OUT/'native_oracle.c')!r}))")
(OUT/'build_native_oracle.py').write_text(build)
