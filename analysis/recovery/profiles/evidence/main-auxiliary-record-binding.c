unsigned int __stdcall sub_9EE470(unsigned int raw_slot_0)
{
  void *v1; // eax
  void *v2; // edi
  int v3; // eax
  _DWORD *v4; // eax
  void *v5; // eax
  int *v6; // eax
  int v7; // ecx
  int v8; // eax
  void *v9; // eax
  int *v10; // eax
  int v11; // ecx
  int v12; // eax
  void *v13; // eax
  int *v14; // eax
  int v15; // ecx
  int v16; // eax
  void *v17; // eax
  int *v18; // eax
  int v19; // ecx
  int v20; // eax
  void *v21; // eax
  int *v22; // eax
  int v23; // ecx
  int v24; // eax
  void *v25; // eax
  int *v26; // eax
  int v27; // ecx
  int v28; // eax
  void *v29; // eax
  int *v30; // eax
  int v31; // ecx
  int v32; // eax
  void *v33; // eax
  int *v34; // eax
  int v35; // ecx
  int v36; // eax
  void *v37; // eax
  int *v38; // eax
  int v39; // ecx
  int v40; // eax
  int v41; // edx
  int v42; // eax
  void *v43; // eax
  int *v44; // eax
  int v45; // edx
  int v46; // eax
  void *v47; // eax
  int *v48; // eax
  int v49; // ecx
  int v50; // eax
  void *v51; // eax
  int *v52; // eax
  int v53; // ecx
  int v54; // eax
  int v55; // edx
  int v56; // eax
  int v57; // eax
  void *v58; // eax
  int *v59; // eax
  int v60; // edx
  int v61; // eax
  int v62; // ecx
  int v63; // eax
  double v64; // st7
  void *v65; // eax
  int *v66; // eax
  int v67; // edx
  int v68; // eax
  int v69; // ecx
  int v70; // eax
  double v71; // st7
  void *v72; // eax
  int *v73; // eax
  int v74; // edx
  int v75; // eax
  int v76; // ecx
  int v77; // eax
  void *v78; // eax
  int *v79; // eax
  int v80; // ecx
  int v81; // eax
  int v82; // edx
  int v83; // eax
  double v84; // st7
  double v85; // st7
  void *v86; // eax
  int *v87; // eax
  int v88; // ecx
  void *v89; // eax
  int *v90; // eax
  int v91; // ecx
  int v92; // eax
  void *v93; // eax
  int *v94; // eax
  int v95; // ecx
  int v96; // eax
  void *v97; // eax
  int *v98; // eax
  int v99; // ecx
  int v100; // eax
  void *v101; // eax
  int *v102; // eax
  int v103; // ecx
  int v104; // eax
  void *v105; // eax
  int *v106; // eax
  int v107; // ecx
  int v108; // eax
  void *v109; // eax
  int *v110; // eax
  int v111; // ecx
  int v112; // eax
  void *v113; // eax
  int *v114; // eax
  int v115; // ecx
  int v116; // eax
  void *v117; // eax
  int *v118; // eax
  int v119; // ecx
  int v120; // eax
  void *v121; // eax
  int *v122; // eax
  int v123; // ecx
  int v124; // eax
  void *v125; // eax
  void *v126; // esi
  int v127; // eax
  int v129; // [esp-68h] [ebp-B8h] BYREF
  int v130; // [esp+0h] [ebp-50h]
  void *v131; // [esp+8h] [ebp-48h]
  void *object; // [esp+10h] [ebp-40h]
  _DWORD v133[2]; // [esp+14h] [ebp-3Ch] BYREF
  double v134; // [esp+1Ch] [ebp-34h]
  _DWORD source[2]; // [esp+24h] [ebp-2Ch] BYREF
  _DWORD *v136; // [esp+2Ch] [ebp-24h]
  _DWORD *v137; // [esp+34h] [ebp-1Ch] BYREF
  void *out; // [esp+38h] [ebp-18h] BYREF
  void *second[5]; // [esp+3Ch] [ebp-14h] BYREF

  second[3] = &v129;
  second[4] = dword_408588;
  second[0] = nullptr;
  out = nullptr;
  v137 = nullptr;
  source[0] = 0;
  v133[0] = 0;
  v1 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v2 = __vbaObjSet(&out, v1);
  v3 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v2 + 64))(
         v2,
         1u,
         (unsigned int)&v137);
  __asm { fnclex }
  if ( v3 < 0 )
    __vbaHresultCheckObj(v3, v2, dword_452168, 64);
  v4 = v137;
  v137 = nullptr;
  v136 = v4;
  source[0] = 9;
  __vbaVarMove(::out, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v5 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v6 = (int *)__vbaObjSet(&out, v5);
  v7 = *v6;
  object = v6;
  v8 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v7 + 64))(v6, 2u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v8 < 0 )
    __vbaHresultCheckObj(v8, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 16, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v9 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v10 = (int *)__vbaObjSet(&out, v9);
  v11 = *v10;
  object = v10;
  v12 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v11 + 64))(v10, 4u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v12 < 0 )
    __vbaHresultCheckObj(v12, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 32, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v13 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v14 = (int *)__vbaObjSet(&out, v13);
  v15 = *v14;
  object = v14;
  v16 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v15 + 64))(v14, 5u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v16 < 0 )
    __vbaHresultCheckObj(v16, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 48, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v17 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v18 = (int *)__vbaObjSet(&out, v17);
  v19 = *v18;
  object = v18;
  v20 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v19 + 64))(v18, 6u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v20 < 0 )
    __vbaHresultCheckObj(v20, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 64, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v21 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v22 = (int *)__vbaObjSet(&out, v21);
  v23 = *v22;
  object = v22;
  v24 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v23 + 64))(v22, 6u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v24 < 0 )
    __vbaHresultCheckObj(v24, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 80, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v25 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v26 = (int *)__vbaObjSet(&out, v25);
  v27 = *v26;
  object = v26;
  v28 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v27 + 64))(v26, 0x14u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v28 < 0 )
    __vbaHresultCheckObj(v28, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 96, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v29 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v30 = (int *)__vbaObjSet(&out, v29);
  v31 = *v30;
  object = v30;
  v32 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v31 + 64))(v30, 0x15u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v32 < 0 )
    __vbaHresultCheckObj(v32, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 112, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v33 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v34 = (int *)__vbaObjSet(&out, v33);
  v35 = *v34;
  object = v34;
  v36 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v35 + 64))(v34, 0x16u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v36 < 0 )
    __vbaHresultCheckObj(v36, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 128, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v37 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v38 = (int *)__vbaObjSet(&out, v37);
  v39 = *v38;
  object = v38;
  v40 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v39 + 64))(v38, 0x18u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v40 < 0 )
    __vbaHresultCheckObj(v40, object, dword_452168, 64);
  v41 = *v137;
  v131 = v137;
  v42 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v41 + 80))(v137, (unsigned int)second);
  __asm { fnclex }
  if ( v42 < 0 )
    __vbaHresultCheckObj(v42, v131, dword_4507F0, 80);
  v130 = -(__vbaStrCmp(&off_456C9C, second[0]) == 0);
  __vbaFreeStr(second);
  __vbaFreeObjList(2, &out, &v137);
  if ( (_WORD)v130 != 0 )
  {
    v43 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v44 = (int *)__vbaObjSet(&out, v43);
    v45 = *v44;
    object = v44;
    v46 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v45 + 64))(
            v44,
            0x17u,
            (unsigned int)&v137);
    __asm { fnclex }
    if ( v46 < 0 )
      __vbaHresultCheckObj(v46, object, dword_452168, 64);
    v136 = v137;
    v137 = nullptr;
    source[0] = 9;
    __vbaVarMove((char *)::out + 144, source);
    __vbaFreeObj(&out);
    __vbaFreeVar(source);
    v47 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v48 = (int *)__vbaObjSet(&out, v47);
    v49 = *v48;
    object = v48;
    v50 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v49 + 64))(
            v48,
            0x18u,
            (unsigned int)&v137);
    __asm { fnclex }
    if ( v50 >= 0 )
      goto LABEL_56;
    goto LABEL_55;
  }
  v51 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v52 = (int *)__vbaObjSet(&out, v51);
  v53 = *v52;
  object = v52;
  v54 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v53 + 64))(v52, 0x18u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v54 < 0 )
    __vbaHresultCheckObj(v54, object, dword_452168, 64);
  v55 = *v137;
  v131 = v137;
  v56 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v55 + 80))(v137, (unsigned int)second);
  __asm { fnclex }
  if ( v56 < 0 )
    __vbaHresultCheckObj(v56, v131, dword_4507F0, 80);
  v130 = -(__vbaStrCmp(L"Bls", second[0]) == 0);
  __vbaFreeStr(second);
  __vbaFreeObjList(2, &out, &v137);
  v57 = *(_DWORD *)raw_slot_0;
  if ( (_WORD)v130 != 0 )
  {
    v58 = (void *)(*(unsigned int (__stdcall **)(void *))(v57 + 820))((void *)raw_slot_0);
    v59 = (int *)__vbaObjSet(&out, v58);
    v60 = *v59;
    object = v59;
    v61 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v60 + 64))(
            v59,
            0x17u,
            (unsigned int)&v137);
    __asm { fnclex }
    if ( v61 < 0 )
      __vbaHresultCheckObj(v61, object, dword_452168, 64);
    v62 = *v137;
    v131 = v137;
    v63 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v62 + 160))(v137, (unsigned int)second);
    __asm { fnclex }
    if ( v63 < 0 )
      __vbaHresultCheckObj(v63, v131, dword_4532DC, 160);
    v64 = __vbaR8Str(second[0]);
    v133[0] = 5;
    v134 = v64 + v64;
    __vbaVarMove((char *)::out + 144, v133);
    __vbaFreeStr(second);
    __vbaFreeObjList(2, &out, &v137);
    v65 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v66 = (int *)__vbaObjSet(&out, v65);
    v67 = *v66;
    object = v66;
    v68 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v67 + 64))(
            v66,
            0x18u,
            (unsigned int)&v137);
    __asm { fnclex }
    if ( v68 < 0 )
      __vbaHresultCheckObj(v68, object, dword_452168, 64);
    v69 = *v137;
    v131 = v137;
    v70 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v69 + 160))(v137, (unsigned int)second);
    __asm { fnclex }
    if ( v70 < 0 )
      __vbaHresultCheckObj(v70, v131, dword_4532DC, 160);
    v71 = __vbaR8Str(second[0]);
    v133[0] = 5;
    v134 = v71 + v71;
    __vbaVarMove((char *)::out + 160, v133);
    __vbaFreeStr(second);
    __vbaFreeObjList(2, &out, &v137);
  }
  else
  {
    v72 = (void *)(*(unsigned int (__stdcall **)(void *))(v57 + 840))((void *)raw_slot_0);
    v73 = (int *)__vbaObjSet(&out, v72);
    v74 = *v73;
    object = v73;
    v75 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v74 + 64))(
            v73,
            0x18u,
            (unsigned int)&v137);
    __asm { fnclex }
    if ( v75 < 0 )
      __vbaHresultCheckObj(v75, object, dword_452168, 64);
    v76 = *v137;
    v131 = v137;
    v77 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v76 + 80))(v137, (unsigned int)second);
    __asm { fnclex }
    if ( v77 < 0 )
      __vbaHresultCheckObj(v77, v131, dword_4507F0, 80);
    v130 = -(__vbaStrCmp(L"Blp", second[0]) == 0);
    __vbaFreeStr(second);
    __vbaFreeObjList(2, &out, &v137);
    if ( (_WORD)v130 != 0 )
    {
      v78 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
      v79 = (int *)__vbaObjSet(&out, v78);
      v80 = *v79;
      object = v79;
      v81 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v80 + 64))(
              v79,
              0x17u,
              (unsigned int)&v137);
      __asm { fnclex }
      if ( v81 < 0 )
        __vbaHresultCheckObj(v81, object, dword_452168, 64);
      v82 = *v137;
      v131 = v137;
      v83 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v82 + 160))(v137, (unsigned int)second);
      __asm { fnclex }
      if ( v83 < 0 )
        __vbaHresultCheckObj(v83, v131, dword_4532DC, 160);
      v84 = __vbaR8Str(second[0]);
      if ( dword_1187000 != 0 )
        v85 = adj_fdiv_m64(v84, 2.0);
      else
        v85 = v84 / 2.0;
      v133[0] = 5;
      v134 = v85;
      __vbaVarMove((char *)::out + 144, v133);
      __vbaFreeStr(second);
      __vbaFreeObjList(2, &out, &v137);
      v86 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
      v87 = (int *)__vbaObjSet(&out, v86);
      v88 = *v87;
      object = v87;
      v50 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v88 + 64))(
              v87,
              0x18u,
              (unsigned int)&v137);
      __asm { fnclex }
      if ( v50 < 0 )
