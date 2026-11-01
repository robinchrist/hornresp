void __stdcall sub_1164AF0(
        unsigned int raw_slot_0,
        unsigned int raw_slot_1,
        unsigned int raw_slot_2,
        unsigned int raw_slot_3,
        unsigned int raw_slot_4,
        unsigned int raw_slot_5,
        unsigned int raw_slot_6,
        unsigned int raw_slot_7,
        unsigned int raw_slot_8,
        unsigned int raw_slot_9,
        unsigned int raw_slot_10,
        unsigned int raw_slot_11,
        unsigned int raw_slot_12)
{
  int v13; // ebx
  int v14; // edi
  int v15; // esi
  void *v16; // eax
  bool v17; // zf
  void *v18; // eax
  void *v19; // eax
  int v20; // eax
  void *v21; // eax
  int v22; // eax
  void *v23; // eax
  void *v24; // eax
  void *v25; // eax
  void *v26; // eax
  int v27; // eax
  void *v28; // eax
  void *v29; // eax
  int v30; // eax
  void *v31; // eax
  void *v32; // eax
  int v33; // eax
  void *v34; // eax
  void *v35; // eax
  int v36; // eax
  void *v37; // eax
  int v38; // eax
  void *v39; // eax
  void *v40; // eax
  void *v41; // eax
  void *v42; // eax
  int v43; // eax
  void *v44; // eax
  void *v45; // eax
  int v46; // eax
  void *v47; // eax
  void *v48; // eax
  int v49; // eax
  void *v50; // eax
  void *v51; // eax
  int v52; // eax
  void *v53; // eax
  int v54; // eax
  void *v55; // eax
  void *v56; // eax
  void *v57; // eax
  void *v58; // eax
  int v59; // eax
  void *v60; // eax
  void *v61; // eax
  int v62; // eax
  void *v63; // eax
  void *v64; // eax
  int v65; // eax
  void *v66; // eax
  void *v67; // eax
  void *v68; // eax
  void *v69; // [esp-3Ch] [ebp-17Ch]
  void *v70; // [esp-3Ch] [ebp-17Ch]
  void *v71; // [esp-3Ch] [ebp-17Ch]
  void *v72; // [esp-38h] [ebp-178h]
  void *v73; // [esp-38h] [ebp-178h]
  void *v74; // [esp-38h] [ebp-178h]
  void *v75; // [esp-38h] [ebp-178h]
  void *v76; // [esp-38h] [ebp-178h]
  void *v77; // [esp-38h] [ebp-178h]
  unsigned int v78; // [esp-24h] [ebp-164h]
  unsigned int v79; // [esp-24h] [ebp-164h]
  unsigned int v80; // [esp-24h] [ebp-164h]
  unsigned int v81; // [esp-24h] [ebp-164h]
  unsigned int v82; // [esp-24h] [ebp-164h]
  unsigned int v83; // [esp-24h] [ebp-164h]
  _DWORD v84[4]; // [esp-10h] [ebp-150h] BYREF
  _DWORD right[2]; // [esp+0h] [ebp-140h] BYREF
  int v86; // [esp+8h] [ebp-138h]
  _DWORD scratch[2]; // [esp+10h] [ebp-130h] BYREF
  const wchar_t *v88; // [esp+18h] [ebp-128h]
  int value; // [esp+20h] [ebp-120h]
  unsigned int raw_slot_10a[4]; // [esp+30h] [ebp-110h] BYREF
  unsigned int raw_slot_2a[4]; // [esp+40h] [ebp-100h] BYREF
  unsigned int raw_slot_4a[4]; // [esp+50h] [ebp-F0h] BYREF
  unsigned int raw_slot_6a[4]; // [esp+60h] [ebp-E0h] BYREF
  unsigned int v94[4]; // [esp+70h] [ebp-D0h] BYREF
  unsigned int v95[4]; // [esp+80h] [ebp-C0h] BYREF
  unsigned int raw_slot_15[4]; // [esp+90h] [ebp-B0h] BYREF
  unsigned int raw_slot_7a[4]; // [esp+A0h] [ebp-A0h] BYREF
  unsigned int raw_slot_3a[4]; // [esp+B0h] [ebp-90h] BYREF
  unsigned int raw_slot_0a[4]; // [esp+C0h] [ebp-80h] BYREF
  unsigned int raw_slot_9a[4]; // [esp+D0h] [ebp-70h] BYREF
  unsigned int raw_slot_12a[4]; // [esp+E0h] [ebp-60h] BYREF
  _DWORD p5[4]; // [esp+F0h] [ebp-50h] BYREF
  unsigned int v103[4]; // [esp+100h] [ebp-40h] BYREF
  unsigned int raw_slot_5a[4]; // [esp+110h] [ebp-30h] BYREF
  unsigned int v105[8]; // [esp+120h] [ebp-20h] BYREF

  v105[5] = (unsigned int)&_vbaExceptHandler;
  v105[4] = (unsigned int)NtCurrentTeb()->NtTib.ExceptionList;
  v84[2] = v13;
  v84[1] = v15;
  v84[0] = v14;
  v105[6] = (unsigned int)v84;
  v105[7] = (unsigned int)dword_416FB0;
  v105[0] = 0;
  raw_slot_5a[0] = 0;
  v103[0] = 0;
  p5[0] = 0;
  raw_slot_12a[0] = 0;
  raw_slot_9a[0] = 0;
  raw_slot_0a[0] = 0;
  raw_slot_3a[0] = 0;
  raw_slot_7a[0] = 0;
  raw_slot_15[0] = 0;
  v95[0] = 0;
  v94[0] = 0;
  raw_slot_6a[0] = 0;
  raw_slot_4a[0] = 0;
  raw_slot_2a[0] = 0;
  raw_slot_10a[0] = 0;
  value = 0;
  scratch[0] = 0;
  right[0] = 0;
  v16 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
  v17 = *(_WORD *)(dword_11888B0 + 2 * __vbaI4Var(v16)) == 0;
  v88 = aCo;
  scratch[0] = 32776;
  if ( !v17 )
  {
    v18 = __vbaVarVargNofree(right, (void *)raw_slot_3);
    if ( __vbaVarTstEq(scratch, v18) != 0 )
    {
      v86 = 0;
      right[0] = 32770;
      v19 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
      v20 = __vbaI4Var(v19);
      if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v20)) != 0 )
      {
        sub_110F950(
          (void *)raw_slot_0,
          (void *)raw_slot_1,
          (void *)raw_slot_2,
          (void *)raw_slot_4,
          (void *)raw_slot_5,
          (void *)raw_slot_6,
          (void *)raw_slot_7,
          (void *)raw_slot_8,
          (void *)raw_slot_9,
          (void *)raw_slot_10,
          (void *)raw_slot_11,
          (void *)raw_slot_12);
        goto LABEL_28;
      }
      v86 = 0;
      right[0] = 32770;
      v21 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
      v22 = __vbaI4Var(v21);
      if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v22)) != 0 )
      {
        v23 = __vbaVarVargNofree(right, (void *)raw_slot_12);
        v72 = (void *)(dword_11888CC + 16 * __vbaI4Var(v23));
        v24 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v69 = (void *)(dword_1188934 + 16 * __vbaI4Var(v24));
        sub_110F950(
          (void *)raw_slot_0,
          v69,
          v72,
          raw_slot_0a,
          p5,
          raw_slot_2a,
          v94,
          v103,
          v105,
          v95,
          raw_slot_7a,
          (void *)raw_slot_12);
        v25 = __vbaVarVargNofree(right, (void *)raw_slot_12);
        v78 = dword_11888E8 + 16 * __vbaI4Var(v25);
        v26 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v27 = __vbaI4Var(v26);
        sub_10C9C40(
          dword_1188934 + 16 * v27,
          raw_slot_1,
          v78,
          (unsigned int)raw_slot_3a,
          (unsigned int)raw_slot_4a,
          (unsigned int)raw_slot_5a,
          (unsigned int)raw_slot_6a);
      }
      else
      {
        v28 = __vbaVarVargNofree(right, (void *)raw_slot_12);
        v79 = dword_11888CC + 16 * __vbaI4Var(v28);
        v29 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v30 = __vbaI4Var(v29);
        sub_10C9C40(
          raw_slot_0,
          dword_1188934 + 16 * v30,
          v79,
          (unsigned int)raw_slot_0a,
          (unsigned int)v94,
          (unsigned int)v105,
          (unsigned int)v95);
        v31 = __vbaVarVargNofree(right, (void *)raw_slot_12);
        v73 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v31));
        v32 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v33 = __vbaI4Var(v32);
        sub_110F950(
          (void *)(dword_1188934 + 16 * v33),
          (void *)raw_slot_1,
          v73,
          raw_slot_3a,
          raw_slot_9a,
          raw_slot_10a,
          raw_slot_4a,
          raw_slot_12a,
          raw_slot_5a,
          raw_slot_6a,
          raw_slot_15,
          (void *)raw_slot_12);
      }
    }
    else
    {
      v88 = aEx;
      scratch[0] = 32776;
      v34 = __vbaVarVargNofree(right, (void *)raw_slot_3);
      if ( __vbaVarTstEq(scratch, v34) != 0 )
      {
        v86 = 0;
        right[0] = 32770;
        v35 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v36 = __vbaI4Var(v35);
        if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v36)) != 0 )
        {
          sub_11116A0(
            (void *)raw_slot_0,
            (void *)raw_slot_1,
            (void *)raw_slot_2,
            (void *)raw_slot_4,
            (void *)raw_slot_5,
            (void *)raw_slot_6,
            (void *)raw_slot_7,
            (void *)raw_slot_8,
            (void *)raw_slot_9,
            (void *)raw_slot_10,
            (void *)raw_slot_11,
            (void *)raw_slot_12);
          goto LABEL_28;
        }
        v86 = 0;
        right[0] = 32770;
        v37 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v38 = __vbaI4Var(v37);
        if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v38)) != 0 )
        {
          v39 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v74 = (void *)(dword_11888CC + 16 * __vbaI4Var(v39));
          v40 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v70 = (void *)(dword_1188934 + 16 * __vbaI4Var(v40));
          sub_11116A0(
            (void *)raw_slot_0,
            v70,
            v74,
            raw_slot_0a,
            p5,
            raw_slot_2a,
            v94,
            v103,
            v105,
            v95,
            raw_slot_7a,
            (void *)raw_slot_12);
          v41 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v80 = dword_11888E8 + 16 * __vbaI4Var(v41);
          v42 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v43 = __vbaI4Var(v42);
          sub_10CA3B0(
            dword_1188934 + 16 * v43,
            raw_slot_1,
            v80,
            (unsigned int)raw_slot_3a,
            (unsigned int)raw_slot_4a,
            (unsigned int)raw_slot_5a,
            (unsigned int)raw_slot_6a);
        }
        else
        {
          v44 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v81 = dword_11888CC + 16 * __vbaI4Var(v44);
          v45 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v46 = __vbaI4Var(v45);
          sub_10CA3B0(
            raw_slot_0,
            dword_1188934 + 16 * v46,
            v81,
            (unsigned int)raw_slot_0a,
            (unsigned int)v94,
            (unsigned int)v105,
            (unsigned int)v95);
          v47 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v75 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v47));
          v48 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v49 = __vbaI4Var(v48);
          sub_11116A0(
            (void *)(dword_1188934 + 16 * v49),
            (void *)raw_slot_1,
            v75,
            raw_slot_3a,
            raw_slot_9a,
            raw_slot_10a,
            raw_slot_4a,
            raw_slot_12a,
            raw_slot_5a,
            raw_slot_6a,
            raw_slot_15,
            (void *)raw_slot_12);
        }
      }
      else
      {
        v88 = aPa;
        scratch[0] = 32776;
        v50 = __vbaVarVargNofree(right, (void *)raw_slot_3);
        if ( __vbaVarTstEq(scratch, v50) == 0 )
          goto LABEL_28;
        v86 = 0;
        right[0] = 32770;
        v51 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v52 = __vbaI4Var(v51);
        if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v52)) != 0 )
        {
          sub_1112B30(
            (void *)raw_slot_0,
            (void *)raw_slot_1,
            (void *)raw_slot_2,
            (void *)raw_slot_4,
            (void *)raw_slot_5,
            (void *)raw_slot_6,
            (void *)raw_slot_7,
            (void *)raw_slot_8,
            (void *)raw_slot_9,
            (void *)raw_slot_10,
            (void *)raw_slot_11,
            (void *)raw_slot_12);
          goto LABEL_28;
        }
        v86 = 0;
        right[0] = 32770;
        v53 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
        v54 = __vbaI4Var(v53);
        if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v54)) != 0 )
        {
          v55 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v76 = (void *)(dword_11888CC + 16 * __vbaI4Var(v55));
          v56 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v71 = (void *)(dword_1188934 + 16 * __vbaI4Var(v56));
          sub_1112B30(
            (void *)raw_slot_0,
            v71,
            v76,
            raw_slot_0a,
            p5,
            raw_slot_2a,
            v94,
            v103,
            v105,
            v95,
            raw_slot_7a,
            (void *)raw_slot_12);
          v57 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v82 = dword_11888E8 + 16 * __vbaI4Var(v57);
          v58 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v59 = __vbaI4Var(v58);
          sub_10F67F0(
            dword_1188934 + 16 * v59,
            raw_slot_1,
            v82,
            (unsigned int)raw_slot_3a,
            (unsigned int)raw_slot_4a,
            (unsigned int)raw_slot_5a,
            (unsigned int)raw_slot_6a);
        }
        else
        {
          v60 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v83 = dword_11888CC + 16 * __vbaI4Var(v60);
          v61 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v62 = __vbaI4Var(v61);
          sub_10F67F0(
            raw_slot_0,
            dword_1188934 + 16 * v62,
            v83,
            (unsigned int)raw_slot_0a,
            (unsigned int)v94,
            (unsigned int)v105,
            (unsigned int)v95);
          v63 = __vbaVarVargNofree(right, (void *)raw_slot_12);
          v77 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v63));
          v64 = __vbaVarVargNofree(scratch, (void *)raw_slot_12);
          v65 = __vbaI4Var(v64);
          sub_1112B30(
            (void *)(dword_1188934 + 16 * v65),
            (void *)raw_slot_1,
            v77,
            raw_slot_3a,
            raw_slot_9a,
            raw_slot_10a,
            raw_slot_4a,
            raw_slot_12a,
            raw_slot_5a,
            raw_slot_6a,
            raw_slot_15,
            (void *)raw_slot_12);
        }
      }
    }
    sub_11644C0(
      (unsigned int)raw_slot_0a,
      (unsigned int)p5,
      (unsigned int)raw_slot_2a,
      (unsigned int)v94,
      (unsigned int)v103,
      (unsigned int)v105,
      (unsigned int)v95,
      (unsigned int)raw_slot_7a,
      (unsigned int)raw_slot_3a,
      (unsigned int)raw_slot_9a,
      (unsigned int)raw_slot_10a,
      (unsigned int)raw_slot_4a,
      (unsigned int)raw_slot_12a,
      (unsigned int)raw_slot_5a,
      (unsigned int)raw_slot_6a,
      (unsigned int)raw_slot_15,
      raw_slot_4,
      raw_slot_5,
      raw_slot_6,
      raw_slot_7,
      raw_slot_8,
      raw_slot_9,
      raw_slot_10,
      raw_slot_11);
    goto LABEL_28;
  }
  v66 = __vbaVarVargNofree(right, (void *)raw_slot_3);
  if ( __vbaVarTstEq(scratch, v66) != 0 )
  {
    sub_10C9C40(raw_slot_0, raw_slot_1, raw_slot_2, raw_slot_4, raw_slot_7, raw_slot_9, raw_slot_10);
  }
  else
  {
    v88 = aEx;
    scratch[0] = 32776;
    v67 = __vbaVarVargNofree(right, (void *)raw_slot_3);
    if ( __vbaVarTstEq(scratch, v67) != 0 )
    {
      sub_10CA3B0(raw_slot_0, raw_slot_1, raw_slot_2, raw_slot_4, raw_slot_7, raw_slot_9, raw_slot_10);
    }
    else
    {
      v88 = aPa;
      scratch[0] = 32776;
      v68 = __vbaVarVargNofree(right, (void *)raw_slot_3);
      if ( __vbaVarTstEq(scratch, v68) != 0 )
        sub_10F67F0(raw_slot_0, raw_slot_1, raw_slot_2, raw_slot_4, raw_slot_7, raw_slot_9, raw_slot_10);
    }
  }
  v88 = nullptr;
  scratch[0] = 2;
  __vbaVargVarMove((void *)raw_slot_5, scratch);
  v88 = nullptr;
  scratch[0] = 2;
  __vbaVargVarMove((void *)raw_slot_6, scratch);
  v88 = nullptr;
  scratch[0] = 2;
  __vbaVargVarMove((void *)raw_slot_8, scratch);
  v88 = nullptr;
  scratch[0] = 2;
  __vbaVargVarMove((void *)raw_slot_11, scratch);
LABEL_28:
  __vbaFreeVar(v105);
  __vbaFreeVar(raw_slot_5a);
  __vbaFreeVar(v103);
  __vbaFreeVar(p5);
  __vbaFreeVar(raw_slot_12a);
  __vbaFreeVar(raw_slot_9a);
  __vbaFreeVar(raw_slot_0a);
  __vbaFreeVar(raw_slot_3a);
  __vbaFreeVar(raw_slot_7a);
  __vbaFreeVar(raw_slot_15);
  __vbaFreeVar(v95);
  __vbaFreeVar(v94);
  __vbaFreeVar(raw_slot_6a);
  __vbaFreeVar(raw_slot_4a);
  __vbaFreeVar(raw_slot_2a);
  __vbaFreeVar(raw_slot_10a);
}

