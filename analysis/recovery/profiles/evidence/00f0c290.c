int __stdcall sub_F0C290(void *this_object, unsigned int raw_slot_1, unsigned int raw_slot_2)
{
  void *v3; // ebx
  int v4; // edi
  int v5; // esi
  unsigned int v6; // esi
  __int16 v7; // ax
  unsigned int *v8; // edi
  void *v9; // eax
  int v10; // eax
  void *v11; // eax
  void *v12; // eax
  void *v13; // eax
  void *v14; // esi
  void **p_object; // eax
  int v16; // eax
  void *v17; // esi
  int v18; // eax
  void **v19; // edi
  void *v20; // eax
  void *v21; // eax
  bool v22; // cl
  void *v23; // eax
  double v24; // st7
  double v25; // st7
  void *v26; // eax
  int v27; // ecx
  int v28; // edi
  int v29; // edx
  void *v30; // eax
  int *v31; // edi
  int v32; // edx
  int v33; // eax
  void *v34; // edi
  int v35; // eax
  void *v36; // eax
  void *v37; // edi
  int v38; // eax
  int v39; // edi
  double v40; // st7
  void *v41; // eax
  void *v42; // eax
  int v43; // ebx
  void *v44; // eax
  void *v45; // eax
  int v46; // ecx
  void *v47; // ebx
  int v48; // eax
  void *v49; // eax
  void *v50; // ebx
  int v51; // eax
  int v52; // ebx
  unsigned int v53; // eax
  void *v54; // ebx
  int v55; // eax
  int i; // ebx
  int v57; // eax
  int v58; // ecx
  BOOL v59; // edi
  void *v60; // eax
  void *v61; // eax
  void **v62; // ecx
  void *v63; // edi
  int v64; // eax
  void *v65; // edi
  int v66; // eax
  void *v67; // eax
  int v68; // eax
  void *v69; // eax
  void *v70; // edi
  int v71; // eax
  void *v72; // edi
  int v73; // eax
  unsigned int *v74; // edi
  void *v75; // eax
  void *v76; // eax
  void *v77; // eax
  void *v78; // eax
  void *v79; // esi
  int v80; // eax
  void *v81; // esi
  int v82; // eax
  int result; // eax
  int v84; // [esp+80h] [ebp-134h] BYREF
  int v85; // [esp+84h] [ebp-130h]
  void *v86; // [esp+88h] [ebp-12Ch]
  int v87; // [esp+8Ch] [ebp-128h]
  unsigned int v88; // [esp+94h] [ebp-120h]
  double v89; // [esp+98h] [ebp-11Ch]
  int v90; // [esp+A0h] [ebp-114h]
  BOOL v91; // [esp+A4h] [ebp-110h]
  BOOL v92; // [esp+A8h] [ebp-10Ch]
  _DWORD value[5]; // [esp+BCh] [ebp-F8h] BYREF
  void *v94; // [esp+D0h] [ebp-E4h]
  __int16 v95; // [esp+D8h] [ebp-DCh]
  float v96; // [esp+DCh] [ebp-D8h] BYREF
  _DWORD first[2]; // [esp+E0h] [ebp-D4h] BYREF
  int *v98; // [esp+E8h] [ebp-CCh]
  _DWORD right[2]; // [esp+F0h] [ebp-C4h] BYREF
  const wchar_t *v100; // [esp+F8h] [ebp-BCh]
  _DWORD left[2]; // [esp+100h] [ebp-B4h] BYREF
  const wchar_t *v102; // [esp+108h] [ebp-ACh]
  _DWORD source[2]; // [esp+110h] [ebp-A4h] BYREF
  int *v104; // [esp+118h] [ebp-9Ch]
  _DWORD v105[4]; // [esp+120h] [ebp-94h] BYREF
  _DWORD second[4]; // [esp+130h] [ebp-84h] BYREF
  _DWORD format[4]; // [esp+140h] [ebp-74h] BYREF
  _DWORD v108[4]; // [esp+150h] [ebp-64h] BYREF
  _DWORD v109[4]; // [esp+160h] [ebp-54h] BYREF
  _DWORD out[4]; // [esp+170h] [ebp-44h] BYREF
  void *object; // [esp+180h] [ebp-34h] BYREF
  void *v112; // [esp+184h] [ebp-30h] BYREF
  void *string; // [esp+188h] [ebp-2Ch] BYREF
  _DWORD v114[9]; // [esp+18Ch] [ebp-28h] BYREF
  int v115; // [esp+1B0h] [ebp-4h]

  v114[6] = &_vbaExceptHandler;
  v114[5] = NtCurrentTeb()->NtTib.ExceptionList;
  v86 = v3;
  v85 = v5;
  v84 = v4;
  v114[7] = &v84;
  v114[8] = dword_410408;
  v115 = (unsigned __int8)this_object & 1;
  v6 = (unsigned int)this_object & 0xFFFFFFFE;
  (*(void (__stdcall **)(void *))(*(_DWORD *)v6 + 4))((void *)v6);
  HIWORD(v3) = 0;
  v114[0] = 0;
  string = nullptr;
  v7 = *(_WORD *)raw_slot_2;
  v112 = nullptr;
  object = nullptr;
  out[0] = 0;
  v109[0] = 0;
  v108[0] = 0;
  format[0] = 0;
  second[0] = 0;
  v105[0] = 0;
  source[0] = 0;
  left[0] = 0;
  right[0] = 0;
  first[0] = 0;
  v96 = 0.0;
  value[0] = 0;
  if ( v7 == 8 )
  {
    v8 = (unsigned int *)(v6 + 560);
    if ( __vbaStrCmp(&dword_452244, *(void **)(v6 + 560)) != 0 )
    {
      v9 = (void *)*v8;
      v104 = (int *)(v6 + 560);
      source[0] = 16392;
      v10 = __vbaLenBstr(v9);
      rtcLeftCharVar(out, source, v10 - 1);
      v11 = __vbaStrVarMove(out);
      v12 = __vbaStrMove(&string, v11);
      __vbaStrCopy((void **)(v6 + 560), v12);
      __vbaFreeStr(&string);
      __vbaFreeVar(out);
      v13 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 1000))((void *)v6);
      v14 = __vbaObjSet(&v112, v13);
      p_object = &object;
      LOWORD(p_object) = *(_WORD *)raw_slot_1;
      v16 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v14 + 64))(
              v14,
              (unsigned int)p_object,
              (unsigned int)&object);
      __asm { fnclex }
      if ( v16 < 0 )
        __vbaHresultCheckObj(v16, v14, dword_452168, 64);
      v17 = object;
      v18 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 84))(object, *v8);
      __asm { fnclex }
      if ( v18 < 0 )
        __vbaHresultCheckObj(v18, v17, dword_4507F0, 84);
