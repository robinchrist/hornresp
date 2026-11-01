unsigned int __stdcall sub_FF51B0(unsigned int raw_slot_0)
{
  int v1; // ebx
  int v2; // edi
  int v3; // esi
  void *v4; // eax
  int v5; // edi
  void *v6; // eax
  void *v7; // esi
  int v8; // eax
  void *v9; // esi
  int v10; // eax
  void *v11; // eax
  void *v12; // eax
  void *v13; // eax
  int *v14; // eax
  int v15; // ecx
  int v16; // eax
  int v17; // edx
  int v18; // eax
  void *v19; // edx
  void *v20; // eax
  double v21; // st7
  void *v22; // eax
  void *v23; // eax
  void *v24; // eax
  void *v25; // eax
  void *v26; // eax
  void *v27; // eax
  void *v28; // eax
  void *v29; // eax
  void *v30; // eax
  void *v31; // eax
  double v32; // st7
  void *v33; // eax
  double v34; // st7
  void *v35; // eax
  void *v36; // eax
  void *v37; // eax
  void *v38; // eax
  void *v39; // eax
  void *v40; // eax
  double v41; // st7
  void *v42; // eax
  double v43; // st7
  void *v44; // eax
  double v45; // st6
  void *v46; // eax
  void *v47; // eax
  void *v48; // eax
  double v49; // st7
  long double v50; // st7
  long double v51; // rt1
  void *v52; // eax
  void *v53; // eax
  double v54; // st7
  void *v55; // eax
  void *v56; // eax
  int *v57; // eax
  int v58; // ecx
  int v59; // eax
  int v60; // edx
  int v61; // eax
  void *v62; // eax
  double v63; // st7
  void *v64; // eax
  double v65; // st7
  void *v66; // eax
  void *v67; // eax
  void *v68; // eax
  void *v69; // eax
  void *v70; // eax
  void *v71; // eax
  void *v72; // eax
  void *v73; // eax
  double v74; // st7
  void *v75; // eax
  void *v76; // eax
  void *v77; // eax
  void *v78; // eax
  double v79; // st7
  void *v80; // eax
  void *v81; // eax
  void *v82; // eax
  double v83; // st6
  void *v84; // eax
  void *v85; // eax
  void *v86; // eax
  double v87; // st7
  long double v88; // st7
  long double v89; // rtt
  void *v90; // eax
  void *v91; // eax
  double v92; // st7
  long double v93; // st7
  long double v94; // rt0
  void *v95; // eax
  void *v96; // eax
  void *v97; // eax
  void *v98; // eax
  void *v99; // eax
  void *v100; // eax
  void *v101; // eax
  double v102; // st7
  _DWORD *v103; // edx
  _DWORD *i; // ecx
  int v105; // edi
  void *v106; // eax
  void *v107; // eax
  int j; // edi
  int v109; // edx
  void *v110; // eax
  void *v111; // eax
  void *v112; // eax
  void *v113; // eax
  void *v114; // eax
  double v115; // st7
  int v116; // eax
  int v117; // edi
  int v118; // edi
  void *v119; // eax
  int v120; // eax
  void *v121; // eax
  int v122; // eax
  void *v123; // eax
  int k; // edi
  int v125; // edx
  void *v126; // eax
  void *v127; // eax
  void *v128; // eax
  void *v129; // eax
  int v130; // eax
  void *v131; // eax
  double v132; // st7
  int v133; // edi
  int v134; // eax
  void *v135; // eax
  void *v136; // eax
  void *v137; // eax
  int *v138; // eax
  int v139; // ecx
  int v140; // eax
  int v141; // edx
  int v142; // eax
  double v143; // st7
  double v144; // st7
  void *v145; // eax
  long double v146; // st7
  double v147; // st7
  void *v148; // eax
  void *v149; // eax
  void *v150; // eax
  void *v151; // eax
  void *v152; // eax
  long double v153; // st7
  double v154; // st7
  void *v155; // eax
  double v156; // st7
  void *v157; // eax
  double v158; // st7
  double v159; // st7
  void *v160; // eax
  void *v161; // eax
  void *v162; // eax
  void *v163; // eax
  void *v164; // eax
  void *v165; // eax
  double v166; // st7
  void *v167; // eax
  void *v168; // eax
  void *v169; // eax
  void *v170; // eax
  void *v171; // eax
  void *v172; // eax
  double v173; // st7
  void *v174; // eax
  void *v175; // eax
  int *v176; // eax
  int v177; // ecx
  int v178; // eax
  int v179; // edx
  int v180; // eax
  void *v181; // eax
  double v182; // st7
  void *v183; // eax
  double v184; // st7
  void *v185; // eax
  void *v186; // eax
  void *v187; // eax
  double v188; // st7
  double v189; // st7
  void *v190; // eax
  void *v191; // eax
  double v192; // st7
  void *v193; // eax
  void *v194; // eax
  void *v195; // eax
  void *v196; // eax
  void *v197; // eax
  void *v198; // eax
  void *v199; // eax
  void *v200; // eax
  void *v201; // eax
  void *v202; // eax
  void *v203; // eax
  void *v204; // eax
  void *v205; // eax
  void *v206; // eax
  void *v207; // eax
  double v208; // st7
  void *v209; // eax
  void *v210; // eax
  void *v211; // eax
  _DWORD *v212; // edx
  void *v213; // eax
  void *v214; // eax
  int *v215; // eax
  int v216; // ecx
  int v217; // eax
  int v218; // edx
  int v219; // eax
  void *v220; // eax
  void *v221; // eax
  int *v222; // eax
  int v223; // ecx
  int v224; // eax
  int v225; // edx
  int v226; // eax
  void *v227; // eax
  void *v228; // eax
  void *v229; // eax
  void *v230; // eax
  void *v231; // eax
  double v232; // st7
  void *v233; // eax
  void *v234; // eax
  double v235; // st7
  void *v236; // eax
  void *v237; // eax
  void *v238; // eax
  double v239; // st6
  void *v240; // eax
  void *v241; // eax
  void *v242; // eax
  void *v243; // eax
  void *v244; // eax
  double v245; // st7
  long double v246; // st7
  long double v247; // rt2
  void *v248; // eax
  void *v249; // eax
  void *v250; // eax
  __int16 v251; // ax
  _DWORD *v252; // ecx
  void *v253; // eax
  void *v254; // eax
  double v255; // st7
  long double v256; // st7
  long double v257; // rtt
  void *v258; // eax
  void *v259; // eax
  double v260; // st7
  long double v261; // st7
  long double v262; // rt0
  void *v263; // eax
  void *v264; // eax
  void *v265; // eax
  void *v266; // eax
  void *v267; // eax
  double v268; // st7
  void *v269; // eax
  void *v270; // eax
  int *v271; // eax
  int v272; // ecx
  int v273; // eax
  int v274; // edx
  int v275; // eax
  void *v276; // eax
  double v277; // st7
  void *v278; // eax
  void *v279; // eax
  void *v280; // eax
  void *v281; // eax
  void *v282; // eax
  void *v283; // eax
  void *v284; // eax
  void *v285; // eax
  double v286; // st7
  void *v287; // eax
  void *v288; // eax
  double v289; // st7
  void *v290; // eax
  void *v291; // eax
  double v292; // st6
  void *v293; // eax
  void *v294; // eax
  double v295; // st7
  void *v296; // eax
  void *v297; // eax
  void *v298; // eax
  void *v299; // eax
  void *v300; // eax
  void *v301; // eax
  double v302; // st7
  void *v303; // eax
  void *v304; // eax
  double v305; // st7
  void *v306; // eax
  void *v307; // eax
  double v308; // st6
  void *v309; // eax
  void *v310; // eax
  double v311; // st7
  void *v312; // eax
  void *v313; // eax
  void *v314; // eax
  __int16 v315; // ax
  _DWORD *v316; // ecx
  void *v317; // eax
  void *v318; // eax
  void *v319; // eax
  double v320; // st7
  void *v321; // eax
  double v322; // st7
  unsigned int result; // eax
  void *v324; // [esp+68h] [ebp-458h]
  void *v325; // [esp+68h] [ebp-458h]
  void *v326; // [esp+68h] [ebp-458h]
  void *v327; // [esp+68h] [ebp-458h]
  void *v328; // [esp+68h] [ebp-458h]
  void *v329; // [esp+68h] [ebp-458h]
  void *v330; // [esp+68h] [ebp-458h]
  double v331; // [esp+68h] [ebp-458h]
  void *v332; // [esp+6Ch] [ebp-454h]
  void *v333; // [esp+6Ch] [ebp-454h]
  void *v334; // [esp+6Ch] [ebp-454h]
  void *v335; // [esp+6Ch] [ebp-454h]
  void *v336; // [esp+6Ch] [ebp-454h]
  void *v337; // [esp+6Ch] [ebp-454h]
  void *v338; // [esp+6Ch] [ebp-454h]
  void *v339; // [esp+6Ch] [ebp-454h]
  void *v340; // [esp+6Ch] [ebp-454h]
  void *v341; // [esp+6Ch] [ebp-454h]
  void *v342; // [esp+6Ch] [ebp-454h]
  void *v343; // [esp+6Ch] [ebp-454h]
  void *v344; // [esp+6Ch] [ebp-454h]
  void *v345; // [esp+6Ch] [ebp-454h]
  void *v346; // [esp+6Ch] [ebp-454h]
  void *v347; // [esp+6Ch] [ebp-454h]
  void *v348; // [esp+6Ch] [ebp-454h]
  void *v349; // [esp+6Ch] [ebp-454h]
  void *v350; // [esp+6Ch] [ebp-454h]
  int v351; // [esp+70h] [ebp-450h] BYREF
  int v352; // [esp+74h] [ebp-44Ch]
  int v353; // [esp+78h] [ebp-448h]
  int v354; // [esp+7Ch] [ebp-444h]
  int v355; // [esp+80h] [ebp-440h]
  int v356; // [esp+84h] [ebp-43Ch]
  int v357; // [esp+88h] [ebp-438h]
  int v358; // [esp+94h] [ebp-42Ch]
  int v359; // [esp+9Ch] [ebp-424h]
  void *second[2]; // [esp+A4h] [ebp-41Ch] BYREF
  void *v361; // [esp+ACh] [ebp-414h]
  void *v362; // [esp+B4h] [ebp-40Ch]
  _DWORD v363[2]; // [esp+B8h] [ebp-408h] BYREF
  long double v364; // [esp+C0h] [ebp-400h]
  _DWORD v365[2]; // [esp+C8h] [ebp-3F8h] BYREF
  long double v366; // [esp+D0h] [ebp-3F0h]
  _DWORD v367[2]; // [esp+D8h] [ebp-3E8h] BYREF
  long double v368; // [esp+E0h] [ebp-3E0h]
  _DWORD v369[2]; // [esp+E8h] [ebp-3D8h] BYREF
  double v370; // [esp+F0h] [ebp-3D0h]
  _DWORD v371[2]; // [esp+F8h] [ebp-3C8h] BYREF
  long double v372; // [esp+100h] [ebp-3C0h]
  _DWORD right[2]; // [esp+108h] [ebp-3B8h] BYREF
  double v374; // [esp+110h] [ebp-3B0h]
  _DWORD source[2]; // [esp+118h] [ebp-3A8h] BYREF
  double v376; // [esp+120h] [ebp-3A0h]
  _DWORD v377[4]; // [esp+128h] [ebp-398h] BYREF
  _DWORD v378[4]; // [esp+138h] [ebp-388h] BYREF
  _DWORD v379[4]; // [esp+148h] [ebp-378h] BYREF
  _DWORD v380[4]; // [esp+158h] [ebp-368h] BYREF
  _DWORD v381[4]; // [esp+168h] [ebp-358h] BYREF
  _DWORD v382[4]; // [esp+178h] [ebp-348h] BYREF
  _DWORD format[4]; // [esp+188h] [ebp-338h] BYREF
  _DWORD v384[4]; // [esp+198h] [ebp-328h] BYREF
  _DWORD v385[4]; // [esp+1A8h] [ebp-318h] BYREF
  _DWORD value[4]; // [esp+1B8h] [ebp-308h] BYREF
  _DWORD v387[4]; // [esp+1C8h] [ebp-2F8h] BYREF
  void *object; // [esp+1D8h] [ebp-2E8h] BYREF
  void *out; // [esp+1DCh] [ebp-2E4h] BYREF
  void *string; // [esp+1E0h] [ebp-2E0h] BYREF
  _DWORD v391[4]; // [esp+1E4h] [ebp-2DCh] BYREF
  _DWORD v392[4]; // [esp+1F4h] [ebp-2CCh] BYREF
  _DWORD v393[4]; // [esp+204h] [ebp-2BCh] BYREF
  _DWORD v394[4]; // [esp+214h] [ebp-2ACh] BYREF
  _DWORD v395[4]; // [esp+224h] [ebp-29Ch] BYREF
  _DWORD v396[4]; // [esp+234h] [ebp-28Ch] BYREF
  _DWORD v397[4]; // [esp+244h] [ebp-27Ch] BYREF
  _DWORD v398[4]; // [esp+254h] [ebp-26Ch] BYREF
  _DWORD v399[5]; // [esp+264h] [ebp-25Ch] BYREF
  _DWORD v400[4]; // [esp+278h] [ebp-248h] BYREF
  _DWORD v401[4]; // [esp+288h] [ebp-238h] BYREF
  _DWORD v402[4]; // [esp+298h] [ebp-228h] BYREF
  _DWORD v403[4]; // [esp+2A8h] [ebp-218h] BYREF
  _DWORD v404[4]; // [esp+2B8h] [ebp-208h] BYREF
  int v405; // [esp+2C8h] [ebp-1F8h]
  _DWORD v406[4]; // [esp+2CCh] [ebp-1F4h] BYREF
  _DWORD v407[4]; // [esp+2DCh] [ebp-1E4h] BYREF
  _DWORD v408[4]; // [esp+2ECh] [ebp-1D4h] BYREF
  _DWORD v409[4]; // [esp+2FCh] [ebp-1C4h] BYREF
  _DWORD v410[4]; // [esp+30Ch] [ebp-1B4h] BYREF
  _DWORD v411[4]; // [esp+31Ch] [ebp-1A4h] BYREF
  _DWORD v412[4]; // [esp+32Ch] [ebp-194h] BYREF
  _DWORD v413[4]; // [esp+33Ch] [ebp-184h] BYREF
  _DWORD v414[4]; // [esp+34Ch] [ebp-174h] BYREF
  _DWORD left[4]; // [esp+35Ch] [ebp-164h] BYREF
  _DWORD v416[4]; // [esp+36Ch] [ebp-154h] BYREF
  _DWORD v417[4]; // [esp+37Ch] [ebp-144h] BYREF
  _DWORD v418[4]; // [esp+38Ch] [ebp-134h] BYREF
  _DWORD v419[4]; // [esp+39Ch] [ebp-124h] BYREF
  _DWORD v420[4]; // [esp+3ACh] [ebp-114h] BYREF
  _DWORD v421[4]; // [esp+3BCh] [ebp-104h] BYREF
  _DWORD v422[5]; // [esp+3CCh] [ebp-F4h] BYREF
  _DWORD v423[4]; // [esp+3E0h] [ebp-E0h] BYREF
  _DWORD v424[4]; // [esp+3F0h] [ebp-D0h] BYREF
  _DWORD v425[4]; // [esp+400h] [ebp-C0h] BYREF
  _DWORD v426[4]; // [esp+410h] [ebp-B0h] BYREF
  _DWORD v427[4]; // [esp+420h] [ebp-A0h] BYREF
  _DWORD v428[4]; // [esp+430h] [ebp-90h] BYREF
  _DWORD v429[4]; // [esp+440h] [ebp-80h] BYREF
  _DWORD v430[4]; // [esp+450h] [ebp-70h] BYREF
  _DWORD v431[4]; // [esp+460h] [ebp-60h] BYREF
  _DWORD v432[4]; // [esp+470h] [ebp-50h] BYREF
  _DWORD v433[4]; // [esp+480h] [ebp-40h] BYREF
  _DWORD v434[4]; // [esp+490h] [ebp-30h] BYREF
  _DWORD v435[8]; // [esp+4A0h] [ebp-20h] BYREF

  v435[5] = &_vbaExceptHandler;
  v435[4] = NtCurrentTeb()->NtTib.ExceptionList;
  v353 = v1;
  v352 = v3;
  v351 = v2;
  v435[6] = &v351;
  v435[7] = dword_415420;
  v4 = dword_11890B4;
  v5 = 0;
  v435[0] = 0;
  v434[0] = 0;
  v433[0] = 0;
  v432[0] = 0;
  v431[0] = 0;
  v430[0] = 0;
  v429[0] = 0;
  v428[0] = 0;
  v427[0] = 0;
  v426[0] = 0;
  v425[0] = 0;
  v424[0] = 0;
  v423[0] = 0;
  v422[0] = 0;
  v421[0] = 0;
  v420[0] = 0;
  v419[0] = 0;
  v418[0] = 0;
  v417[0] = 0;
  v416[0] = 0;
  left[0] = 0;
  v414[0] = 0;
  v413[0] = 0;
  v412[0] = 0;
  v411[0] = 0;
  v410[0] = 0;
  v409[0] = 0;
  v408[0] = 0;
  v407[0] = 0;
  v406[0] = 0;
  v405 = 0;
  v404[0] = 0;
  v403[0] = 0;
  v402[0] = 0;
  v401[0] = 0;
  v400[0] = 0;
  v399[0] = 0;
  v398[0] = 0;
  v397[0] = 0;
  v396[0] = 0;
  v395[0] = 0;
  v394[0] = 0;
  v393[0] = 0;
  v392[0] = 0;
  v391[0] = 0;
  string = nullptr;
  out = nullptr;
  object = nullptr;
  v387[0] = 0;
  value[0] = 0;
  v385[0] = 0;
  v384[0] = 0;
  format[0] = 0;
  v382[0] = 0;
  v381[0] = 0;
  v380[0] = 0;
  v379[0] = 0;
  v378[0] = 0;
  v377[0] = 0;
  source[0] = 0;
  right[0] = 0;
  v371[0] = 0;
  v369[0] = 0;
  v367[0] = 0;
  v365[0] = 0;
  v363[0] = 0;
  second[0] = nullptr;
  if ( dword_11890B4 == nullptr )
  {
    __vbaNew2(dword_43047C, &dword_11890B4);
    v4 = dword_11890B4;
  }
  v6 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v4 + 820))(v4);
  v7 = __vbaObjSet(&out, v6);
  v8 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v7 + 64))(
         v7,
         6u,
         (unsigned int)&object);
  __asm { fnclex }
  if ( v8 < 0 )
    __vbaHresultCheckObj(v8, v7, dword_452168, 64);
  v9 = object;
  v10 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 160))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v10 < 0 )
    __vbaHresultCheckObj(v10, v9, dword_4532DC, 160);
  v376 = __vbaR8Str(string);
  source[0] = 5;
  __vbaVarMove(left, source);
  __vbaFreeStr(&string);
  __vbaFreeObjList(2, &out, &object);
  LODWORD(v376) = 40;
  source[0] = 2;
  v11 = __vbaVarDiv(v387, source, left);
  __vbaVarMove(v404, v11);
  v12 = dword_11890B4;
  if ( dword_11890B4 == nullptr )
  {
    __vbaNew2(dword_43047C, &dword_11890B4);
    v12 = dword_11890B4;
  }
  v13 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v12 + 840))(v12);
  v14 = (int *)__vbaObjSet(&out, v13);
  v15 = *v14;
  v362 = v14;
  v16 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v15 + 64))(v14, 6u, (unsigned int)&object);
  __asm { fnclex }
  if ( v16 < 0 )
    __vbaHresultCheckObj(v16, v362, dword_452168, 64);
  v17 = *(_DWORD *)object;
  v361 = object;
  v18 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v17 + 80))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v18 < 0 )
    __vbaHresultCheckObj(v18, v361, dword_4507F0, 80);
  v19 = string;
  string = nullptr;
  __vbaStrMove(second, v19);
  __vbaFreeObjList(2, &out, &object);
  if ( __vbaStrCmp(&off_4586E0, second[0]) == 0 )
  {
    v376 = base;
    source[0] = 5;
    v20 = __vbaVarDiv(v387, source, &unk_11879BC);
    v21 = __vbaR8Var(v20);
    right[0] = 5;
    v374 = sqrt(v21);
    __vbaVarMove(v435, right);
    LODWORD(v376) = 1;
    source[0] = 2;
    LODWORD(v374) = 1;
    right[0] = 2;
    v324 = __vbaVarDiv(v387, &unk_11879BC, &unk_11879CC);
    v22 = __vbaVarDiv(value, &unk_1187330, source);
    v23 = __vbaVarPow(v385, v22, v324);
    v24 = __vbaVarSub(v384, right, v23);
    v25 = __vbaVarDiv(format, v24, &unk_11874F0);
    __vbaVarMove(v409, v25);
    while ( 1 )
    {
      __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
      __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
      LODWORD(v376) = v5;
      source[0] = 3;
      v26 = __vbaVarMul(v387, v404, source);
      __vbaVarMove(v414, v26);
      if ( __vbaVarTstGt(left, v414) != 0 )
        __vbaVarCopy(v414, left);
      LODWORD(v376) = 1;
      source[0] = 2;
      LODWORD(v374) = 2;
      right[0] = 2;
      v27 = __vbaVarDiv(v387, v409, v414);
      v325 = __vbaVarAdd(value, source, v27);
      v28 = __vbaVarDiv(v385, right, &unk_1187330);
      v29 = __vbaVarPow(v384, v28, v325);
      v30 = __vbaVarMul(format, v29, v435);
      __vbaVarMove(v434, v30);
      __vbaFreeVar(value);
      __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
      __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
      if ( __vbaVarTstEq(left, v414) != 0 )
        break;
      ++v5;
    }
    goto LABEL_77;
  }
  if ( __vbaStrCmp((void *)aCo, second[0]) == 0 )
  {
    v376 = base;
    source[0] = 5;
    v31 = __vbaVarDiv(v387, source, &unk_11879BC);
    v32 = __vbaR8Var(v31);
    right[0] = 5;
    v374 = sqrt(v32);
    __vbaVarMove(v435, right);
    v376 = base;
    source[0] = 5;
    v33 = __vbaVarDiv(v387, source, &unk_11879CC);
    v34 = __vbaR8Var(v33);
    right[0] = 5;
    v374 = sqrt(v34);
    __vbaVarMove(v430, right);
    while ( 1 )
    {
      __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
      __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
      LODWORD(v376) = v5;
      source[0] = 3;
      v35 = __vbaVarMul(v387, v404, source);
      __vbaVarMove(v414, v35);
      if ( __vbaVarTstGt(left, v414) != 0 )
        __vbaVarCopy(v414, left);
      v36 = __vbaVarSub(v387, v435, v430);
      v37 = __vbaVarMul(value, v36, v414);
      v38 = __vbaVarDiv(v385, left, v37);
      v39 = __vbaVarAdd(v384, v38, v435);
      __vbaVarMove(v434, v39);
      __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
      __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
      if ( __vbaVarTstEq(left, v414) != 0 )
        break;
      ++v5;
    }
    goto LABEL_77;
  }
  if ( __vbaStrCmp((void *)aEx, second[0]) == 0 )
  {
    v376 = base;
    source[0] = 5;
    v40 = __vbaVarDiv(v387, source, &unk_11879BC);
    v41 = __vbaR8Var(v40);
    right[0] = 5;
    v374 = sqrt(v41);
    __vbaVarMove(v435, right);
    v376 = base;
    source[0] = 5;
    v42 = __vbaVarDiv(v387, source, &unk_11879CC);
    v43 = __vbaR8Var(v42);
    right[0] = 5;
    v374 = sqrt(v43);
    __vbaVarMove(v430, right);
    v44 = __vbaVarDiv(v387, &unk_11879BC, &unk_11879CC);
    v45 = __vbaR8Var(v44);
    source[0] = 5;
    v376 = __FYL2X__(v45, 0.6931471805599453094);
    v46 = __vbaVarDiv(value, left, source);
    __vbaVarMove(v424, v46);
    while ( 1 )
    {
      __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
      __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
      LODWORD(v376) = v5;
      source[0] = 3;
      v47 = __vbaVarMul(v387, v404, source);
      __vbaVarMove(v414, v47);
      if ( __vbaVarTstGt(left, v414) != 0 )
        __vbaVarCopy(v414, left);
      v48 = __vbaVarMul(v387, v414, v424);
      v49 = __vbaR8Var(v48);
      source[0] = 5;
      v50 = v49 * 1.442695040888963407;
      v51 = rint(v50);
      v376 = __FSCALE__(__F2XM1__(v50 - v51) + 1.0, v51);
      v52 = __vbaVarMul(value, source, &unk_11879BC);
      __vbaVarMove(v408, v52);
      v376 = base;
      source[0] = 5;
      v53 = __vbaVarDiv(v387, source, v408);
      v54 = __vbaR8Var(v53);
      right[0] = 5;
      v374 = sqrt(v54);
      __vbaVarMove(v434, right);
      __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
      __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
      if ( __vbaVarTstEq(left, v414) != 0 )
        break;
      ++v5;
    }
    goto LABEL_77;
  }
  if ( __vbaStrCmp(&off_4586F8, second[0]) == 0 )
  {
    v55 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v55 = dword_11890B4;
    }
    v56 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v55 + 820))(v55);
    v57 = (int *)__vbaObjSet(&out, v56);
    v58 = *v57;
    v362 = v57;
    v59 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v58 + 64))(
            v57,
            0xBu,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v59 < 0 )
      __vbaHresultCheckObj(v59, v362, dword_452168, 64);
    v60 = *(_DWORD *)object;
    v361 = object;
    v61 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v60 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v61 < 0 )
      __vbaHresultCheckObj(v61, v361, dword_4532DC, 160);
    v376 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v411, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    v376 = base;
    source[0] = 5;
    v62 = __vbaVarDiv(v387, source, &unk_11879BC);
    v63 = __vbaR8Var(v62);
    right[0] = 5;
    v374 = sqrt(v63);
    __vbaVarMove(v435, right);
    v376 = base;
    source[0] = 5;
    v64 = __vbaVarDiv(v387, source, &unk_11879CC);
    v65 = __vbaR8Var(v64);
    right[0] = 5;
    v374 = sqrt(v65);
    __vbaVarMove(v430, right);
    v376 = 99999.99000000001;
    source[0] = 32773;
    if ( __vbaVarTstEq(source, v411) != 0 )
    {
      while ( 1 )
      {
        __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
        __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
        LODWORD(v376) = v5;
        source[0] = 3;
        v66 = __vbaVarMul(v387, v404, source);
        __vbaVarMove(v414, v66);
        if ( __vbaVarTstGt(left, v414) != 0 )
          __vbaVarCopy(v414, left);
        v67 = __vbaVarSub(v387, v435, v430);
        v68 = __vbaVarMul(value, v67, v414);
        v69 = __vbaVarDiv(v385, left, v68);
        v70 = __vbaVarAdd(v384, v69, v435);
        __vbaVarMove(v434, v70);
        __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
        __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
        if ( __vbaVarTstEq(left, v414) != 0 )
          break;
        ++v5;
      }
    }
    else
    {
      LODWORD(v376) = 1;
      source[0] = 2;
      v71 = __vbaVarAdd(v387, v411, source);
      __vbaVarMove(v409, v71);
      LODWORD(v376) = 4;
      source[0] = 2;
      v72 = __vbaVarMul(v387, &unk_11879CC, source);
      v73 = __vbaVarDiv(value, &unk_11879BC, v72);
      v74 = __vbaR8Var(v73);
      right[0] = 5;
      v374 = -sqrt(v74);
      __vbaVarMove(v433, right);
      LODWORD(v376) = 1;
      source[0] = 2;
      v75 = __vbaVarSub(v387, v411, source);
      __vbaVarMove(v422, v75);
      LODWORD(v376) = 2;
      source[0] = 2;
      LODWORD(v374) = 4;
      right[0] = 2;
      v332 = __vbaVarPow(value, source, v433);
      v76 = __vbaVarMul(v385, v409, right);
      v77 = __vbaVarMul(v384, v422, v76);
      v78 = __vbaVarSub(format, v77, v332);
      v79 = __vbaR8Var(v78);
      v371[0] = 5;
      v372 = sqrt(v79);
      LODWORD(v370) = 2;
      v369[0] = 2;
      v80 = __vbaVarNeg(v387, v433);
      v333 = __vbaVarAdd(v382, v371, v80);
      v81 = __vbaVarMul(v381, v409, v369);
      v82 = __vbaVarDiv(v380, v81, v333);
      v83 = __vbaR8Var(v82);
      v367[0] = 5;
      v368 = __FYL2X__(v83, 0.6931471805599453094);
      v84 = __vbaVarDiv(v379, left, v367);
      __vbaVarMove(v424, v84);
      __vbaFreeVar(v382);
      while ( 1 )
      {
        __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
        __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
        LODWORD(v376) = v5;
        source[0] = 3;
        v85 = __vbaVarMul(v387, v404, source);
        __vbaVarMove(v414, v85);
        if ( __vbaVarTstGt(left, v414) != 0 )
          __vbaVarCopy(v414, left);
        LODWORD(v376) = 4;
        source[0] = 2;
        LODWORD(v374) = 1;
        right[0] = 2;
        v86 = __vbaVarMul(v385, v414, v424);
        v87 = __vbaR8Var(v86);
        v371[0] = 5;
        LODWORD(v370) = 1;
        v369[0] = 2;
        v88 = v87 * 1.442695040888963407;
        v89 = rint(v88);
        v372 = __FSCALE__(__F2XM1__(v88 - v89) + 1.0, v89);
        v90 = __vbaVarNeg(v382, v424);
        v91 = __vbaVarMul(v381, v414, v90);
        v92 = __vbaR8Var(v91);
        v367[0] = 5;
        LODWORD(v366) = 2;
        v365[0] = 2;
        v93 = v92 * 1.442695040888963407;
        v94 = rint(v93);
        v368 = __FSCALE__(__F2XM1__(v93 - v94) + 1.0, v94);
        v334 = __vbaVarDiv(v387, source, &unk_11879BC);
        v95 = __vbaVarAdd(value, v411, right);
        v326 = __vbaVarMul(v384, v371, v95);
        v96 = __vbaVarSub(format, v411, v369);
        v97 = __vbaVarMul(v380, v367, v96);
        v98 = __vbaVarAdd(v379, v97, v326);
        v99 = __vbaVarPow(v378, v365, v98);
        v100 = __vbaVarMul(v377, v99, v334);
        __vbaVarMove(v408, v100);
        __vbaFreeVarList(2, value, v379);
        v376 = base;
        source[0] = 5;
        v101 = __vbaVarDiv(v387, source, v408);
        v102 = __vbaR8Var(v101);
        right[0] = 5;
        v374 = sqrt(v102);
        __vbaVarMove(v434, right);
        __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
        __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
        if ( __vbaVarTstEq(left, v414) != 0 )
          break;
        ++v5;
      }
    }
    goto LABEL_77;
  }
  if ( __vbaStrCmp(&off_458704, second[0]) != 0 )
  {
    if ( __vbaStrCmp(&off_45857C, second[0]) == 0 )
    {
      v136 = dword_11890B4;
      if ( dword_11890B4 == nullptr )
      {
        __vbaNew2(dword_43047C, &dword_11890B4);
        v136 = dword_11890B4;
      }
      v137 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v136 + 820))(v136);
      v138 = (int *)__vbaObjSet(&out, v137);
      v139 = *v138;
      v362 = v138;
      v140 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v139 + 64))(
               v138,
               0xBu,
               (unsigned int)&object);
      __asm { fnclex }
      if ( v140 < 0 )
        __vbaHresultCheckObj(v140, v362, dword_452168, 64);
      v141 = *(_DWORD *)object;
      v361 = object;
      v142 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v141 + 160))(object, (unsigned int)&string);
      __asm { fnclex }
      if ( v142 < 0 )
        __vbaHresultCheckObj(v142, v361, dword_4532DC, 160);
      v143 = __vbaR8Str(string);
      if ( dword_1187000 != 0 )
        v144 = adj_fdiv_m64(v143, 180.0);
      else
        v144 = v143 / 180.0;
      source[0] = 5;
      v376 = v144 * base;
      __vbaVarMove(v394, source);
      __vbaFreeStr(&string);
      __vbaFreeObjList(2, &out, &object);
      v376 = base;
      source[0] = 5;
      v145 = __vbaVarMul(value, &unk_11879BC, source);
      v146 = sqrt(__vbaR8Var(v145));
      right[0] = 5;
      v374 = v146 + v146;
      v147 = __vbaR8Var(v394);
      if ( dword_1187000 != 0 )
        adj_fptan(v351, v352);
      else
        v147 = tan(v147);
      v368 = base;
      v371[0] = 5;
      v367[0] = 5;
      LODWORD(v370) = 2;
      v369[0] = 2;
      v372 = v147;
      v337 = __vbaVarSub(v387, &unk_11879BC, &unk_11879CC);
      v148 = __vbaVarMul(v385, left, right);
      v149 = __vbaVarMul(v384, v371, v148);
      v338 = __vbaVarSub(format, v149, v337);
      v150 = __vbaVarPow(v382, v369, left);
      v151 = __vbaVarMul(v381, v150, v367);
      v152 = __vbaVarDiv(v380, v151, v338);
      v153 = sqrt(__vbaR8Var(v152));
      v365[0] = 5;
      if ( dword_1187000 != 0 )
        v154 = adj_fpatan(v153, 1.0);
      else
        v154 = atan2(v153, 1.0);
      v366 = v154;
      __vbaVarMove(v432, v365);
      v376 = base;
      source[0] = 5;
      v155 = __vbaVarDiv(v387, source, &unk_11879BC);
      v156 = __vbaR8Var(v155);
      right[0] = 5;
      v374 = sqrt(v156);
      __vbaVarMove(v435, right);
      while ( 1 )
      {
        __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0);
        __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
        LODWORD(v376) = v5;
        source[0] = 3;
        v157 = __vbaVarMul(v387, v404, source);
        __vbaVarMove(v414, v157);
        if ( __vbaVarTstGt(left, v414) != 0 )
          __vbaVarCopy(v414, left);
        v331 = 2.0;
        LODWORD(v376) = 2;
        source[0] = 2;
        v158 = __vbaR8Var(v432);
        if ( dword_1187000 != 0 )
          adj_fptan(0, 0x40000000);
        else
          v158 = tan(v158);
        v374 = __vbaPowerR8(v158, v331);
        right[0] = 5;
        LODWORD(v372) = 2;
        v371[0] = 2;
        v159 = __vbaR8Var(v394);
        if ( dword_1187000 != 0 )
          adj_fptan(v351, v352);
        else
          v159 = tan(v159);
        v369[0] = 5;
        v370 = v159;
        v160 = __vbaVarPow(v387, source, v414);
        v339 = __vbaVarMul(value, right, v160);
        v161 = __vbaVarMul(v385, v414, v371);
        v162 = __vbaVarMul(v384, v369, v161);
        v163 = __vbaVarAdd(format, v162, v435);
        v164 = __vbaVarMul(v382, v163, v435);
        v165 = __vbaVarAdd(v381, v164, v339);
        v166 = __vbaR8Var(v165);
        v367[0] = 5;
        v368 = sqrt(v166);
        __vbaVarMove(v434, v367);
        __vbaFreeVarList(2, format, v381);
        __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
        __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
        if ( __vbaVarTstEq(left, v414) != 0 )
          break;
        ++v5;
      }
      goto LABEL_77;
    }
    if ( __vbaStrCmp((void *)aPa, second[0]) == 0 )
    {
      while ( 1 )
      {
        __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
        __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
        LODWORD(v376) = v5;
        source[0] = 3;
        v167 = __vbaVarMul(v387, v404, source);
        __vbaVarMove(v414, v167);
        if ( __vbaVarTstGt(left, v414) != 0 )
          __vbaVarCopy(v414, left);
        v168 = __vbaVarSub(v387, &unk_11879BC, &unk_11879CC);
        v169 = __vbaVarMul(value, v414, v168);
        v170 = __vbaVarDiv(v385, left, v169);
        v171 = __vbaVarAdd(v384, v170, &unk_11879BC);
        __vbaVarMove(v408, v171);
        v376 = base;
        source[0] = 5;
        v172 = __vbaVarDiv(v387, source, v408);
        v173 = __vbaR8Var(v172);
        right[0] = 5;
        v374 = sqrt(v173);
        __vbaVarMove(v434, right);
        __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
        __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
        if ( __vbaVarTstEq(left, v414) != 0 )
          break;
        ++v5;
      }
      goto LABEL_77;
    }
    if ( __vbaStrCmp(&off_458394, second[0]) != 0 )
    {
      if ( __vbaStrCmp(&off_4583A0, second[0]) != 0 )
      {
        if ( __vbaStrCmp(&off_4583AC, second[0]) == 0 )
        {
          v269 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v269 = dword_11890B4;
          }
          v270 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v269 + 820))(v269);
          v271 = (int *)__vbaObjSet(&out, v270);
          v272 = *v271;
          v362 = v271;
          v273 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v272 + 64))(
                   v271,
                   7u,
                   (unsigned int)&object);
          __asm { fnclex }
          if ( v273 < 0 )
            __vbaHresultCheckObj(v273, v362, dword_452168, 64);
          v274 = *(_DWORD *)object;
          v361 = object;
          v275 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v274 + 160))(object, (unsigned int)&string);
          __asm { fnclex }
          if ( v275 < 0 )
            __vbaHresultCheckObj(v275, v361, dword_4532DC, 160);
          v376 = __vbaR8Str(string);
          source[0] = 5;
          __vbaVarMove(v420, source);
          __vbaFreeStr(&string);
          __vbaFreeObjList(2, &out, &object);
          v376 = base;
          source[0] = 5;
          v276 = __vbaVarDiv(v387, source, &unk_11879BC);
          v277 = __vbaR8Var(v276);
          right[0] = 5;
          v374 = sqrt(v277);
          __vbaVarMove(v435, right);
          v376 = base + base;
          source[0] = 5;
          v278 = __vbaVarMul(v387, v420, source);
          v279 = __vbaVarDiv(value, v278, &unk_1187024);
          __vbaVarMove(v406, v279);
          v374 = base;
          right[0] = 5;
          LODWORD(v376) = 2;
          source[0] = 2;
          v280 = __vbaVarPow(v387, source, v406);
          v281 = __vbaVarMul(value, v280, right);
          __vbaVarMove(v431, v281);
          LODWORD(v372) = L"0.00";
          v371[0] = 8;
          __vbaVarDup(format, v371);
          LODWORD(v376) = 100;
          LODWORD(v374) = 100;
          source[0] = 2;
          right[0] = 2;
          v282 = __vbaVarMul(v387, source, v431);
          v283 = __vbaVarInt(value, v282);
          v284 = __vbaVarDiv(v385, right, v283);
          __vbaVarMove(v384, v284);
          rtcVarFromFormatVar(v382, v384, format, 1, 1);
          v370 = __vbaR8ErrVar(v382);
          v369[0] = 5;
          __vbaVarMove(v431, v369);
          __vbaFreeVarList(4, v384, format, v382, v382);
          v376 = base;
          source[0] = 5;
          v285 = __vbaVarDiv(v387, source, v431);
          v286 = __vbaR8Var(v285);
          right[0] = 5;
          v374 = sqrt(v286);
          __vbaVarMove(v406, right);
          LODWORD(v376) = 2;
          source[0] = 2;
          LODWORD(v374) = 2;
          right[0] = 2;
          v347 = __vbaVarPow(v387, source, v406);
          v287 = __vbaVarPow(value, right, v435);
          v288 = __vbaVarSub(v385, v287, v347);
          v289 = __vbaR8Var(v288);
          v371[0] = 5;
          v372 = sqrt(v289);
          v290 = __vbaVarAdd(v384, v371, v406);
          v291 = __vbaVarDiv(format, v435, v290);
          v292 = __vbaR8Var(v291);
          v369[0] = 5;
          LODWORD(v368) = 2;
          v367[0] = 2;
          LODWORD(v366) = 2;
          v365[0] = 2;
          v370 = __FYL2X__(v292, 0.6931471805599453094);
          v348 = __vbaVarPow(v381, v367, v406);
          v293 = __vbaVarPow(v380, v365, v435);
          v294 = __vbaVarSub(v379, v293, v348);
          v295 = __vbaR8Var(v294);
          v363[0] = 5;
          v364 = sqrt(v295);
          v296 = __vbaVarMul(v382, v369, v406);
          v297 = __vbaVarSub(v378, v363, v296);
          __vbaVarMove(v395, v297);
          __vbaFreeVar(v384);
          while ( 1 )
          {
            __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
            __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
            LODWORD(v376) = v5;
            source[0] = 3;
            v298 = __vbaVarMul(v387, v404, source);
            __vbaVarMove(v414, v298);
            if ( __vbaVarTstGt(left, v414) != 0 )
              __vbaVarCopy(v414, left);
            __vbaVarCopy(v407, &unk_11879BC);
            __vbaVarCopy(v400, v431);
            do
            {
              LODWORD(v376) = 2;
              source[0] = 2;
              v299 = __vbaVarAdd(v387, v400, v407);
              v300 = __vbaVarDiv(value, source, v299);
              __vbaVarMove(v408, v300);
              __vbaFreeVar(v387);
              v376 = base;
              source[0] = 5;
              v301 = __vbaVarDiv(v387, source, v408);
              v302 = __vbaR8Var(v301);
              right[0] = 5;
              v374 = sqrt(v302);
              __vbaVarMove(v430, right);
              LODWORD(v376) = 2;
              source[0] = 2;
              LODWORD(v374) = 2;
              right[0] = 2;
              v349 = __vbaVarPow(v387, source, v406);
              v303 = __vbaVarPow(value, right, v430);
              v304 = __vbaVarSub(v385, v303, v349);
              v305 = __vbaR8Var(v304);
              v371[0] = 5;
              v372 = sqrt(v305);
              v306 = __vbaVarAdd(v384, v371, v406);
              v307 = __vbaVarDiv(format, v430, v306);
              v308 = __vbaR8Var(v307);
              v369[0] = 5;
              LODWORD(v368) = 2;
              v367[0] = 2;
              LODWORD(v366) = 2;
              v365[0] = 2;
              v370 = __FYL2X__(v308, 0.6931471805599453094);
              v350 = __vbaVarPow(v381, v367, v406);
              v309 = __vbaVarPow(v380, v365, v430);
              v310 = __vbaVarSub(v379, v309, v350);
              v311 = __vbaR8Var(v310);
              v363[0] = 5;
              v364 = sqrt(v311);
              v312 = __vbaVarMul(v382, v369, v406);
              v313 = __vbaVarSub(v378, v363, v312);
              __vbaVarMove(v392, v313);
              __vbaFreeVar(v384);
              v314 = __vbaVarSub(v387, v392, v395);
              v376 = __vbaR8ErrVar(v314);
              source[0] = 32773;
              v315 = __vbaVarTstLt(v414, source);
              v316 = v407;
              if ( v315 == 0 )
                v316 = v400;
              __vbaVarCopy(v316, v408);
              v376 = 0.00001;
              source[0] = 32773;
              v317 = __vbaVarSub(v387, v400, v407);
              v318 = __vbaVarAbs(value, v317);
            }
            while ( __vbaVarTstLt(source, v318) == 0 );
            v376 = base;
            source[0] = 5;
            v319 = __vbaVarDiv(v387, source, v408);
            v320 = __vbaR8Var(v319);
            right[0] = 5;
            v374 = sqrt(v320);
            __vbaVarMove(v434, right);
            LODWORD(v376) = 0;
            source[0] = 32770;
            if ( __vbaVarTstEq(source, v414) != 0 )
            {
              __vbaVarCopy(v434, v435);
            }
            else if ( __vbaVarTstEq(left, v414) != 0 )
            {
              v376 = base;
              source[0] = 5;
              v321 = __vbaVarDiv(v387, source, v408);
              v322 = __vbaR8Var(v321);
              right[0] = 5;
              v374 = sqrt(v322);
              __vbaVarMove(v434, right);
            }
            __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
            __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
            if ( __vbaVarTstEq(left, v414) != 0 )
              break;
            ++v5;
          }
        }
      }
      else
      {
        v213 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v213 = dword_11890B4;
        }
        v214 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v213 + 820))(v213);
        v215 = (int *)__vbaObjSet(&out, v214);
        v216 = *v215;
        v362 = v215;
        v217 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v216 + 64))(
                 v215,
                 7u,
                 (unsigned int)&object);
        __asm { fnclex }
        if ( v217 < 0 )
          __vbaHresultCheckObj(v217, v362, dword_452168, 64);
        v218 = *(_DWORD *)object;
        v361 = object;
        v219 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v218 + 160))(object, (unsigned int)&string);
        __asm { fnclex }
        if ( v219 < 0 )
          __vbaHresultCheckObj(v219, v361, dword_4532DC, 160);
        v376 = __vbaR8Str(string);
        source[0] = 5;
        __vbaVarMove(v420, source);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &out, &object);
        v220 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v220 = dword_11890B4;
        }
        v221 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v220 + 820))(v220);
        v222 = (int *)__vbaObjSet(&out, v221);
        v223 = *v222;
        v362 = v222;
        v224 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v223 + 64))(
                 v222,
                 0xBu,
                 (unsigned int)&object);
        __asm { fnclex }
        if ( v224 < 0 )
          __vbaHresultCheckObj(v224, v362, dword_452168, 64);
        v225 = *(_DWORD *)object;
        v361 = object;
        v226 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v225 + 160))(object, (unsigned int)&string);
        __asm { fnclex }
        if ( v226 < 0 )
          __vbaHresultCheckObj(v226, v361, dword_4532DC, 160);
        v376 = __vbaR8Str(string);
        source[0] = 5;
        __vbaVarMove(v411, source);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &out, &object, v351, v352, v353);
        v376 = base * 4.0;
        source[0] = 5;
        v227 = __vbaVarMul(v387, v420, source);
        v228 = __vbaVarDiv(value, &unk_1187024, v227);
        __vbaVarMove(&unk_11874A8, v228);
        LODWORD(v376) = 4;
        source[0] = 2;
        v229 = __vbaVarDiv(v387, &unk_11874A8, source);
        v230 = __vbaVarMul(value, v411, v229);
        __vbaVarMove(v391, v230);
        v376 = base;
        source[0] = 5;
        v231 = __vbaVarDiv(v387, source, &unk_11879BC);
        v232 = __vbaR8Var(v231);
        right[0] = 5;
        v374 = sqrt(v232);
        __vbaVarMove(v435, right);
        LODWORD(v376) = 2;
        source[0] = 2;
        LODWORD(v374) = 2;
        right[0] = 2;
        v344 = __vbaVarPow(v387, source, v391);
        v233 = __vbaVarPow(value, right, v435);
        v234 = __vbaVarSub(v385, v233, v344);
        v235 = __vbaR8Var(v234);
        v371[0] = 5;
        v372 = sqrt(v235);
        v236 = __vbaVarSub(v384, v371, v391);
        __vbaVarMove(v399, v236);
        LODWORD(v376) = 1;
        source[0] = 2;
        v237 = __vbaVarMul(v387, &unk_11874A8, v399);
        v238 = __vbaVarDiv(value, v237, source);
        v239 = __vbaR8Var(v238);
        right[0] = 5;
        v374 = __FYL2X__(v239, 0.6931471805599453094);
        v240 = __vbaVarDiv(v385, &unk_11874A8, right);
        __vbaVarMove(v417, v240);
        while ( 1 )
        {
          __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0);
          __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
          LODWORD(v376) = v5;
          source[0] = 3;
          v241 = __vbaVarMul(v387, v404, source);
          __vbaVarMove(v414, v241);
          if ( __vbaVarTstGt(left, v414) != 0 )
            __vbaVarCopy(v414, left);
          __vbaVarCopy(v423, v414);
          __vbaVarCopy(v421, v417);
          do
          {
            LODWORD(v376) = 2;
            source[0] = 2;
            v242 = __vbaVarAdd(v387, v421, v423);
            v243 = __vbaVarDiv(value, source, v242);
            __vbaVarMove(v412, v243);
            __vbaFreeVar(v387);
            v244 = __vbaVarMul(value, v412, &unk_11874A8);
            v245 = __vbaR8Var(v244);
            source[0] = 5;
            v246 = v245 * 1.442695040888963407;
            v247 = rint(v246);
            v376 = __FSCALE__(__F2XM1__(v246 - v247) + 1.0, v247);
            v345 = __vbaVarAdd(v387, v412, v399);
            v248 = __vbaVarMul(v385, source, v399);
            v249 = __vbaVarSub(v384, v248, v345);
            v250 = __vbaVarSub(format, v414, v249);
            __vbaVarMove(v396, v250);
            __vbaFreeVar(v387);
            LODWORD(v376) = 0;
            source[0] = 32770;
            v251 = __vbaVarTstLt(source, v396);
            v252 = v423;
            if ( v251 == 0 )
              v252 = v421;
            __vbaVarCopy(v252, v412);
            v376 = __vbaPowerR8(10.0, -6.0);
            source[0] = 32773;
            v253 = __vbaVarAbs(v387, v396);
          }
          while ( __vbaVarTstLt(source, v253) == 0 );
          LODWORD(v376) = 2;
          source[0] = 2;
          v254 = __vbaVarMul(v385, v412, &unk_11874A8);
          v255 = __vbaR8Var(v254);
          right[0] = 5;
          LODWORD(v372) = 2;
          v371[0] = 2;
          v256 = v255 * 1.442695040888963407;
          LODWORD(v370) = 2;
          v369[0] = 2;
          v257 = rint(v256);
          v374 = __FSCALE__(__F2XM1__(v256 - v257) + 1.0, v257);
          v258 = __vbaVarMul(v382, &unk_11874A8, v369);
          v259 = __vbaVarMul(v381, v412, v258);
          v260 = __vbaR8Var(v259);
          v367[0] = 5;
          v261 = v260 * 1.442695040888963407;
          v262 = rint(v261);
          v368 = __FSCALE__(__F2XM1__(v261 - v262) + 1.0, v262);
          v263 = __vbaVarMul(v387, v391, source);
          v264 = __vbaVarMul(value, v399, v263);
          v346 = __vbaVarMul(v384, right, v264);
          v265 = __vbaVarPow(format, v371, v399);
          v266 = __vbaVarMul(v380, v367, v265);
          v267 = __vbaVarSub(v379, v266, v346);
          v268 = __vbaR8Var(v267);
          v365[0] = 5;
          v366 = sqrt(v268);
          __vbaVarMove(v430, v365);
          __vbaVarCopy(v434, v430);
          __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
          __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
          if ( __vbaVarTstEq(left, v414) != 0 )
            break;
          ++v5;
        }
      }
      goto LABEL_77;
    }
    v174 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v174 = dword_11890B4;
    }
    v175 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v174 + 820))(v174);
    v176 = (int *)__vbaObjSet(&out, v175);
    v177 = *v176;
    v362 = v176;
    v178 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v177 + 64))(
             v176,
             0xBu,
             (unsigned int)&object);
    __asm { fnclex }
    if ( v178 < 0 )
      __vbaHresultCheckObj(v178, v362, dword_452168, 64);
    v179 = *(_DWORD *)object;
    v361 = object;
    v180 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v179 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v180 < 0 )
      __vbaHresultCheckObj(v180, v361, dword_4532DC, 160);
    v376 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v416, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    v376 = base;
    source[0] = 5;
    v181 = __vbaVarDiv(v387, source, &unk_11879BC);
    v182 = __vbaR8Var(v181);
    right[0] = 5;
    v374 = sqrt(v182);
    __vbaVarMove(v435, right);
    v376 = base;
    source[0] = 5;
    v183 = __vbaVarDiv(v387, source, &unk_11879CC);
    v184 = __vbaR8Var(v183);
    right[0] = 5;
    v374 = sqrt(v184);
    __vbaVarMove(v430, right);
    LODWORD(v376) = 2;
    source[0] = 2;
    LODWORD(v374) = 2;
    right[0] = 2;
    v185 = __vbaVarSub(v387, v435, v430);
    v340 = __vbaVarPow(value, source, v185);
    v186 = __vbaVarPow(v385, right, left);
    v187 = __vbaVarAdd(v384, v186, v340);
    v188 = sqrt(__vbaR8Var(v187));
    v371[0] = 5;
    if ( dword_1187000 != 0 )
      v189 = adj_fdiv_m64(v188, 2.0);
    else
      v189 = v188 / 2.0;
    v372 = v189;
    __vbaVarMove(v413, v371);
    __vbaFreeVar(v384);
    LODWORD(v376) = 2;
    source[0] = 2;
    LODWORD(v374) = 2;
    right[0] = 2;
    v341 = __vbaVarPow(v387, source, v416);
    v190 = __vbaVarPow(value, right, v413);
    v191 = __vbaVarSub(v385, v190, v341);
    v192 = __vbaR8Var(v191);
    v371[0] = 5;
    v372 = sqrt(v192);
    __vbaVarMove(v410, v371);
    LODWORD(v376) = 2;
    source[0] = 2;
    v342 = __vbaVarSub(v387, v435, v430);
    v193 = __vbaVarMul(value, v413, source);
    v194 = __vbaVarDiv(v385, v193, v342);
    v195 = __vbaVarMul(v384, v410, v194);
    __vbaVarMove(v402, v195);
    LODWORD(v376) = 2;
    source[0] = 2;
    v196 = __vbaVarMul(v387, v413, source);
    v197 = __vbaVarDiv(value, v196, left);
    v198 = __vbaVarMul(v385, v410, v197);
    __vbaVarMove(v397, v198);
    LODWORD(v376) = 2;
    source[0] = 2;
    v199 = __vbaVarDiv(v387, source, left);
    v200 = __vbaVarSub(value, v402, v199);
    __vbaVarMove(v395, v200);
    LODWORD(v376) = 2;
    source[0] = 2;
    v201 = __vbaVarAdd(v387, v430, v435);
    v202 = __vbaVarDiv(value, source, v201);
    v203 = __vbaVarAdd(v385, v397, v202);
    __vbaVarMove(v393, v203);
    __vbaFreeVar(v387);
    while ( 1 )
    {
      __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v5, 0, v351, v352, v353);
      __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v5, 0);
      LODWORD(v376) = v5;
      source[0] = 3;
      v204 = __vbaVarMul(v387, v404, source);
      __vbaVarMove(v414, v204);
      if ( __vbaVarTstGt(left, v414) != 0 )
        __vbaVarCopy(v414, left);
      LODWORD(v376) = 2;
      source[0] = 2;
      LODWORD(v374) = 2;
      right[0] = 2;
      v343 = __vbaVarPow(v387, source, v416);
      v205 = __vbaVarSub(value, v395, v414);
      v206 = __vbaVarPow(v385, right, v205);
      v207 = __vbaVarSub(v384, v206, v343);
      v208 = __vbaR8Var(v207);
      v371[0] = 5;
      v372 = sqrt(v208);
      v209 = __vbaVarSub(format, v371, v393);
      __vbaVarMove(v434, v209);
      v374 = base;
      right[0] = 5;
      LODWORD(v376) = 2;
      source[0] = 2;
      v210 = __vbaVarPow(v387, source, v434);
      v211 = __vbaVarMul(value, v210, right);
      __vbaVarMove(v408, v211);
      LODWORD(v376) = 0;
      source[0] = 32770;
      if ( __vbaVarTstEq(source, v414) != 0 )
      {
        v212 = v435;
      }
      else
      {
        if ( __vbaVarTstEq(left, v414) == 0 )
          goto LABEL_128;
        v212 = v430;
      }
      __vbaVarCopy(v434, v212);
