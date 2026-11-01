unsigned int __stdcall sub_DF99B0(
        unsigned int raw_slot_0,
        unsigned int raw_slot_1,
        unsigned int raw_slot_2,
        unsigned int raw_slot_3,
        unsigned int raw_slot_4,
        unsigned int raw_slot_5)
{
  int v6; // ebx
  int v7; // edi
  int v8; // esi
  void *v9; // eax
  void *v10; // eax
  int v11; // eax
  void *v12; // eax
  void *v13; // eax
  void *v14; // eax
  void *v15; // eax
  void *v16; // eax
  void *v17; // eax
  double v18; // st7
  void *v19; // eax
  void *v20; // eax
  double v21; // st7
  void *v22; // eax
  int v23; // eax
  __int16 v24; // ax
  void *v25; // eax
  int v26; // eax
  void *v27; // eax
  void *v28; // eax
  void *v29; // eax
  void *v30; // eax
  void *v31; // eax
  void *v32; // eax
  void *v33; // eax
  void *v34; // eax
  double v35; // st7
  void *v36; // eax
  void *v37; // eax
  void *v38; // eax
  double v39; // st7
  long double v40; // st7
  long double v41; // rt1
  void *v42; // eax
  void *v43; // eax
  void *v44; // eax
  void *v45; // eax
  void *v46; // eax
  void *v47; // eax
  void *v48; // eax
  int v49; // eax
  void *v50; // eax
  int v51; // eax
  void *v52; // eax
  void *v53; // ebx
  void *v54; // eax
  int v55; // eax
  void *v56; // eax
  int v57; // eax
  void *v58; // eax
  void *v59; // eax
  void *v60; // eax
  void *v61; // eax
  void *v62; // eax
  void *v63; // eax
  void *v64; // eax
  void *v65; // eax
  double v66; // st7
  void *v67; // eax
  void *v68; // eax
  void *v69; // eax
  double v70; // st7
  long double v71; // st7
  long double v72; // rtt
  void *v73; // eax
  void *v74; // eax
  void *v75; // eax
  void *v76; // eax
  void *v77; // eax
  void *v78; // eax
  void *v79; // eax
  int v80; // eax
  void *v81; // eax
  void *v82; // ebx
  void *v83; // eax
  int v84; // eax
  void *v85; // eax
  int v86; // eax
  void *v87; // eax
  void *v88; // eax
  void *v89; // eax
  void *v90; // eax
  int v91; // eax
  void *(__stdcall *v92)(void *, void *, void *); // esi
  void *v93; // eax
  double v94; // st7
  void *v95; // eax
  double v96; // st7
  void *v97; // eax
  void *v98; // eax
  void *v99; // eax
  void *v100; // eax
  void *v101; // eax
  void *v102; // eax
  double v103; // st6
  void *v104; // eax
  void *v105; // eax
  void *v106; // eax
  double v107; // st7
  long double v108; // st7
  long double v109; // rt1
  void *v110; // eax
  void *v111; // eax
  void *v112; // eax
  void *v113; // eax
  void *v114; // eax
  unsigned int result; // eax
  void *v116; // [esp-14h] [ebp-188h]
  void *v117; // [esp-14h] [ebp-188h]
  void *v118; // [esp-14h] [ebp-188h]
  void *v119; // [esp-14h] [ebp-188h]
  void *v120; // [esp-14h] [ebp-188h]
  void *v121; // [esp-14h] [ebp-188h]
  void *v122; // [esp-14h] [ebp-188h]
  void *v123; // [esp-14h] [ebp-188h]
  void *v124; // [esp-10h] [ebp-184h]
  void *v125; // [esp-10h] [ebp-184h]
  void *v126; // [esp-10h] [ebp-184h]
  void *v127; // [esp-10h] [ebp-184h]
  void *v128; // [esp-10h] [ebp-184h]
  void *v129; // [esp-10h] [ebp-184h]
  void *v130; // [esp-10h] [ebp-184h]
  _DWORD v131[3]; // [esp-Ch] [ebp-180h] BYREF
  int v132; // [esp+0h] [ebp-174h]
  void *v133; // [esp+8h] [ebp-16Ch] BYREF
  void *v134; // [esp+Ch] [ebp-168h] BYREF
  void *second; // [esp+10h] [ebp-164h] BYREF
  _DWORD right[2]; // [esp+14h] [ebp-160h] BYREF
  int v137; // [esp+1Ch] [ebp-158h]
  _DWORD left[2]; // [esp+24h] [ebp-150h] BYREF
  long double v139; // [esp+2Ch] [ebp-148h]
  _DWORD v140[2]; // [esp+34h] [ebp-140h] BYREF
  long double v141; // [esp+3Ch] [ebp-138h]
  _DWORD scratch[2]; // [esp+44h] [ebp-130h] BYREF
  long double v143; // [esp+4Ch] [ebp-128h]
  _DWORD v144[4]; // [esp+54h] [ebp-120h] BYREF
  _DWORD v145[4]; // [esp+64h] [ebp-110h] BYREF
  _DWORD v146[4]; // [esp+74h] [ebp-100h] BYREF
  _DWORD v147[4]; // [esp+84h] [ebp-F0h] BYREF
  _DWORD v148[4]; // [esp+94h] [ebp-E0h] BYREF
  _DWORD v149[4]; // [esp+A4h] [ebp-D0h] BYREF
  _DWORD value[4]; // [esp+B4h] [ebp-C0h] BYREF
  _DWORD out[4]; // [esp+C4h] [ebp-B0h] BYREF
  _DWORD v152[4]; // [esp+D4h] [ebp-A0h] BYREF
  _DWORD v153[4]; // [esp+E4h] [ebp-90h] BYREF
  _DWORD v154[4]; // [esp+F4h] [ebp-80h] BYREF
  _DWORD v155[4]; // [esp+104h] [ebp-70h] BYREF
  _DWORD v156[4]; // [esp+114h] [ebp-60h] BYREF
  _DWORD v157[4]; // [esp+124h] [ebp-50h] BYREF
  _DWORD v158[4]; // [esp+134h] [ebp-40h] BYREF
  _DWORD v159[4]; // [esp+144h] [ebp-30h] BYREF
  _DWORD v160[8]; // [esp+154h] [ebp-20h] BYREF

  v160[5] = &_vbaExceptHandler;
  v160[4] = NtCurrentTeb()->NtTib.ExceptionList;
  v131[2] = v6;
  v131[1] = v8;
  v131[0] = v7;
  v160[6] = v131;
  v160[7] = dword_40EC08;
  left[0] = 2;
  right[0] = 2;
  v160[0] = 0;
  v159[0] = 0;
  v158[0] = 0;
  v157[0] = 0;
  v156[0] = 0;
  v155[0] = 0;
  v154[0] = 0;
  v153[0] = 0;
  v152[0] = 0;
  out[0] = 0;
  value[0] = 0;
  v149[0] = 0;
  v148[0] = 0;
  v147[0] = 0;
  v146[0] = 0;
  v145[0] = 0;
  v144[0] = 0;
  scratch[0] = 0;
  v140[0] = 0;
  second = nullptr;
  v134 = nullptr;
  v133 = nullptr;
  LODWORD(v139) = 100;
  v137 = 100;
  v9 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
  v124 = (void *)(*(_DWORD *)(raw_slot_0 + 2824) + 16 * __vbaI4Var(v9));
  v10 = __vbaVarVargNofree(v140, (void *)raw_slot_4);
  v11 = __vbaI4Var(v10);
  v12 = __vbaVarAbs(out, (void *)(dword_1188950 + 16 * v11));
  v13 = __vbaVarSub(value, v12, left);
  v14 = __vbaVarMul(v149, v13, v124);
  v15 = __vbaVarDiv(v148, right, v14);
  __vbaVarMove(v153, v15);
  v143 = base;
  scratch[0] = 5;
  v16 = __vbaVarVargNofree(v140, (void *)raw_slot_1);
  v17 = __vbaVarDiv(out, scratch, v16);
  v18 = __vbaR8Var(v17);
  left[0] = 5;
  v139 = sqrt(v18);
  __vbaVarMove(v160, left);
  v143 = base;
  scratch[0] = 5;
  v19 = __vbaVarVargNofree(v140, (void *)raw_slot_2);
  v20 = __vbaVarDiv(out, scratch, v19);
  v21 = __vbaR8Var(v20);
  left[0] = 5;
  v139 = sqrt(v21);
  __vbaVarMove(v157, left);
  LODWORD(v141) = 0;
  v140[0] = 32770;
  v22 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
  v23 = __vbaI4Var(v22);
  v24 = __vbaVarTstLt(v140, (void *)(dword_1188950 + 16 * v23));
  v132 = *(_DWORD *)(raw_slot_0 + 320);
  if ( v24 != 0 )
  {
    v25 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
    v26 = __vbaI4Var(v25);
    __vbaStrCopy(&second, *(void **)(v132 + 4 * v26));
    if ( __vbaStrCmp((void *)aCo, second) != 0 )
    {
      if ( __vbaStrCmp((void *)aEx, second) != 0 )
      {
        if ( __vbaStrCmp((void *)aPa, second) != 0 )
        {
LABEL_9:
          v47 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
          __vbaVarCopy(v154, v47);
          __vbaVarCopy(v158, v152);
          v48 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
          v49 = __vbaI4Var(v48);
          __vbaVarCopy((void *)(dword_1188934 + 16 * v49), v152);
          v50 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
          v51 = __vbaI4Var(v50);
          __vbaVarCopy((void *)(dword_11888CC + 16 * v51), v153);
          v52 = __vbaVarVargNofree(scratch, (void *)raw_slot_3);
          v53 = __vbaVarSub(out, v153, v52);
          v54 = __vbaVarVargNofree(v140, (void *)raw_slot_4);
          v55 = __vbaI4Var(v54);
          __vbaVarMove((void *)(dword_11888E8 + 16 * v55), v53);
          goto LABEL_18;
        }
        v126 = __vbaVarVargNofree(right, (void *)raw_slot_1);
        v117 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
        v43 = __vbaVarVargNofree(v140, (void *)raw_slot_1);
        v44 = __vbaVarSub(out, v43, v117);
        v118 = __vbaVarMul(value, v153, v44);
        v45 = __vbaVarVargNofree(left, (void *)raw_slot_3);
        v46 = __vbaVarDiv(v149, v45, v118);
        v32 = __vbaVarAdd(v148, v46, v126);
      }
      else
      {
        v125 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
        v33 = __vbaVarVargNofree(v140, (void *)raw_slot_1);
        v34 = __vbaVarDiv(out, v33, v125);
        v35 = __vbaR8Var(v34);
        left[0] = 5;
        v139 = __FYL2X__(v35, 0.6931471805599453094);
        v36 = __vbaVarVargNofree(right, (void *)raw_slot_3);
        v37 = __vbaVarDiv(value, v36, left);
        __vbaVarMove(v155, v37);
        v38 = __vbaVarMul(out, v153, v155);
        v39 = __vbaR8Var(v38);
        scratch[0] = 5;
        v40 = v39 * 1.442695040888963407;
        v41 = rint(v40);
        v143 = __FSCALE__(__F2XM1__(v40 - v41) + 1.0, v41);
        v42 = __vbaVarVargNofree(v140, (void *)raw_slot_1);
        v32 = __vbaVarMul(value, scratch, v42);
      }
    }
    else
    {
      v27 = __vbaVarSub(out, v160, v157);
      v116 = __vbaVarMul(value, v27, v153);
      v28 = __vbaVarVargNofree(scratch, (void *)raw_slot_3);
      v29 = __vbaVarDiv(v149, v28, v116);
      v30 = __vbaVarAdd(v148, v29, v160);
      __vbaVarMove(v159, v30);
      v141 = base;
      LODWORD(v143) = 2;
      scratch[0] = 2;
      v140[0] = 5;
      v31 = __vbaVarPow(out, scratch, v159);
      v32 = __vbaVarMul(value, v31, v140);
    }
    __vbaVarMove(v152, v32);
    goto LABEL_9;
  }
  v56 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
  v57 = __vbaI4Var(v56);
  __vbaStrCopy(&v134, *(void **)(v132 + 4 * v57));
  if ( __vbaStrCmp((void *)aCo, v134) == 0 )
  {
    v58 = __vbaVarSub(out, v157, v160);
    v119 = __vbaVarMul(value, v58, v153);
    v59 = __vbaVarVargNofree(scratch, (void *)raw_slot_3);
    v60 = __vbaVarDiv(v149, v59, v119);
    v61 = __vbaVarAdd(v148, v60, v157);
    __vbaVarMove(v159, v61);
    v141 = base;
    LODWORD(v143) = 2;
    scratch[0] = 2;
    v140[0] = 5;
    v62 = __vbaVarPow(out, scratch, v159);
    v63 = __vbaVarMul(value, v62, v140);
LABEL_16:
    __vbaVarMove(v152, v63);
    goto LABEL_17;
  }
  if ( __vbaStrCmp((void *)aEx, v134) == 0 )
  {
    v127 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
    v64 = __vbaVarVargNofree(v140, (void *)raw_slot_2);
    v65 = __vbaVarDiv(out, v64, v127);
    v66 = __vbaR8Var(v65);
    left[0] = 5;
    v139 = __FYL2X__(v66, 0.6931471805599453094);
    v67 = __vbaVarVargNofree(right, (void *)raw_slot_3);
    v68 = __vbaVarDiv(value, v67, left);
    __vbaVarMove(v155, v68);
    v69 = __vbaVarMul(out, v153, v155);
    v70 = __vbaR8Var(v69);
    scratch[0] = 5;
    v71 = v70 * 1.442695040888963407;
    v72 = rint(v71);
    v143 = __FSCALE__(__F2XM1__(v71 - v72) + 1.0, v72);
    v73 = __vbaVarVargNofree(v140, (void *)raw_slot_2);
    v63 = __vbaVarMul(value, scratch, v73);
    goto LABEL_16;
  }
  if ( __vbaStrCmp((void *)aPa, v134) == 0 )
  {
    v128 = __vbaVarVargNofree(right, (void *)raw_slot_2);
    v120 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
    v74 = __vbaVarVargNofree(v140, (void *)raw_slot_2);
    v75 = __vbaVarSub(out, v74, v120);
    v121 = __vbaVarMul(value, v153, v75);
    v76 = __vbaVarVargNofree(left, (void *)raw_slot_3);
    v77 = __vbaVarDiv(v149, v76, v121);
    v63 = __vbaVarAdd(v148, v77, v128);
    goto LABEL_16;
  }
LABEL_17:
  __vbaVarCopy(v154, v152);
  v78 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
  __vbaVarCopy(v158, v78);
  v79 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
  v80 = __vbaI4Var(v79);
  __vbaVarCopy((void *)(dword_1188934 + 16 * v80), v152);
  v81 = __vbaVarVargNofree(scratch, (void *)raw_slot_3);
  v82 = __vbaVarSub(out, v153, v81);
  v83 = __vbaVarVargNofree(v140, (void *)raw_slot_4);
  v84 = __vbaI4Var(v83);
  __vbaVarMove((void *)(dword_11888CC + 16 * v84), v82);
  v85 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
  v86 = __vbaI4Var(v85);
  __vbaVarCopy((void *)(dword_11888E8 + 16 * v86), v153);
LABEL_18:
  LODWORD(v143) = 0;
  LODWORD(v141) = 0;
  scratch[0] = 32770;
  v140[0] = 32770;
  v87 = __vbaVarMul(out, v158, v154);
  v129 = __vbaVarCmpEq(value, scratch, v87);
  v88 = __vbaVarCmpEq(v149, v140, v153);
  v89 = __vbaVarOr(v148, v88, v129);
  if ( __vbaBoolVarNull(v89) != 0 )
  {
    LODWORD(v143) = 0;
    scratch[0] = 2;
    __vbaVargVarMove((void *)raw_slot_5, scratch);
  }
  else
  {
    v90 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
    v91 = __vbaI4Var(v90);
    __vbaStrCopy(&v133, *(void **)(v132 + 4 * v91));
    if ( __vbaStrCmp((void *)aCo, v133) != 0 )
    {
      if ( __vbaStrCmp((void *)aEx, v133) != 0 )
      {
        if ( __vbaStrCmp((void *)aPa, v133) != 0 )
        {
          v92 = __vbaVarDiv;
        }
        else
        {
          LODWORD(v143) = 2;
          scratch[0] = 2;
          v111 = __vbaVarAdd(out, v158, v154);
          v92 = __vbaVarDiv;
          v112 = __vbaVarDiv(value, scratch, v111);
          v113 = __vbaVarMul(v149, v153, v112);
          __vbaVarMove(v156, v113);
          __vbaFreeVar(out);
        }
      }
      else
      {
        v92 = __vbaVarDiv;
        v102 = __vbaVarDiv(out, v154, v158);
        v103 = __vbaR8Var(v102);
        scratch[0] = 5;
        v143 = __FYL2X__(v103, 0.6931471805599453094);
        v104 = __vbaVarDiv(value, v153, scratch);
        __vbaVarMove(v155, v104);
        LODWORD(v143) = 0;
        scratch[0] = 32770;
        if ( __vbaVarTstEq(scratch, v155) != 0 )
        {
          v105 = __vbaVarMul(out, v153, v154);
        }
        else
        {
          v106 = __vbaVarMul(value, v153, v155);
          v107 = __vbaR8Var(v106);
          scratch[0] = 5;
          v108 = v107 * 1.442695040888963407;
          v109 = rint(v108);
          v143 = __FSCALE__(__F2XM1__(v108 - v109) + 1.0, v109) - 1.0;
          v110 = __vbaVarDiv(out, v155, v154);
          v105 = __vbaVarMul(v149, scratch, v110);
        }
        __vbaVarMove(v156, v105);
      }
    }
    else
    {
      v92 = __vbaVarDiv;
      v143 = base;
      scratch[0] = 5;
      v93 = __vbaVarDiv(out, scratch, v154);
      v94 = __vbaR8Var(v93);
      v140[0] = 5;
      v141 = sqrt(v94);
      __vbaVarMove(v160, v140);
      v143 = base;
      scratch[0] = 5;
      v95 = __vbaVarDiv(out, scratch, v158);
      v96 = __vbaR8Var(v95);
      v140[0] = 5;
      v141 = sqrt(v96);
      __vbaVarMove(v157, v140);
      v143 = base;
      LODWORD(v141) = 2;
      v140[0] = 2;
      LODWORD(v139) = 2;
      left[0] = 2;
      right[0] = 2;
      scratch[0] = 5;
      v137 = 3;
      v130 = __vbaVarMul(out, v153, scratch);
      v122 = __vbaVarPow(value, v140, v160);
      v97 = __vbaVarMul(v149, v157, v160);
      v123 = __vbaVarAdd(v148, v97, v122);
      v98 = __vbaVarPow(v147, left, v157);
      v99 = __vbaVarAdd(v146, v98, v123);
      v100 = __vbaVarMul(v145, v99, v130);
      v101 = __vbaVarDiv(v144, right, v100);
      __vbaVarMove(v156, v101);
      __vbaFreeVarList(2, v148, v146);
    }
    LODWORD(v143) = 1000;
    scratch[0] = 2;
    v114 = v92(out, scratch, v156);
    __vbaVarMove(value, v114);
    rtcRound(v149, value, 3);
    __vbaVargVarMove((void *)raw_slot_5, v149);
    __vbaFreeVar(value);
  }
  __vbaFreeStrList(3, &second, &v134, &v133);
  __vbaFreeVar(v160);
  __vbaFreeVar(v159);
  __vbaFreeVar(v158);
  __vbaFreeVar(v157);
  __vbaFreeVar(v156);
  __vbaFreeVar(v155);
  __vbaFreeVar(v154);
  __vbaFreeVar(v153);
  __vbaFreeVar(v152);
  return result;
}

