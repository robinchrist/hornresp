/* Original form methods with bounded COM display controls and VB/OLE formatting. */
#include "format_support.inc"

static unsigned char editor[352];
static u32 editor_methods[519], main_methods[611], collection_methods[17], control_methods[156];
static u32 *main_object=main_methods, *collection=collection_methods, *control=control_methods;
static const int length_offsets[]={304,320,328,336};
static const int saved_fields[]={4,5,6,9,10,13,14,17,18};
static const u16 labels[3][4]={{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
static unsigned count_choice;
static int slider_positions[8];
static const u32 length_enter[]={0x716c20,0x7172a0,0x717920,0x717fa0};
static const u32 length_change[]={0x7203a0,0x71b560,0x71ca10,0x71dda0};
static const u32 length_scroll[]={0x721090,0x71c850,0x71dbe0,0x71ea00};
static const u32 area_enter[]={0x718da0,0x71a580,0x71f3c0};
static const u32 area_change[]={0x7185a0,0x719d80,0x71ebc0};
static const u32 area_scroll[]={0x719710,0x71aef0,0x71fd30};
static const u32 area_toggle[]={0x727320,0x7278d0,0x727e90};
static const u32 flare_cycle[]={0x7264a0,0x7267f0,0x726b40,0x726e90};
static u32 length_slider_methods[48], area_slider_methods[48], label_methods[23];
static struct {u32 *methods; unsigned index; short value, maximum;} area_sliders[3];
static struct {u32 *methods; unsigned index;} editor_labels[7];
static u32 editor_label_writes;
static struct {u32 *methods; unsigned index; short value;} length_sliders[4];
static unsigned length_notifications, length_redraws;
static const u16 manual[]={'M','a','n','u','a','l',0}, empty[]={0};
static double field_values[19];
static u32 text_writes, caption_writes, captions, selected, option_clears, closed;
static Variant volumes[5];
static const u16 *schematic_caption;

static double STD parse_string(u16 *text) {
    Variant v={.type=8,.value.p=text};
    return full_number(&v);
}
static Variant *FAST write_variant(Variant *out,Variant *source) {
    if(out->type==0x4005) *(double *)out->value.p=number(source);
    else *out=*source;
    return out;
}
static float STD as_float(Variant *value) {return number(value);}
static int STD as_integer(Variant *value) {return (int)number(value);}
static int STD short_r8(double value) {
    double result;
    __asm__ volatile("frndint; fstpl %0" : "=m"(result) : "t"(value) : "st");
    if(result < -32768 || result > 32767) finish(97);
    return (short)result;
}
static int STD as_short(Variant *value) {return short_r8(number(value));}
static __attribute__((naked)) void fp_integer(void) {
    __asm__ volatile("pushl $0; fistpl (%esp); popl %eax; ret");
}
static void *FAST move_string(void **out,void *source) {*out=source;return source;}
static void *STD string_variant(Variant *value) {return value->value.p;}
static void *STD concatenate(const u16 *right,const u16 *left) {
    static u16 result[128];
    unsigned n=0;
    /* Both original display expressions fit in one small scratch buffer. */
    while(*left && n<127) result[n++]=*left++;
    while(*right && n<127) result[n++]=*right++;
    result[n]=0;
    return result;
}
static Variant *STD concatenate_variant(Variant *out,Variant *right,Variant *left) {
    if(right->type!=8 || left->type!=8) finish(97);
    out->type=8; out->value.p=concatenate(right->value.p,left->value.p);
    return out;
}
static double form_number(Variant *value) {
    return (value->type&0xfff)==8?parse_string(value->value.p):number(value);
}
static Variant *STD form_absolute(Variant *out,Variant *value) {
    double v=form_number(value);
    return put(out,v<0?-v:v);
}
static int STD compare_string(u16 *a,u16 *b) {
    return profile_string_compare(a?a:(u16 *)empty,b?b:(u16 *)empty);
}
static short STD variant_equal(Variant *right,Variant *left) {
    if ((right->type&0xfff)==8 && (left->type&0xfff)==8)
        return profile_string_compare(right->value.p,left->value.p)==0?-1:0;
    return form_number(right)==form_number(left)?-1:0;
}
static u32 STD no_arguments(void *self) {return 0;}
static u32 STD one_argument(void *self,u32 ignored) {return 0;}
static u32 STD count_option(void *self,short *out) {*out=count_choice-1;return 0;}
static u32 STD label_color(void *self,u32 *out) {*out=0;return 0;}
static u32 STD display_property(void *self,float *out) {*out=10;return 0;}
static u32 STD size_text(void *self,void *text,double *out) {*out=10;return 0;}
static void *STD get_collection(void *self) {return &collection;}
static void *STD get_control(void *self) {return &control;}
static u32 STD get_item(void *self,u32 index,void **out) {
    if(index>=19) finish(97);
    selected=index; *out=&control; return 0;
}
static u32 STD write_text(void *self,u16 *value) {
    if(text_writes&(1u<<selected)) finish(97);
    text_writes|=1u<<selected;
    field_values[selected]=parse_string(value);
    return 0;
}
static u32 STD write_caption(void *self,const u16 *value) {
    if(caption_writes&(1u<<selected) || selected<6 || (selected-6)%4) finish(97);
    unsigned i=0;
    while(i<3 && profile_string_compare((u16 *)labels[i],(u16 *)value)) ++i;
    if(i==3) finish(97);
    caption_writes|=1u<<selected;
    captions|=(i+1)<<(((selected-6)/4)*2);
    return 0;
}
static u32 STD clear_option(void *self,int value) {
    if(value || selected<2) finish(97);
    option_clears|=1u<<selected; return 0;
}
static u32 STD close_editor(void *self,void *value) {
    if(value!=editor) finish(97);
    closed=1; return 0;
}
static u32 STD capture_caption(void *self,const u16 *value) {
    schematic_caption=value; return 0;
}

typedef Variant *(STD *Format)(Variant *,Variant *,Variant *,int,int);
typedef Variant *(STD *Round)(Variant *,Variant *,int);
static Format const format_value=(Format)0x7351753b;
static Round const round_value=(Round)0x73502ffd;
static void *format_entry(double input) {
    static const struct {u32 bytes; u16 text[18];} pattern={
        34, {'0','.','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#',0}};
    Variant out={0}, v={0}, format={.type=8,.value.p=(void *)pattern.text};
    return format_value(&out,put(&v,input),&format,1,1)->value.p;
}
static void *STD string_r8(double input) {return format_entry(input);}
static short STD is_numeric(Variant *value) {
    if(value->type!=0x4008 || !*(void **)value->value.p) finish(97);
    return -1; /* Packets contain only numeric text for the Enter path. */
}
static double STD numeric_value(Variant *value) {return form_number(value);}


static void initialize_runtime(void) {
    setup();
    serial_numeric_mode=1;
    install(0x401018,full_copy); install(0x401120,write_variant);
    install(0x4010a8,write_variant); install(0x40128c,full_copy);
    install(0x401278,conversion_duplicate); install(0x401090,format_value);
    install(0x4011c8,round_value); *(u32 *)0x7352fe5c=0x77a312f7;
    install(0x4010e4,full_object_set); install(0x4010ec,full_object_set);
    install(0x4011e8,full_string_value); install(0x401214,parse_string);
    install(0x4012ec,release); install(0x401060,release_list); install(0x4012e8,release);
    install(0x401144,compare_string); install(0x401238,release_list);
    install(0x401038,string_variant); install(0x401084,concatenate);
    install(0x4012a8,move_string); install(0x40122c,move_string);
    install(0x401160,is_numeric); install(0x401188,string_r8); install(0x4011f0,concatenate_variant);
    install(0x401178,as_float); install(0x4011c4,numeric_value);
    install(0x4011f8,as_short); install(0x401294,fp_integer); install(0x401260,as_integer);
    install(0x401288,fp_integer); install(0x401280,fp_integer);
    install(0x40124c,numeric_value);
    install(0x40111c,full_greater); install(0x40123c,full_less);
    install(0x401150,variant_equal); install(0x40113c,form_absolute);
}
static void initialize_editor(Request *r,unsigned count) {
    *(u32 *)editor=(u32)editor_methods;
    editor_methods[4/4]=(u32)no_arguments;
    editor_methods[8/4]=(u32)no_arguments;
    editor_methods[172/4]=(u32)one_argument;
    editor_methods[180/4]=(u32)one_argument;
    editor_methods[256/4]=(u32)one_argument;
    editor_methods[292/4]=(u32)one_argument;
    editor_methods[300/4]=(u32)one_argument;
    editor_methods[708/4]=(u32)no_arguments;
    editor_methods[712/4]=(u32)profile_line7;
    editor_methods[724/4]=(u32)profile_line5;
    editor_methods[740/4]=(u32)size_text;
    for(unsigned offset=768;offset<=864;offset+=4) editor_methods[offset/4]=(u32)get_control;
    editor_methods[1984/4]=0x721250;
    editor_methods[1988/4]=(u32)no_arguments; /* Schematic is invoked separately. */
    editor_methods[2060/4]=(u32)no_arguments; /* Update after count is invoked separately. */
    editor_methods[2064/4]=(u32)no_arguments; /* Slider bound redraw. */
    editor_methods[2068/4]=0x729fe0;
    control_methods[84/4]=(u32)one_argument;
    control_methods[96/4]=(u32)display_property;
    control_methods[100/4]=(u32)one_argument;
    control_methods[104/4]=(u32)label_color;
    control_methods[108/4]=(u32)one_argument;
    control_methods[120/4]=(u32)display_property;
    control_methods[132/4]=(u32)one_argument;
    control_methods[156/4]=(u32)one_argument;
    control_methods[240/4]=(u32)count_option;
    control_methods[124/4]=(u32)one_argument;
    control_methods[164/4]=(u32)one_argument;
    control_methods[188/4]=(u32)one_argument;
    *(int *)(editor+200)=count;
    *(short *)(editor+136)=-1;
    *(short *)(editor+196)=(r->operation&(1u<<15))?-1:0;
    *(double *)(editor+264)=r->input[0];
    *(double *)(editor+296)=r->input[1];
    *(double *)(editor+312)=r->input[2];
    put((Variant *)(editor+220),r->input[3]);
    for(unsigned i=0;i<4;++i) {
        unsigned profile=(r->operation>>(4+2*i))&3;
        if(profile>=3) finish(97);
        *(u32 *)(editor+120+4*i)=(u32)labels[profile];
    }
    *(int **)(editor+252)=slider_positions;
    count_choice=count;
    ((void (STD *)(void *))0x7101b0)(editor);
    if(*(unsigned *)(editor+200)!=count) finish(97);
    for(unsigned i=0;i<3;++i) {
        if(i>=count-1) {*(u32 *)(editor+176+4*i)=(u32)empty; continue;}
        int is_manual=r->operation&(1u<<(12+i));
        *(u32 *)(editor+176+4*i)=is_manual?(u32)manual:0x45dccc;
        if(is_manual) {
            short key=13;
            *(void **)(editor+188)=format_entry(r->input[8+i]);
            ((void (STD *)(void *,short *))area_enter[i])(editor,&key);
        }
    }
    if(r->operation&(1u<<16))
        for(unsigned i=0;i<count;++i) *(double *)(editor+length_offsets[i])=r->input[4+i];
    *(short *)(editor+136)=-1;
}
static void save_record(double *out,unsigned count) {
    *(u32 *)0x11890b4=(u32)&main_object;
    *(u32 *)0x118a5d4=(u32)&main_object;
    *(int *)0x11876a0=4;
    main_methods[16/4]=(u32)close_editor;
    main_methods[820/4]=(u32)get_collection;
    main_methods[840/4]=(u32)get_collection;
    main_methods[1308/4]=(u32)get_collection;
    collection_methods[64/4]=(u32)get_item;
    control_methods[84/4]=(u32)write_caption;
    control_methods[92/4]=(u32)clear_option;
    control_methods[164/4]=(u32)write_text;
    ((void (STD *)(void *))0x712ae0)(editor);
    if(!closed || option_clears!=0x1c || *(short *)0x118719c!=-1 ||
       *(short *)0x1187424!=-1 || *(short *)0x1187b10!=0) finish(97);
    int repeats[]={8,12,16}, previous[]={5,9,13};
    for(unsigned i=0;i<count-1;++i)
        if(field_values[repeats[i]]!=field_values[previous[i]]) finish(97);
    for(unsigned i=0;i<=2*count;++i) out[i]=field_values[saved_fields[i]];
    out[9]=text_writes+(double)(1u<<19)*captions+(double)(1u<<27)*caption_writes;
}
static void draw_schematic(double *out,int integration_step) {
    *(Variant **)0x1187a8c=volumes;
    *(int *)0x1187784=integration_step;
    *(int *)0x118778c=1; *(int *)0x1187790=1;
    put((Variant *)(editor+52),80); put((Variant *)(editor+84),40);
    put((Variant *)(editor+100),100); put((Variant *)(editor+140),10);
    control_methods[84/4]=(u32)capture_caption;
    ((void (STD *)(void *))0x724130)(editor);
    if(!schematic_caption) finish(97);
    for(unsigned i=0;i<5;++i) out[i]=number(volumes+i);
    /* Preserve the signed numeric caption in exact UTF-16 code units. */
    while(*schematic_caption && *schematic_caption!='+' && *schematic_caption!='-' &&
          (*schematic_caption<'0' || *schematic_caption>'9')) ++schematic_caption;
    for(unsigned word=0;word<3;++word) {
        unsigned long long packed=0;
        for(unsigned i=0;i<5 && *schematic_caption && *schematic_caption!=' ';++i)
            packed|=(unsigned long long)*schematic_caption++<<(8*i);
        out[5+word]=packed;
    }
}
static void *menu_length_text;
static u32 STD no_events(void) {return 0;}
static u32 STD set_focus_guard(void *self,short *index,Variant *block) {
    *index=6; put(block,0); return 0;
}
static u32 STD is_enabled(void *self,short *out) {*out=-1;return 0;}
static u32 STD read_length(void *self,void **out) {*out=menu_length_text;return 0;}
static void STD accepted(void *self,u32 x,u32 y,u32 z,u32 a,u32 b,u32 c,u32 d,u32 e) {
    ((double *)0x30010080)[0]=1;
    finish(0);
}
static void STD rejected(Variant *description) {
    const u16 *message=*(u16 **)description->value.p;
    if(message[0]!='L' || message[1]!='1' || message[2]!='2' || message[12]!='e') finish(97);
    ((double *)0x30010080)[0]=message[14]=='l'?-1:message[14]=='g'?-2:0;
    finish(0);
}
static void menu_length_guard(double length) {
    static unsigned char source_form[1200];
    *(u32 *)source_form=(u32)main_methods;
    *(u32 *)editor=(u32)editor_methods;
    *(u32 *)0x118921c=(u32)editor;
    main_methods[4/4]=(u32)no_arguments;
    main_methods[764/4]=(u32)get_collection;
    main_methods[816/4]=(u32)get_control;
    main_methods[820/4]=(u32)get_collection;
    main_methods[2440/4]=(u32)set_focus_guard;
    editor_methods[688/4]=(u32)accepted;
    control_methods[136/4]=(u32)is_enabled;
    control_methods[160/4]=(u32)read_length;
    control_methods[436/4]=(u32)one_argument;
    control_methods[620/4]=(u32)no_arguments;
    collection_methods[64/4]=(u32)get_item;
    install(0x4010f8,no_events);
    install(0x4010dc,rejected);
    menu_length_text=format_entry(length);
    ((void (STD *)(void *))0x839ad0)(source_form);
    finish(97);
}

static void *STD length_slider_1(void *self) {return length_sliders;}
static void *STD length_slider_2(void *self) {return length_sliders+1;}
static void *STD length_slider_3(void *self) {return length_sliders+2;}
static void *STD length_slider_4(void *self) {return length_sliders+3;}
static u32 STD read_slider(void *self,short *out) {
    typeof(*length_sliders) *slider=self;
    *out=slider->value;
    return 0;
}
static u32 STD write_slider(void *self,short value) {
    typeof(*length_sliders) *slider=self;
    if (value < 1 || value > short_r8(*(double *)(editor+312)*10)) finish(97);
    if (slider->value!=value) {
        slider->value=value;
        if(++length_notifications>32) finish(97);
        ((void (STD *)(void *))length_change[slider->index])(editor);
    }
    return 0;
}
static void length_edit(unsigned index,int is_slider,int drag,double value) {
    if(index>=count_choice || count_choice==1) finish(97);
    if(is_slider) {
        double total=*(double *)(editor+312);
        short tick=short_r8((value<.1?.1:value>total?total:value)*10);
        if(drag && length_sliders[index].value!=tick) {
            length_sliders[index].value=tick;
            ((void (STD *)(void *))length_scroll[index])(editor);
            ++length_notifications;
            ((void (STD *)(void *))length_change[index])(editor);
        } else write_slider(length_sliders+index,tick);
    } else {
        short key=13;
        *(void **)(editor+188)=format_entry(value);
        ((void (STD *)(void *,short *))length_enter[index])(editor,&key);
    }
}
static u32 STD note_redraw(void *self) {++length_redraws;return 0;}
static void prepare_length_edits(void) {
    editor_methods[1988/4]=(u32)note_redraw;
    length_slider_methods[184/4]=(u32)read_slider;
    length_slider_methods[188/4]=(u32)write_slider;
    for(unsigned i=0;i<4;++i) {
        length_sliders[i].methods=length_slider_methods;
        length_sliders[i].index=i;
        length_sliders[i].value=short_r8(*(double *)(editor+length_offsets[i])*10);
    }
    editor_methods[788/4]=(u32)length_slider_1;
    editor_methods[772/4]=(u32)length_slider_2;
    editor_methods[768/4]=(u32)length_slider_3;
    editor_methods[784/4]=(u32)length_slider_4;
    *(short *)(editor+136)=0;
}

static void *STD area_slider_1(void *self) {return area_sliders;}
static void *STD area_slider_2(void *self) {return area_sliders+1;}
static void *STD area_slider_3(void *self) {return area_sliders+2;}
static short area_to_tick(double area) {
    return area>99990?19000:short_r8(area>=10000?area/10+9000:area);
}
static void area_call(u32 entry) {((void (STD *)(void *))entry)(editor);}
static u32 STD read_area_tick(void *self,short *out) {
    typeof(*area_sliders) *slider=self;
    *out=slider->value;
    return 0;
}
static u32 STD read_area_maximum(void *self,short *out) {
    typeof(*area_sliders) *slider=self;
    *out=slider->maximum;
    return 0;
}
static u32 STD write_area_tick(void *self,short value) {
    typeof(*area_sliders) *slider=self;
    if(value<0 || value>slider->maximum) finish(97);
    if(value!=slider->value) {
        slider->value=value;
        area_call(area_change[slider->index]);
    }
    return 0;
}
static u32 STD write_area_maximum(void *self,short maximum) {
    typeof(*area_sliders) *slider=self;
    slider->maximum=maximum;
    if(slider->value>maximum) write_area_tick(self,maximum);
    return 0;
}
#define LABEL_GETTER(index) static void *STD get_label_##index(void *self) {return editor_labels+index;}
LABEL_GETTER(0) LABEL_GETTER(1) LABEL_GETTER(2) LABEL_GETTER(3)
LABEL_GETTER(4) LABEL_GETTER(5) LABEL_GETTER(6)
#undef LABEL_GETTER
static int match_ends(const u16 *value,const u16 *first,const u16 *second) {
    while(*first && *value==*first) {++value; ++first;}
    return !*first && !compare_string((u16 *)value,(u16 *)second);
}
static u32 STD checked_editor_label(void *self,const u16 *value) {
    typeof(*editor_labels) *label=self;
    unsigned i=label->index;
    if(i<4) {
        const u16 field[]={ 'L','1'+i,'2'+i,' ',' ',0 };
        const u16 *flare=*(u16 **)(editor+120+4*i);
        if(!match_ends(value,field,flare)) finish(97);
    } else {
        const u16 field[]={ 'S','2'+i-4,' ',' ',0 };
        const u16 *mode=*(u16 **)(editor+176+4*(i-4));
        if(!match_ends(value,field,mode)) finish(97);
    }
    editor_label_writes|=1u<<i;
    return 0;
}
static void prepare_all_controls(void) {
    prepare_length_edits();
    for(unsigned offset=96;offset<=188;offset+=4) {
        if(offset==96 || offset==120) {
            length_slider_methods[offset/4]=(u32)display_property;
            area_slider_methods[offset/4]=(u32)display_property;
        } else if(offset!=184 && offset!=188) {
            length_slider_methods[offset/4]=(u32)one_argument;
            area_slider_methods[offset/4]=(u32)one_argument;
        }
    }
    area_slider_methods[160/4]=(u32)read_area_maximum;
    area_slider_methods[164/4]=(u32)write_area_maximum;
    area_slider_methods[184/4]=(u32)read_area_tick;
    area_slider_methods[188/4]=(u32)write_area_tick;
    for(unsigned i=0;i<3;++i) {
        area_sliders[i].methods=area_slider_methods;
        area_sliders[i].index=i;
        area_sliders[i].value=area_to_tick(*(double *)(editor+272+8*i));
        area_sliders[i].maximum=32767;
    }
    editor_methods[780/4]=(u32)area_slider_1;
    editor_methods[776/4]=(u32)area_slider_2;
    editor_methods[792/4]=(u32)area_slider_3;
    const unsigned offsets[]={816,824,820,808,828,832,844};
    typedef void *(STD *Getter)(void *);
    const Getter getters[]={get_label_0,get_label_1,get_label_2,get_label_3,
                           get_label_4,get_label_5,get_label_6};
    for(unsigned i=0;i<7;++i) {
        editor_labels[i].methods=label_methods;
        editor_labels[i].index=i;
        editor_methods[offsets[i]/4]=(u32)getters[i];
    }
    label_methods[84/4]=(u32)checked_editor_label;
    label_methods[120/4]=(u32)display_property;
    label_methods[124/4]=(u32)one_argument;
    label_methods[156/4]=(u32)one_argument;
    editor_methods[2060/4]=0x728690;
    editor_methods[2064/4]=0x729ac0;
    *(short *)(editor+136)=-1;
    area_call(0x729ac0);
    *(short *)(editor+136)=0;
}
static void apply_control_edit(unsigned action,double value) {
    unsigned kind=action/4, i=action%4;
    if(kind==6) {
        unsigned count=(unsigned)value;
        if(count<1 || count>4) finish(97);
        if(count!=count_choice) {
            count_choice=count;
            area_call(0x7101b0);
            *(double *)(editor+264+8*count)=*(double *)(editor+296);
        }
    } else if(kind>=7) {
        length_edit(i,kind!=7,kind==9,value);
    } else if(kind>=4) {
        if(i>=count_choice) finish(97);
        *(short *)(editor+116)=kind==5?-1:0;
        area_call(flare_cycle[i]);
        *(short *)(editor+116)=0;
    } else {
        if(i+1>=count_choice) finish(97);
        if(kind==3) area_call(area_toggle[i]);
        else {
            if(compare_string(*(u16 **)(editor+176+4*i),(u16 *)manual)) finish(97);
            if(kind==0) {
                short key=13;
                *(void **)(editor+188)=format_entry(value);
                ((void (STD *)(void *,short *))area_enter[i])(editor,&key);
            } else {
                short tick=area_to_tick(value<0?0:value);
                if(tick>area_sliders[i].maximum) tick=area_sliders[i].maximum;
                if(kind==2 && tick!=area_sliders[i].value) {
                    area_sliders[i].value=tick;
                    area_call(area_scroll[i]);
                    area_call(area_change[i]);
                } else write_area_tick(area_sliders+i,tick);
            }
        }
    }
}
static unsigned editor_state(void) {
    unsigned result=count_choice|(editor_label_writes<<14);
    for(unsigned i=0;i<4;++i) {
        unsigned flare=0;
        while(flare<3 && compare_string(*(u16 **)(editor+120+4*i),(u16 *)labels[flare])) ++flare;
        if(flare==3) finish(97);
        result|=flare<<(3+2*i);
        if(i<3 && !compare_string(*(u16 **)(editor+176+4*i),(u16 *)manual)) result|=1u<<(11+i);
    }
    return result;
}

void run(void) {
    Request *r=(Request *)0x30010000;
    locale_id=0x409;
    u16 fpu=0x27f;
    __asm__ volatile("fninit; fldcw %0"::"m"(fpu));
#include "oleaut_setup.inc"
    initialize_runtime();
    unsigned stage=(r->operation>>20)&15;
    if(stage==3) menu_length_guard(r->input[2]);
    unsigned count=r->operation&7;
    if(count<1 || count>4) finish(97);
    initialize_editor(r,count);
    ((void (STD *)(void *))0x728690)(editor);
    *(double *)(editor+264+8*count)=r->input[1];
    double *out=(double *)0x30010080;
    if(stage>=4 && stage<=6) {
        if(stage==6) {
            draw_schematic(out,15);
            control_methods[84/4]=(u32)one_argument;
        }
        prepare_length_edits();
        length_edit((r->operation>>17)&3,r->operation&(1u<<19),r->operation&(1u<<28),r->input[11]);
        if(r->operation&(1u<<27))
            length_edit((r->operation>>24)&3,r->operation&(1u<<26),r->operation&(1u<<29),r->input[7]);
        if(stage==4) out[9]=length_notifications+256*length_redraws;
    }
    if(stage==7 || stage==8 || stage==9) {
        prepare_all_controls();
        apply_control_edit((unsigned)r->input[4],r->input[5]);
        if(r->input[6]>=0) apply_control_edit((unsigned)r->input[6],r->input[7]);
        count=count_choice;
        out[9]=editor_state();
    }
    if(stage==0 || stage==4 || stage==7) {
        for(unsigned i=0;i<=count;++i) out[i]=*(double *)(editor+264+8*i);
        for(unsigned i=0;i<count;++i) out[5+i]=*(double *)(editor+length_offsets[i]);
    } else if(stage==1 || stage==5 || stage==8) save_record(out,count);
    else if(stage==2) draw_schematic(out,(int)r->input[11]);
    else if(stage==9) draw_schematic(out,(int)r->input[11]);
    else if(stage==6) {
        if(length_redraws) draw_schematic(out,15);
    }
    else finish(97);
    finish(0);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