LABEL_128:
      __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v5 - *((_DWORD *)dword_1188638 + 5))), v414);
      __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v5 - *((_DWORD *)dword_118863C + 5))), v434);
      if ( __vbaVarTstEq(left, v414) != 0 )
        goto LABEL_77;
      ++v5;
    }
  }
  LODWORD(v376) = 0;
  source[0] = 2;
  __vbaVarMove(v414, source);
  LODWORD(v376) = 2;
  source[0] = 2;
  v103 = source;
  for ( i = v428; ; i = v414 )
  {
    __vbaVarMove(i, v103);
    v105 = v405;
    __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v405, 0, v351, v352, v353);
    __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v105, 0);
    if ( __vbaVarTstGt(left, v414) != 0 )
    {
      v106 = __vbaVarSub(v387, v404, v414);
      v107 = __vbaVarSub(value, v106, left);
      __vbaVarMove(v396, v107);
      __vbaVarCopy(v414, left);
    }
    v359 = __vbaI4Var(&unk_118868C);
    for ( j = __vbaI4Var(v428); j <= v359; ++j )
    {
      if ( __vbaVarTstGt(v414, (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (j - *((_DWORD *)dword_1188644 + 5)))) != 0 )
      {
        LODWORD(v376) = j - 1;
        source[0] = 3;
        __vbaVarMove(v428, source);
        v109 = *((_DWORD *)dword_1188648 + 3);
        v357 = j - *((_DWORD *)dword_1188648 + 5);
        v356 = v109;
        v355 = j - *((_DWORD *)dword_1188644 + 5);
        v354 = *((_DWORD *)dword_1188644 + 3);
        v335 = (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (j - *((_DWORD *)dword_1188648 + 5) - 1));
        v327 = __vbaVarSub(
                 v387,
                 (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (j - *((_DWORD *)dword_1188644 + 5) - 1)),
                 v414);
        v110 = __vbaVarSub(value, (void *)(16 * v357 + v356 - 16), (void *)(v356 + 16 * v357));
        v328 = __vbaVarMul(v385, v110, v327);
        v111 = __vbaVarSub(v384, (void *)(16 * v355 + v354 - 16), (void *)(v354 + 16 * v355));
        v112 = __vbaVarDiv(format, v111, v328);
        v113 = __vbaVarAdd(v382, v112, v335);
        __vbaVarMove(v434, v113);
        break;
      }
    }
    if ( __vbaVarTstEq(left, v414) != 0 )
    {
      if ( __vbaVarTstLe(&unk_11886A8, &unk_118868C) != 0 )
      {
        v376 = base;
        source[0] = 5;
        v114 = __vbaVarDiv(v387, source, &unk_11879CC);
        v115 = __vbaR8Var(v114);
        right[0] = 5;
        v374 = sqrt(v115);
        __vbaVarMove(v434, right);
      }
      else
      {
        v116 = __vbaI4Var(&unk_11886A8);
        __vbaVarCopy(v434, (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (v116 - *((_DWORD *)dword_1188648 + 5))));
      }
    }
    v117 = v405;
    __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v405 - *((_DWORD *)dword_1188638 + 5))), v414);
    __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v117 - *((_DWORD *)dword_118863C + 5))), v434);
    if ( __vbaVarTstEq(left, v414) != 0 )
      break;
    v405 = v117 + 1;
    LODWORD(v376) = v117 + 1;
    source[0] = 3;
    v103 = __vbaVarMul(v387, v404, source);
  }
  if ( __vbaVarTstGt(&unk_11886A8, &unk_118868C) != 0 )
  {
    v118 = v117 + 1;
    v405 = v118;
    __vbaVarCopy(v428, &unk_11886A8);
    v119 = __vbaVarSub(v387, v396, v414);
    __vbaVarMove(v414, v119);
    while ( 1 )
    {
      __vbaRedimPreserve(0x880u, 0x10u, &dword_1188638, 0xCu, 1u, v118, 0);
      __vbaRedimPreserve(0x880u, 0x10u, &dword_118863C, 0xCu, 1u, v118, 0);
      v120 = __vbaI4Var(&unk_118868C);
      if ( __vbaVarTstLt((void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (v120 - *((_DWORD *)dword_1188644 + 5))), v414) != 0 )
      {
        LODWORD(v376) = 1;
        source[0] = 2;
        v121 = __vbaVarSub(v387, source, v428);
        __vbaVarMove(v428, v121);
        v122 = __vbaI4Var(&unk_118868C);
        __vbaVarCopy(v414, (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (v122 - *((_DWORD *)dword_1188644 + 5))));
      }
      v358 = __vbaI4Var(&unk_118868C);
      LODWORD(v376) = 1;
      source[0] = 2;
      v123 = __vbaVarSub(v387, source, v428);
      for ( k = __vbaI4Var(v123); k <= v358; ++k )
      {
        if ( __vbaVarTstLt(v414, (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (k - *((_DWORD *)dword_1188644 + 5)))) != 0 )
        {
          LODWORD(v376) = k - 1;
          source[0] = 3;
          __vbaVarMove(v428, source);
          v125 = *((_DWORD *)dword_1188648 + 3);
          v357 = k - *((_DWORD *)dword_1188648 + 5);
          v356 = v125;
          v355 = k - *((_DWORD *)dword_1188644 + 5);
          v354 = *((_DWORD *)dword_1188644 + 3);
          v336 = (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (k - *((_DWORD *)dword_1188648 + 5) - 1));
          v329 = __vbaVarSub(
                   v387,
                   (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (k - *((_DWORD *)dword_1188644 + 5) - 1)),
                   v414);
          v126 = __vbaVarSub(value, (void *)(16 * v357 + v356 - 16), (void *)(v356 + 16 * v357));
          v330 = __vbaVarMul(v385, v126, v329);
          v127 = __vbaVarSub(v384, (void *)(16 * v355 + v354 - 16), (void *)(v354 + 16 * v355));
          v128 = __vbaVarDiv(format, v127, v330);
          v129 = __vbaVarAdd(v382, v128, v336);
          __vbaVarMove(v434, v129);
          break;
        }
      }
      v130 = __vbaI4Var(&unk_118868C);
      if ( __vbaVarTstEq((void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (v130 - *((_DWORD *)dword_1188644 + 5))), v414) != 0 )
      {
        v376 = base;
        source[0] = 5;
        v131 = __vbaVarDiv(v387, source, &unk_11879CC);
        v132 = __vbaR8Var(v131);
        right[0] = 5;
        v374 = sqrt(v132);
        __vbaVarMove(v434, right);
      }
      v133 = v405;
      __vbaVarCopy((void *)(*((_DWORD *)dword_1188638 + 3) + 16 * (v405 - *((_DWORD *)dword_1188638 + 5))), v414);
      __vbaVarCopy((void *)(*((_DWORD *)dword_118863C + 3) + 16 * (v133 - *((_DWORD *)dword_118863C + 5))), v434);
      v134 = __vbaI4Var(&unk_118868C);
      if ( __vbaVarTstEq((void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (v134 - *((_DWORD *)dword_1188644 + 5))), v414) != 0 )
        break;
      v118 = v133 + 1;
      v405 = v118;
      v135 = __vbaVarSub(v387, v404, v414);
      __vbaVarMove(v414, v135);
    }
  }
  LOWORD(v5) = v405;