LABEL_55:
        __vbaHresultCheckObj(v50, object, dword_452168, 64);
LABEL_56:
      v136 = v137;
      v137 = nullptr;
      source[0] = 9;
      __vbaVarMove((char *)::out + 160, source);
      __vbaFreeObj(&out);
      __vbaFreeVar(source);
    }
  }
  v89 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v90 = (int *)__vbaObjSet(&out, v89);
  v91 = *v90;
  object = v90;
  v92 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v91 + 64))(v90, 0x19u, (unsigned int)&v137);
  __asm { fnclex }
  if ( v92 < 0 )
    __vbaHresultCheckObj(v92, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 176, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v93 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v94 = (int *)__vbaObjSet(&out, v93);
  v95 = *v94;
  object = v94;
  v96 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v95 + 64))(v94, 0x1Au, (unsigned int)&v137);
  __asm { fnclex }
  if ( v96 < 0 )
    __vbaHresultCheckObj(v96, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 192, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v97 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v98 = (int *)__vbaObjSet(&out, v97);
  v99 = *v98;
  object = v98;
  v100 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v99 + 64))(v98, 0x1Bu, (unsigned int)&v137);
  __asm { fnclex }
  if ( v100 < 0 )
    __vbaHresultCheckObj(v100, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 208, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v101 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v102 = (int *)__vbaObjSet(&out, v101);
  v103 = *v102;
  object = v102;
  v104 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v103 + 64))(
           v102,
           0x1Cu,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v104 < 0 )
    __vbaHresultCheckObj(v104, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 224, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v105 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v106 = (int *)__vbaObjSet(&out, v105);
  v107 = *v106;
  object = v106;
  v108 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v107 + 64))(
           v106,
           0x1Du,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v108 < 0 )
    __vbaHresultCheckObj(v108, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 240, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v109 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v110 = (int *)__vbaObjSet(&out, v109);
  v111 = *v110;
  object = v110;
  v112 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v111 + 64))(
           v110,
           0x1Eu,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v112 < 0 )
    __vbaHresultCheckObj(v112, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 256, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v113 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v114 = (int *)__vbaObjSet(&out, v113);
  v115 = *v114;
  object = v114;
  v116 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v115 + 64))(
           v114,
           0x1Fu,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v116 < 0 )
    __vbaHresultCheckObj(v116, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 272, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v117 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v118 = (int *)__vbaObjSet(&out, v117);
  v119 = *v118;
  object = v118;
  v120 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v119 + 64))(
           v118,
           0x20u,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v120 < 0 )
    __vbaHresultCheckObj(v120, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 288, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v121 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v122 = (int *)__vbaObjSet(&out, v121);
  v123 = *v122;
  object = v122;
  v124 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v123 + 64))(
           v122,
           0x21u,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v124 < 0 )
    __vbaHresultCheckObj(v124, object, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 304, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  v125 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v126 = __vbaObjSet(&out, v125);
  v127 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v126 + 64))(
           v126,
           0x1Du,
           (unsigned int)&v137);
  __asm { fnclex }
  if ( v127 < 0 )
    __vbaHresultCheckObj(v127, v126, dword_452168, 64);
  v136 = v137;
  v137 = nullptr;
  source[0] = 9;
  __vbaVarMove((char *)::out + 320, source);
  __vbaFreeObj(&out);
  __vbaFreeVar(source);
  __vbaVarCopy((char *)::out + 336, (void *)(dword_1188A40 + 48));
  __vbaVarCopy((char *)::out + 352, (void *)(dword_1188A40 + 64));
  __vbaVarCopy((char *)::out + 368, (void *)(dword_1188A80 + 48));
  __vbaVarCopy((char *)::out + 384, (void *)(dword_1188A80 + 64));
  __vbaVarCopy((char *)::out + 400, (void *)(dword_1188A9C + 48));
  __vbaVarCopy((char *)::out + 416, (void *)(dword_1188A9C + 64));
  __vbaVarCopy((char *)::out + 432, (void *)(dword_1188B34 + 48));
  __vbaVarCopy((char *)::out + 448, (void *)(dword_1188B34 + 64));
  __vbaVarCopy((char *)::out + 464, (void *)(dword_1188974 + 48));
  __vbaVarCopy((char *)::out + 480, (void *)(dword_1188B34 + 32));
  __vbaVarCopy((char *)::out + 496, (void *)(dword_1188A24 + 16));
  __vbaVarCopy((char *)::out + 512, (void *)(dword_1188A24 + 32));
  __vbaVarCopy((char *)::out + 528, (void *)(dword_1188A24 + 48));
  __vbaVarCopy((char *)::out + 544, (void *)(dword_1188A24 + 64));
  __vbaVarCopy((char *)::out + 560, (void *)(dword_1188A24 + 80));
  __vbaVarCopy((char *)::out + 576, (void *)(dword_1188A24 + 96));
  __vbaVarCopy((char *)::out + 592, (void *)(dword_1188A24 + 112));
  __vbaVarCopy((char *)::out + 608, (void *)(dword_1188A24 + 128));
  __vbaVarCopy((char *)::out + 624, (void *)(dword_1188A24 + 144));
  __vbaVarCopy((char *)::out + 640, (void *)(dword_1188A24 + 160));
  __vbaVarCopy((char *)::out + 656, (void *)(dword_1188A24 + 176));
  __vbaVarCopy((char *)::out + 672, (void *)(dword_1188A24 + 192));
  __vbaVarCopy((char *)::out + 688, (void *)(dword_1188A24 + 208));
  __vbaVarCopy((char *)::out + 704, (void *)(dword_1188A24 + 224));
  __vbaVarCopy((char *)::out + 720, (void *)(dword_1188A24 + 240));
  __vbaVarCopy((char *)::out + 736, (void *)(dword_1188A24 + 256));
  __vbaVarCopy((char *)::out + 752, (void *)(dword_1188974 + 16));
  __vbaVarCopy((char *)::out + 768, (void *)(dword_1187380 + 64));
  __vbaVarCopy((char *)::out + 784, &unk_118772C);
  return 0;
}

