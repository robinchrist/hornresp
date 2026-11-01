unsigned int __stdcall sub_1165F30(
        unsigned int raw_slot_0,
        unsigned int raw_slot_1,
        unsigned int raw_slot_2,
        unsigned int raw_slot_3,
        unsigned int raw_slot_4,
        unsigned int raw_slot_5,
        unsigned int raw_slot_6)
{
  void *v7; // eax
  bool v8; // zf
  void *v9; // eax
  void *v10; // eax
  int v11; // eax
  unsigned int result; // eax
  void *v13; // eax
  int v14; // eax
  void *v15; // eax
  void *v16; // eax
  int v17; // eax
  void *v18; // eax
  void *v19; // eax
  void *v20; // eax
  void *v21; // eax
  int v22; // eax
  void *v23; // eax
  void *v24; // eax
  int v25; // eax
  void *v26; // eax
  void *v27; // eax
  int v28; // eax
  void *v29; // eax
  int v30; // eax
  void *v31; // eax
  void *v32; // eax
  int v33; // eax
  void *v34; // eax
  void *v35; // eax
  void *v36; // eax
  void *v37; // eax
  int v38; // eax
  void *v39; // eax
  void *v40; // eax
  void *v41; // eax
  void *v42; // eax
  int v43; // eax
  void *v44; // eax
  int v45; // eax
  void *v46; // eax
  void *v47; // eax
  int v48; // eax
  void *v49; // eax
  void *v50; // eax
  void *v51; // eax
  void *v52; // eax
  int v53; // eax
  void *v54; // eax
  void *v55; // eax
  int v56; // eax
  void *v57; // eax
  void *v58; // eax
  void *v59; // eax
  void *v60; // eax
  void *v61; // eax
  void *v62; // eax
  void *v63; // eax
  void *v64; // eax
  void *v65; // eax
  void *v66; // eax
  void *v67; // eax
  void *v68; // eax
  void *v69; // eax
  void *v70; // eax
  void *v71; // eax
  unsigned int v72; // [esp-1Ch] [ebp-9Ch]
  unsigned int v73; // [esp-1Ch] [ebp-9Ch]
  void *v74; // [esp-1Ch] [ebp-9Ch]
  unsigned int v75; // [esp-1Ch] [ebp-9Ch]
  void *v76; // [esp-18h] [ebp-98h]
  int v77; // [esp-18h] [ebp-98h]
  void *v78; // [esp-18h] [ebp-98h]
  void *v79; // [esp-18h] [ebp-98h]
  int v80; // [esp-18h] [ebp-98h]
  void *v81; // [esp-18h] [ebp-98h]
  void *v82; // [esp-18h] [ebp-98h]
  int v83; // [esp-18h] [ebp-98h]
  void *v84; // [esp-18h] [ebp-98h]
  void *v85; // [esp-18h] [ebp-98h]
  void *v86; // [esp-18h] [ebp-98h]
  void *v87; // [esp-18h] [ebp-98h]
  int v88; // [esp-14h] [ebp-94h]
  unsigned int v89; // [esp-14h] [ebp-94h]
  int v90; // [esp-14h] [ebp-94h]
  unsigned int v91; // [esp-14h] [ebp-94h]
  int v92; // [esp-14h] [ebp-94h]
  unsigned int v93; // [esp-14h] [ebp-94h]
  void *v94; // [esp-14h] [ebp-94h]
  void *v95; // [esp-14h] [ebp-94h]
  void *v96; // [esp-14h] [ebp-94h]
  int v97; // [esp-10h] [ebp-90h] BYREF
  _DWORD v98[4]; // [esp+0h] [ebp-80h] BYREF
  _DWORD v99[4]; // [esp+10h] [ebp-70h] BYREF
  _DWORD right[2]; // [esp+20h] [ebp-60h] BYREF
  int v101; // [esp+28h] [ebp-58h]
  _DWORD scratch[2]; // [esp+30h] [ebp-50h] BYREF
  const wchar_t *v103; // [esp+38h] [ebp-48h]
  _DWORD v104[4]; // [esp+40h] [ebp-40h] BYREF
  _DWORD v105[4]; // [esp+50h] [ebp-30h] BYREF
  _DWORD out[8]; // [esp+60h] [ebp-20h] BYREF

  out[6] = &v97;
  out[7] = dword_416FD0;
  out[0] = 0;
  v105[0] = 0;
  v104[0] = 0;
  scratch[0] = 0;
  right[0] = 0;
  v99[0] = 0;
  v98[0] = 0;
  v7 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
  v8 = *(_WORD *)(dword_11888B0 + 2 * __vbaI4Var(v7)) == 0;
  v103 = aCo_1;
  scratch[0] = 32776;
  if ( v8 )
  {
    v57 = __vbaVarVargNofree(right, (void *)raw_slot_5);
    if ( __vbaVarTstEq(scratch, v57) != 0 )
    {
      v103 = nullptr;
      scratch[0] = 32770;
      v58 = __vbaVarVargNofree(right, (void *)raw_slot_0);
      v94 = __vbaVarCmpEq(out, scratch, v58);
      v85 = __vbaVarVargNofree(v99, (void *)raw_slot_1);
      v59 = __vbaVarVargNofree(v98, (void *)raw_slot_6);
      v60 = __vbaVarCmpEq(v105, v59, v85);
      v61 = __vbaVarAnd(v104, v60, v94);
      v8 = __vbaBoolVarNull(v61) == 0;
      v88 = raw_slot_4;
      v77 = raw_slot_2;
      v72 = raw_slot_3;
      if ( v8 )
        return sub_10BFCD0(v72, v77, v88);
      return sub_10C6A50(raw_slot_3, raw_slot_2, raw_slot_4);
    }
    v103 = aEx;
    scratch[0] = 32776;
    v62 = __vbaVarVargNofree(right, (void *)raw_slot_5);
    if ( __vbaVarTstEq(scratch, v62) != 0 )
    {
      v103 = nullptr;
      scratch[0] = 32770;
      v63 = __vbaVarVargNofree(right, (void *)raw_slot_0);
      v95 = __vbaVarCmpEq(out, scratch, v63);
      v86 = __vbaVarVargNofree(v99, (void *)raw_slot_1);
      v64 = __vbaVarVargNofree(v98, (void *)raw_slot_6);
      v65 = __vbaVarCmpEq(v105, v64, v86);
      v66 = __vbaVarAnd(v104, v65, v95);
      v8 = __vbaBoolVarNull(v66) == 0;
      v90 = raw_slot_4;
      v80 = raw_slot_2;
      v73 = raw_slot_3;
      if ( !v8 )
        return sub_10C6E10(raw_slot_3, raw_slot_2, raw_slot_4);
      return sub_10C0550(v73, v80, v90);
    }
    v103 = aPa;
    scratch[0] = 32776;
    v67 = __vbaVarVargNofree(right, (void *)raw_slot_5);
    LOWORD(result) = __vbaVarTstEq(scratch, v67);
    if ( (_WORD)result == 0 )
      return result;
    v103 = nullptr;
    scratch[0] = 32770;
    v68 = __vbaVarVargNofree(right, (void *)raw_slot_0);
    v96 = __vbaVarCmpEq(out, scratch, v68);
    v87 = __vbaVarVargNofree(v99, (void *)raw_slot_1);
    v69 = __vbaVarVargNofree(v98, (void *)raw_slot_6);
    v70 = __vbaVarCmpEq(v105, v69, v87);
    v71 = __vbaVarAnd(v104, v70, v96);
    v8 = __vbaBoolVarNull(v71) == 0;
    v92 = raw_slot_4;
    v83 = raw_slot_2;
    v75 = raw_slot_3;
    if ( !v8 )
      return sub_10F58D0(raw_slot_3, raw_slot_2, raw_slot_4);
    return sub_10F55E0(v75, v83, v92);
  }
  v9 = __vbaVarVargNofree(right, (void *)raw_slot_5);
  if ( __vbaVarTstEq(scratch, v9) == 0 )
  {
    v103 = aEx;
    scratch[0] = 32776;
    v26 = __vbaVarVargNofree(right, (void *)raw_slot_5);
    if ( __vbaVarTstEq(scratch, v26) != 0 )
    {
      v101 = 0;
      right[0] = 32770;
      v27 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
      v28 = __vbaI4Var(v27);
      if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v28)) != 0 )
      {
        sub_1114F20((void *)raw_slot_3, (void *)raw_slot_2, (void *)raw_slot_4, (void *)raw_slot_6);
        return result;
      }
      v101 = 0;
      right[0] = 32770;
      v29 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
      v30 = __vbaI4Var(v29);
      if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v30)) == 0 )
      {
        v36 = __vbaVarVargNofree(right, (void *)raw_slot_6);
        v91 = dword_11888CC + 16 * __vbaI4Var(v36);
        v37 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
        v38 = __vbaI4Var(v37);
        sub_10C0550(dword_1188934 + 16 * v38, raw_slot_2, v91);
        v39 = __vbaVarVargNofree(right, (void *)raw_slot_6);
        v81 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v39));
        v40 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
        v74 = (void *)(dword_1188934 + 16 * __vbaI4Var(v40));
        sub_1114F20((void *)raw_slot_3, v74, v81, (void *)raw_slot_6);
        return result;
      }
      v31 = __vbaVarVargNofree(right, (void *)raw_slot_6);
      v79 = (void *)(dword_11888CC + 16 * __vbaI4Var(v31));
      v32 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
      v33 = __vbaI4Var(v32);
      sub_1114F20((void *)(dword_1188934 + 16 * v33), (void *)raw_slot_2, v79, (void *)raw_slot_6);
      v34 = __vbaVarVargNofree(right, (void *)raw_slot_6);
      v90 = dword_11888E8 + 16 * __vbaI4Var(v34);
      v35 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
      v80 = dword_1188934 + 16 * __vbaI4Var(v35);
      v73 = raw_slot_3;
      return sub_10C0550(v73, v80, v90);
    }
    v103 = aPa;
    scratch[0] = 32776;
    v41 = __vbaVarVargNofree(right, (void *)raw_slot_5);
    LOWORD(result) = __vbaVarTstEq(scratch, v41);
    if ( (_WORD)result == 0 )
      return result;
    v101 = 0;
    right[0] = 32770;
    v42 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
    v43 = __vbaI4Var(v42);
    if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v43)) != 0 )
    {
      sub_11153C0((void *)raw_slot_3, (void *)raw_slot_2, (void *)raw_slot_4, (void *)raw_slot_6);
      return result;
    }
    v101 = 0;
    right[0] = 32770;
    v44 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
    v45 = __vbaI4Var(v44);
    if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v45)) == 0 )
    {
      v51 = __vbaVarVargNofree(right, (void *)raw_slot_6);
      v93 = dword_11888CC + 16 * __vbaI4Var(v51);
      v52 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
      v53 = __vbaI4Var(v52);
      sub_10F55E0(dword_1188934 + 16 * v53, raw_slot_2, v93);
      v54 = __vbaVarVargNofree(right, (void *)raw_slot_6);
      v84 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v54));
      v55 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
      v56 = __vbaI4Var(v55);
      sub_11153C0((void *)raw_slot_3, (void *)(dword_1188934 + 16 * v56), v84, (void *)raw_slot_6);
      return result;
    }
    v46 = __vbaVarVargNofree(right, (void *)raw_slot_6);
    v82 = (void *)(dword_11888CC + 16 * __vbaI4Var(v46));
    v47 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
    v48 = __vbaI4Var(v47);
    sub_11153C0((void *)(dword_1188934 + 16 * v48), (void *)raw_slot_2, v82, (void *)raw_slot_6);
    v49 = __vbaVarVargNofree(right, (void *)raw_slot_6);
    v92 = dword_11888E8 + 16 * __vbaI4Var(v49);
    v50 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
    v83 = dword_1188934 + 16 * __vbaI4Var(v50);
    v75 = raw_slot_3;
    return sub_10F55E0(v75, v83, v92);
  }
  v101 = 0;
  right[0] = 32770;
  v10 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
  v11 = __vbaI4Var(v10);
  if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v11)) != 0 )
  {
    sub_1114A80((void *)raw_slot_3, (void *)raw_slot_2, (void *)raw_slot_4, (void *)raw_slot_6);
    return result;
  }
  v101 = 0;
  right[0] = 32770;
  v13 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
  v14 = __vbaI4Var(v13);
  if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v14)) != 0 )
  {
    v15 = __vbaVarVargNofree(right, (void *)raw_slot_6);
    v76 = (void *)(dword_11888CC + 16 * __vbaI4Var(v15));
    v16 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
    v17 = __vbaI4Var(v16);
    sub_1114A80((void *)(dword_1188934 + 16 * v17), (void *)raw_slot_2, v76, (void *)raw_slot_6);
    v18 = __vbaVarVargNofree(right, (void *)raw_slot_6);
    v88 = dword_11888E8 + 16 * __vbaI4Var(v18);
    v19 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
    v77 = dword_1188934 + 16 * __vbaI4Var(v19);
    v72 = raw_slot_3;
    return sub_10BFCD0(v72, v77, v88);
  }
  v20 = __vbaVarVargNofree(right, (void *)raw_slot_6);
  v89 = dword_11888CC + 16 * __vbaI4Var(v20);
  v21 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
  v22 = __vbaI4Var(v21);
  sub_10BFCD0(dword_1188934 + 16 * v22, raw_slot_2, v89);
  v23 = __vbaVarVargNofree(right, (void *)raw_slot_6);
  v78 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v23));
  v24 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
  v25 = __vbaI4Var(v24);
  sub_1114A80((void *)raw_slot_3, (void *)(dword_1188934 + 16 * v25), v78, (void *)raw_slot_6);
  return result;
}