LABEL_77:
  *(_WORD *)(raw_slot_0 + 516) = v5;
  __vbaFreeStr(second);
  __vbaFreeVar(v435);
  __vbaFreeVar(v434);
  __vbaFreeVar(v433);
  __vbaFreeVar(v432);
  __vbaFreeVar(v431);
  __vbaFreeVar(v430);
  __vbaFreeVar(v429);
  __vbaFreeVar(v428);
  __vbaFreeVar(v427);
  __vbaFreeVar(v426);
  __vbaFreeVar(v425);
  __vbaFreeVar(v424);
  __vbaFreeVar(v423);
  __vbaFreeVar(v422);
  __vbaFreeVar(v421);
  __vbaFreeVar(v420);
  __vbaFreeVar(v419);
  __vbaFreeVar(v418);
  __vbaFreeVar(v417);
  __vbaFreeVar(v416);
  __vbaFreeVar(left);
  __vbaFreeVar(v414);
  __vbaFreeVar(v413);
  __vbaFreeVar(v412);
  __vbaFreeVar(v411);
  __vbaFreeVar(v410);
  __vbaFreeVar(v409);
  __vbaFreeVar(v408);
  __vbaFreeVar(v407);
  __vbaFreeVar(v406);
  __vbaFreeVar(v404);
  __vbaFreeVar(v403);
  __vbaFreeVar(v402);
  __vbaFreeVar(v401);
  __vbaFreeVar(v400);
  __vbaFreeVar(v399);
  __vbaFreeVar(v398);
  __vbaFreeVar(v397);
  __vbaFreeVar(v396);
  __vbaFreeVar(v395);
  __vbaFreeVar(v394);
  __vbaFreeVar(v393);
  __vbaFreeVar(v392);
  __vbaFreeVar(v391);
  return result;
}