LABEL_61:
      __vbaFreeObjList(2, &v112, &object);
      goto LABEL_62;
    }
    goto LABEL_19;
  }
  if ( v7 == 13 )
  {
    v19 = (void **)(v6 + 560);
    v104 = (int *)(v6 + 560);
    source[0] = 16392;
    rtcLeftCharVar(out, source, 2);
    v102 = L"-0";
    left[0] = 32776;
    v95 = __vbaVarTstEq(left, out);
    __vbaFreeVar(out);
    if ( v95 != 0 )
    {
      v104 = (int *)-100;
      source[0] = 2;
      __vbaVarMove((void *)(dword_1188950 + 16 * *(__int16 *)raw_slot_1), source);
      __vbaStrCopy((void **)(v6 + 560), &dword_452244);
    }
    else
    {
      v104 = (int *)(v6 + 560);
      source[0] = 16392;
      if ( (unsigned __int16)rtcIsNumeric(source) != 0 )
      {
        v104 = (int *)(v6 + 560);
        source[0] = 16392;
        rtcRound(out, source, 0);
        v20 = __vbaStrVarMove(out);
        v21 = __vbaStrMove(&string, v20);
        __vbaStrCopy((void **)(v6 + 560), v21);
        __vbaFreeStr(&string);
        __vbaFreeVar(out);
        v3 = *v19;
        v92 = __vbaR8Str(*v19) >= -100.0;
        v91 = __vbaR8Str(v3) != 0.0;
        v22 = __vbaR8Str(v3) <= 100.0;
        if ( v91 && v92 && v22 )
        {
          v24 = __vbaR8Str(v3);
          v90 = (__int16)(100 * __vbaR8Sgn(v24));
          v89 = (double)v90;
          v25 = __vbaR8Str(v3);
          v23 = __vbaStrR8(v89 - v25);
        }
        else
        {
          v23 = (void *)__vbaStrI2(100);
        }
        v26 = __vbaStrMove(&string, v23);
        __vbaStrCopy((void **)(v6 + 560), v26);
        __vbaFreeStr(&string);
        v104 = (int *)*v19;
        v27 = *(__int16 *)raw_slot_1;
        source[0] = 8;
        __vbaVarCopy((void *)(dword_1188950 + 16 * v27), source);
      }
      __vbaStrCopy((void **)(v6 + 560), &dword_452244);
    }
    goto LABEL_19;
  }
  v28 = v7;
  rtcVarBstrFromAnsi(out, v7);
  rtcUpperCaseVar(v109, out);
  v104 = dword_455ACC;
  source[0] = 32776;
  v95 = __vbaVarTstEq(source, v109);
  __vbaFreeVarList(2, out, v109);
  if ( v95 != 0 )
  {
    __vbaVarCopy(
      (void *)(16 * *(__int16 *)raw_slot_1 + dword_1188950),
      (void *)(16 * *(__int16 *)raw_slot_1 + *(_DWORD *)(v6 + 2688)));
LABEL_19:
    v29 = *(_DWORD *)v6;
    *(_WORD *)(v6 + 252) = -1;
    v30 = (void *)(*(unsigned int (__stdcall **)(void *))(v29 + 1000))((void *)v6);
    v31 = (int *)__vbaObjSet(&v112, v30);
    LOWORD(v3) = *(_WORD *)raw_slot_1;
    v32 = *v31;
    v88 = (unsigned int)v3;
    v33 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v32 + 64))(
            v31,
            (unsigned int)v3,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v33 < 0 )
      __vbaHresultCheckObj(v33, v31, dword_452168, 64);
    v34 = object;
    v35 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 108))(object, 0xFFu);
    __asm { fnclex }
    if ( v35 < 0 )
      __vbaHresultCheckObj(v35, v34, dword_4507F0, 108);
    __vbaFreeObjList(2, &v112, &object);
    v36 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 1000))((void *)v6);
    v37 = __vbaObjSet(&v112, v36);
    v38 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v37 + 64))(
            v37,
            (unsigned int)v3,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v38 < 0 )
      __vbaHresultCheckObj(v38, v37, dword_452168, 64);
    v94 = object;
    v100 = L"0";
    right[0] = 8;
    __vbaVarDup(format, right);
    v102 = (const wchar_t *)100;
    v39 = 16 * (__int16)v3;
    left[0] = 2;
    v40 = __vbaR8Var((void *)(v39 + dword_1188950));
    LOWORD(v104) = __vbaR8Sgn(v40);
    source[0] = 2;
    v41 = __vbaVarMul(out, (void *)(v39 + dword_1188950), source);
    v42 = __vbaVarSub(v109, v41, left);
    __vbaVarMove(v108, v42);
    rtcVarFromFormatVar(second, v108, format, 1, 1);
    v98 = (int *)&dword_485E84;
    first[0] = 8;
    v43 = *(_DWORD *)v94;
    v44 = __vbaVarCat(v105, first, second);
    v45 = __vbaStrVarVal(&string, v44);
    v46 = v43;
    v47 = v94;
    v48 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v46 + 84))(v94, (unsigned int)v45);
    __asm { fnclex }
    if ( v48 < 0 )
      __vbaHresultCheckObj(v48, v47, dword_4507F0, 84);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &v112, &object);
    __vbaFreeVarList(4, v108, format, second, v105);
    v49 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 820))((void *)v6);
    v50 = __vbaObjSet(&v112, v49);
    v51 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v50 + 64))(
            v50,
            v88,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v51 < 0 )
      __vbaHresultCheckObj(v51, v50, dword_452168, 64);
    v94 = object;
    v52 = *(_DWORD *)object;
    LOWORD(v53) = __vbaI2Var((void *)(v39 + dword_1188950));
    v87 = v52;
    v54 = v94;
    v55 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v87 + 188))(v94, v53);
    __asm { fnclex }
    if ( v55 < 0 )
      __vbaHresultCheckObj(v55, v54, dword_452178, 188);
    __vbaFreeObjList(2, &v112, &object);
    if ( *(_WORD *)(v6 + 164) != 0 )
    {
      for ( i = 1; i <= 4; ++i )
        __vbaVarCopy((void *)(dword_1188950 + 16 * i), (void *)(v39 + dword_1188950));
      v57 = *(_DWORD *)v6;
      *(_WORD *)(v6 + 252) = -1;
      (*(void (__stdcall **)(void *))(v57 + 3104))((void *)v6);
      *(_WORD *)(v6 + 252) = 0;
    }
    v58 = *(_DWORD *)v6;
    *(_WORD *)(v6 + 252) = 0;
    (*(void (__stdcall **)(void *))(v58 + 2800))((void *)v6);
    goto LABEL_62;
  }
  rtcVarBstrFromAnsi(out, v28);
  __vbaVarMove(v114, out);
  __vbaVarCopy(value, v114);
  left[0] = 32776;
  source[0] = 32776;
  v102 = L"0";
  v104 = dword_452258;
  v59 = __vbaVarTstLe(source, value) == 0;
  if ( __vbaVarTstGe(left, value) != 0 && !v59
    || (v100 = dword_1187284, right[0] = 32776, __vbaVarTstEq(right, value) != 0)
    || (v98 = dword_453778, first[0] = 32776, __vbaVarTstEq(first, value) != 0) )
  {
    v67 = __vbaStrVarVal(&string, v114);
    *(_WORD *)raw_slot_2 = rtcAnsiValueBstr(v67);
    __vbaFreeStr(&string);
  }
  else
  {
    v104 = (int *)L".";
    source[0] = 32776;
    if ( __vbaVarTstEq(source, value) != 0 )
    {
      if ( word_1187678 != 0 )
      {
        v104 = (int *)dword_1187284;
        source[0] = 8;
        __vbaVarCopy(v114, source);
      }
      else
      {
        *(_WORD *)raw_slot_2 = 0;
      }
    }
    else
    {
      v60 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 1000))((void *)v6);
      v61 = __vbaObjSet(&v112, v60);
      v62 = &object;
      v63 = v61;
      LOWORD(v62) = *(_WORD *)raw_slot_1;
      v64 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v61 + 64))(
              v61,
              (unsigned int)v62,
              (unsigned int)&object);
      __asm { fnclex }
      if ( v64 < 0 )
        __vbaHresultCheckObj(v64, v63, dword_452168, 64);
      v65 = object;
      v66 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 108))(object, 0xFFu);
      __asm { fnclex }
      if ( v66 < 0 )
        __vbaHresultCheckObj(v66, v65, dword_4507F0, 108);
      __vbaFreeObjList(2, &v112, &object);
      *(_WORD *)raw_slot_2 = 0;
    }
  }
  v68 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v6 + 740))(
          (void *)v6,
          *(_DWORD *)(v6 + 560),
          (unsigned int)&v96);
  __asm { fnclex }
  if ( v68 < 0 )
    __vbaHresultCheckObj(v68, (void *)v6, dword_45A954, 740);
  if ( v96 < 900.0 && *(_WORD *)raw_slot_2 != 0 )
  {
    v69 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 1000))((void *)v6);
    v70 = __vbaObjSet(&v112, v69);
    LOWORD(v3) = *(_WORD *)raw_slot_1;
    v71 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v70 + 64))(
            v70,
            (unsigned int)v3,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v71 < 0 )
      __vbaHresultCheckObj(v71, v70, dword_452168, 64);
    v72 = object;
    v73 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 108))(
            object,
            (unsigned int)&loc_FF00FA + 5);
    __asm { fnclex }
    if ( v73 < 0 )
      __vbaHresultCheckObj(v73, v72, dword_4507F0, 108);
    __vbaFreeObjList(2, &v112, &object);
    v74 = (unsigned int *)(v6 + 560);
    v104 = *(int **)(v6 + 560);
    source[0] = 8;
    v75 = __vbaVarCat(out, v114, source);
    v76 = __vbaStrVarMove(v75);
    v77 = __vbaStrMove(&string, v76);
    __vbaStrCopy((void **)(v6 + 560), v77);
    __vbaFreeStr(&string);
    __vbaFreeVar(out);
    v78 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 1000))((void *)v6);
    v79 = __vbaObjSet(&v112, v78);
    v80 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v79 + 64))(
            v79,
            (unsigned int)v3,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v80 < 0 )
      __vbaHresultCheckObj(v80, v79, dword_452168, 64);
    v81 = object;
    v82 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 84))(object, *v74);
    __asm { fnclex }
    if ( v82 < 0 )
      __vbaHresultCheckObj(v82, v81, dword_4507F0, 84);
    goto LABEL_61;
  }
LABEL_62:
  v115 = 0;
  __vbaFreeVar(value);
  __vbaFreeVar(v114);
  return result;
}

