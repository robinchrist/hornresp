unsigned int __stdcall sub_11667F0(
        unsigned int raw_slot_0,
        unsigned int raw_slot_1,
        unsigned int raw_slot_2,
        unsigned int raw_slot_3,
        unsigned int raw_slot_4,
        unsigned int raw_slot_5,
        unsigned int raw_slot_6,
        unsigned int raw_slot_7,
        unsigned int raw_slot_8)
{
  void *v9; // eax
  bool v10; // zf
  void *v11; // eax
  void *v12; // eax
  int v13; // eax
  unsigned int result; // eax
  void *v15; // eax
  int v16; // eax
  void *v17; // eax
  void *v18; // eax
  int v19; // eax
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
  void *v30; // eax
  int v31; // eax
  void *v32; // eax
  int v33; // eax
  void *v34; // eax
  void *v35; // eax
  int v36; // eax
  void *v37; // eax
  void *v38; // eax
  int v39; // eax
  void *v40; // eax
  void *v41; // eax
  int v42; // eax
  void *v43; // eax
  void *v44; // eax
  int v45; // eax
  void *v46; // eax
  void *v47; // eax
  int v48; // eax
  void *v49; // eax
  int v50; // eax
  void *v51; // eax
  void *v52; // eax
  int v53; // eax
  void *v54; // eax
  void *v55; // eax
  int v56; // eax
  void *v57; // eax
  void *v58; // eax
  int v59; // eax
  void *v60; // eax
  void *v61; // eax
  int v62; // eax
  void *v63; // eax
  void *v64; // eax
  void *v65; // eax
  void *v66; // [esp-28h] [ebp-68h]
  void *v67; // [esp-28h] [ebp-68h]
  void *v68; // [esp-28h] [ebp-68h]
  void *v69; // [esp-28h] [ebp-68h]
  void *v70; // [esp-28h] [ebp-68h]
  void *v71; // [esp-28h] [ebp-68h]
  unsigned int v72; // [esp-24h] [ebp-64h]
  unsigned int v73; // [esp-24h] [ebp-64h]
  unsigned int v74; // [esp-24h] [ebp-64h]
  unsigned int v75; // [esp-24h] [ebp-64h]
  unsigned int v76; // [esp-24h] [ebp-64h]
  unsigned int v77; // [esp-24h] [ebp-64h]
  int v78; // [esp-10h] [ebp-50h] BYREF
  _DWORD right[2]; // [esp+0h] [ebp-40h] BYREF
  int v80; // [esp+8h] [ebp-38h]
  _DWORD scratch[2]; // [esp+10h] [ebp-30h] BYREF
  const wchar_t *v82; // [esp+18h] [ebp-28h]
  int value; // [esp+20h] [ebp-20h]
  int *v84; // [esp+38h] [ebp-8h]
  int *v85; // [esp+3Ch] [ebp-4h]

  v84 = &v78;
  v85 = dword_416FF0;
  value = 0;
  scratch[0] = 0;
  right[0] = 0;
  v9 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
  v10 = *(_WORD *)(dword_11888B0 + 2 * __vbaI4Var(v9)) == 0;
  v82 = aCo_1;
  scratch[0] = 32776;
  if ( v10 )
  {
    v63 = __vbaVarVargNofree(right, (void *)raw_slot_3);
    if ( __vbaVarTstEq(scratch, v63) != 0 )
    {
      return sub_10D70C0(raw_slot_0, raw_slot_1, raw_slot_2, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
    }
    else
    {
      v82 = aEx;
      scratch[0] = 32776;
      v64 = __vbaVarVargNofree(right, (void *)raw_slot_3);
      if ( __vbaVarTstEq(scratch, v64) != 0 )
      {
        return sub_10D74C0(raw_slot_0, raw_slot_1, raw_slot_2, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
      }
      else
      {
        v82 = aPa;
        scratch[0] = 32776;
        v65 = __vbaVarVargNofree(right, (void *)raw_slot_3);
        LOWORD(result) = __vbaVarTstEq(scratch, v65);
        if ( (_WORD)result != 0 )
          return sub_10F7290(raw_slot_0, raw_slot_1, raw_slot_2, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
      }
    }
  }
  else
  {
    v11 = __vbaVarVargNofree(right, (void *)raw_slot_3);
    if ( __vbaVarTstEq(scratch, v11) != 0 )
    {
      v80 = 0;
      right[0] = 32770;
      v12 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
      v13 = __vbaI4Var(v12);
      if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v13)) != 0 )
      {
        sub_1115900(
          (void *)raw_slot_0,
          (void *)raw_slot_1,
          (void *)raw_slot_2,
          (void *)raw_slot_4,
          (void *)raw_slot_5,
          (void *)raw_slot_6,
          (void *)raw_slot_7,
          (void *)raw_slot_8);
      }
      else
      {
        v80 = 0;
        right[0] = 32770;
        v15 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
        v16 = __vbaI4Var(v15);
        if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v16)) != 0 )
        {
          v17 = __vbaVarVargNofree(right, (void *)raw_slot_8);
          v66 = (void *)(dword_11888CC + 16 * __vbaI4Var(v17));
          v18 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
          v19 = __vbaI4Var(v18);
          sub_1115900(
            (void *)raw_slot_0,
            (void *)(dword_1188934 + 16 * v19),
            v66,
            (void *)raw_slot_4,
            (void *)raw_slot_5,
            (void *)raw_slot_6,
            (void *)raw_slot_7,
            (void *)raw_slot_8);
          v20 = __vbaVarVargNofree(right, (void *)raw_slot_8);
          v72 = dword_11888E8 + 16 * __vbaI4Var(v20);
          v21 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
          v22 = __vbaI4Var(v21);
          return sub_10D70C0(dword_1188934 + 16 * v22, raw_slot_1, v72, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
        }
        else
        {
          v23 = __vbaVarVargNofree(right, (void *)raw_slot_8);
          v73 = dword_11888CC + 16 * __vbaI4Var(v23);
          v24 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
          v25 = __vbaI4Var(v24);
          sub_10D70C0(raw_slot_0, dword_1188934 + 16 * v25, v73, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
          v26 = __vbaVarVargNofree(right, (void *)raw_slot_8);
          v67 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v26));
          v27 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
          v28 = __vbaI4Var(v27);
          sub_1115900(
            (void *)(dword_1188934 + 16 * v28),
            (void *)raw_slot_1,
            v67,
            (void *)raw_slot_4,
            (void *)raw_slot_5,
            (void *)raw_slot_6,
            (void *)raw_slot_7,
            (void *)raw_slot_8);
        }
      }
    }
    else
    {
      v82 = aEx;
      scratch[0] = 32776;
      v29 = __vbaVarVargNofree(right, (void *)raw_slot_3);
      if ( __vbaVarTstEq(scratch, v29) != 0 )
      {
        v80 = 0;
        right[0] = 32770;
        v30 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
        v31 = __vbaI4Var(v30);
        if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v31)) != 0 )
        {
          sub_1115E90(
            (void *)raw_slot_0,
            (void *)raw_slot_1,
            (void *)raw_slot_2,
            (void *)raw_slot_4,
            (void *)raw_slot_5,
            (void *)raw_slot_6,
            (void *)raw_slot_7,
            (void *)raw_slot_8);
        }
        else
        {
          v80 = 0;
          right[0] = 32770;
          v32 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
          v33 = __vbaI4Var(v32);
          if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v33)) != 0 )
          {
            v34 = __vbaVarVargNofree(right, (void *)raw_slot_8);
            v68 = (void *)(dword_11888CC + 16 * __vbaI4Var(v34));
            v35 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
            v36 = __vbaI4Var(v35);
            sub_1115E90(
              (void *)raw_slot_0,
              (void *)(dword_1188934 + 16 * v36),
              v68,
              (void *)raw_slot_4,
              (void *)raw_slot_5,
              (void *)raw_slot_6,
              (void *)raw_slot_7,
              (void *)raw_slot_8);
            v37 = __vbaVarVargNofree(right, (void *)raw_slot_8);
            v74 = dword_11888E8 + 16 * __vbaI4Var(v37);
            v38 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
            v39 = __vbaI4Var(v38);
            return sub_10D74C0(
                     dword_1188934 + 16 * v39,
                     raw_slot_1,
                     v74,
                     raw_slot_4,
                     raw_slot_5,
                     raw_slot_6,
                     raw_slot_7);
          }
          else
          {
            v40 = __vbaVarVargNofree(right, (void *)raw_slot_8);
            v75 = dword_11888CC + 16 * __vbaI4Var(v40);
            v41 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
            v42 = __vbaI4Var(v41);
            sub_10D74C0(raw_slot_0, dword_1188934 + 16 * v42, v75, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
            v43 = __vbaVarVargNofree(right, (void *)raw_slot_8);
            v69 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v43));
            v44 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
            v45 = __vbaI4Var(v44);
            sub_1115E90(
              (void *)(dword_1188934 + 16 * v45),
              (void *)raw_slot_1,
              v69,
              (void *)raw_slot_4,
              (void *)raw_slot_5,
              (void *)raw_slot_6,
              (void *)raw_slot_7,
              (void *)raw_slot_8);
          }
        }
      }
      else
      {
        v82 = aPa;
        scratch[0] = 32776;
        v46 = __vbaVarVargNofree(right, (void *)raw_slot_3);
        LOWORD(result) = __vbaVarTstEq(scratch, v46);
        if ( (_WORD)result != 0 )
        {
          v80 = 0;
          right[0] = 32770;
          v47 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
          v48 = __vbaI4Var(v47);
          if ( __vbaVarTstEq(right, (void *)(dword_1188950 + 16 * v48)) != 0 )
          {
            sub_1116420(
              (void *)raw_slot_0,
              (void *)raw_slot_1,
              (void *)raw_slot_2,
              (void *)raw_slot_4,
              (void *)raw_slot_5,
              (void *)raw_slot_6,
              (void *)raw_slot_7,
              (void *)raw_slot_8);
          }
          else
          {
            v80 = 0;
            right[0] = 32770;
            v49 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
            v50 = __vbaI4Var(v49);
            if ( __vbaVarTstLt(right, (void *)(dword_1188950 + 16 * v50)) != 0 )
            {
              v51 = __vbaVarVargNofree(right, (void *)raw_slot_8);
              v70 = (void *)(dword_11888CC + 16 * __vbaI4Var(v51));
              v52 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
              v53 = __vbaI4Var(v52);
              sub_1116420(
                (void *)raw_slot_0,
                (void *)(dword_1188934 + 16 * v53),
                v70,
                (void *)raw_slot_4,
                (void *)raw_slot_5,
                (void *)raw_slot_6,
                (void *)raw_slot_7,
                (void *)raw_slot_8);
              v54 = __vbaVarVargNofree(right, (void *)raw_slot_8);
              v76 = dword_11888E8 + 16 * __vbaI4Var(v54);
              v55 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
              v56 = __vbaI4Var(v55);
              return sub_10F7290(
                       dword_1188934 + 16 * v56,
                       raw_slot_1,
                       v76,
                       raw_slot_4,
                       raw_slot_5,
                       raw_slot_6,
                       raw_slot_7);
            }
            else
            {
              v57 = __vbaVarVargNofree(right, (void *)raw_slot_8);
              v77 = dword_11888CC + 16 * __vbaI4Var(v57);
              v58 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
              v59 = __vbaI4Var(v58);
              sub_10F7290(raw_slot_0, dword_1188934 + 16 * v59, v77, raw_slot_4, raw_slot_5, raw_slot_6, raw_slot_7);
              v60 = __vbaVarVargNofree(right, (void *)raw_slot_8);
              v71 = (void *)(dword_11888E8 + 16 * __vbaI4Var(v60));
              v61 = __vbaVarVargNofree(scratch, (void *)raw_slot_8);
              v62 = __vbaI4Var(v61);
              sub_1116420(
                (void *)(dword_1188934 + 16 * v62),
                (void *)raw_slot_1,
                v71,
                (void *)raw_slot_4,
                (void *)raw_slot_5,
                (void *)raw_slot_6,
                (void *)raw_slot_7,
                (void *)raw_slot_8);
            }
          }
        }
      }
    }
  }
  return result;
}

