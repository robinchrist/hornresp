int __stdcall sub_10EECE0(
        unsigned int raw_slot_0,
        unsigned int raw_slot_1,
        unsigned int raw_slot_2,
        unsigned int raw_slot_3,
        unsigned int raw_slot_4,
        unsigned int raw_slot_5,
        unsigned int raw_slot_6,
        unsigned int raw_slot_7)
{
  int v8; // ebx
  int v9; // edi
  int v10; // esi
  void *v11; // eax
  void *v12; // eax
  void *v13; // eax
  void *v14; // eax
  void *v15; // eax
  void *v16; // eax
  void *v17; // eax
  void *v18; // eax
  void *v19; // eax
  void *v20; // eax
  double v21; // st7
  void *v22; // eax
  void *v23; // eax
  double v24; // st7
  void *v25; // eax
  void *v26; // eax
  void *v27; // eax
  void *v28; // eax
  void *v29; // eax
  void *v30; // eax
  void *v31; // eax
  void *v32; // eax
  void *v33; // eax
  void *v34; // eax
  void *v35; // eax
  void *v36; // eax
  void *v37; // eax
  void *v38; // eax
  void *v39; // eax
  void *v40; // eax
  void *v41; // eax
  void *v42; // eax
  void *v43; // eax
  void *v44; // eax
  void *v45; // eax
  void *v46; // eax
  void *v47; // eax
  void *v48; // eax
  void *v49; // eax
  void *v50; // eax
  void *v51; // eax
  void *v52; // eax
  double v53; // st6
  void *v54; // eax
  void *v55; // eax
  void *v56; // eax
  void *v57; // eax
  void *v58; // eax
  double v59; // st7
  long double v60; // st7
  long double v61; // rt1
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
  void *v72; // eax
  double v73; // st7
  void *v74; // eax
  void *v75; // eax
  void *v76; // eax
  double v77; // st7
  void *v78; // eax
  void *v79; // eax
  void *v80; // eax
  void *v81; // eax
  void *v82; // eax
  int v83; // eax
  void *v84; // eax
  void *v85; // eax
  int v86; // eax
  void *v87; // eax
  void *v88; // eax
  double v89; // st7
  long double v90; // st7
  long double v91; // rtt
  void *v92; // eax
  void *v93; // eax
  double v94; // st7
  long double v95; // st7
  long double v96; // rt0
  void *v97; // eax
  void *v98; // eax
  void *v99; // eax
  void *v100; // eax
  void *v101; // eax
  void *v102; // eax
  void *v103; // eax
  void *v104; // eax
  void *v105; // eax
  void *v106; // eax
  void *v107; // eax
  void *v108; // eax
  void *v109; // eax
  void *v110; // eax
  void *v111; // eax
  void *v112; // eax
  void *v113; // eax
  void *v114; // eax
  void *v115; // eax
  void *v116; // eax
  void *v117; // eax
  void *v118; // eax
  void *v119; // eax
  void *v120; // eax
  void *v121; // eax
  void *v122; // eax
  void *v123; // eax
  void *v124; // eax
  void *v125; // eax
  void *v126; // eax
  void *v127; // eax
  void *v128; // eax
  double v129; // st7
  long double v130; // st7
  long double v131; // rt1
  void *v132; // eax
  void *v133; // eax
  void *v134; // eax
  void *v135; // eax
  void *v136; // eax
  void *v137; // eax
  void *v138; // eax
  double v139; // st7
  long double v140; // st7
  long double v141; // rt2
  void *v142; // eax
  void *v143; // eax
  void *v144; // eax
  void *v145; // eax
  void *v146; // eax
  void *v147; // eax
  void *v148; // eax
  void *v149; // eax
  void *v150; // eax
  void *v151; // eax
  void *v152; // eax
  void *v153; // eax
  void *v154; // eax
  void *v155; // eax
  void *v156; // eax
  void *v157; // eax
  void *v158; // eax
  void *v159; // eax
  int v160; // eax
  void *v161; // eax
  void *v162; // eax
  void *v163; // eax
  void *v164; // eax
  void *v165; // eax
  void *v166; // eax
  void *v167; // eax
  int v168; // eax
  void *v169; // eax
  void *v170; // eax
  void *v171; // eax
  void *v172; // eax
  long double v173; // st7
  void *v174; // eax
  void *v175; // eax
  void *v176; // eax
  double v177; // st7
  void *v178; // eax
  void *v179; // eax
  void *v180; // eax
  void *v181; // eax
  void *v182; // eax
  void *v183; // eax
  void *v184; // eax
  void *v185; // eax
  long double v186; // st7
  double v187; // st7
  void *v188; // eax
  void *v189; // eax
  void *v190; // eax
  double v191; // st7
  double v192; // st7
  double v193; // st7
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
  void *v208; // eax
  void *v209; // eax
  void *v210; // eax
  void *v211; // eax
  void *v212; // eax
  void *v213; // eax
  double v214; // st7
  double v215; // st7
  void *v216; // eax
  void *v217; // eax
  double v218; // st7
  void *v219; // eax
  void *v220; // eax
  void *v221; // eax
  void *v222; // eax
  void *v223; // eax
  void *v224; // eax
  void *v225; // eax
  void *v226; // eax
  void *v227; // eax
  void *v228; // eax
  void *v229; // eax
  void *v230; // eax
  void *v231; // eax
  void *v232; // eax
  void *v233; // eax
  void *v234; // eax
  void *v235; // eax
  void *v236; // eax
  void *v237; // eax
  void *v238; // eax
  void *v239; // eax
  void *v240; // eax
  void *v241; // eax
  void *v242; // eax
  void *v243; // eax
  void *v244; // eax
  void *v245; // eax
  void *v246; // eax
  void *v247; // eax
  void *v248; // eax
  void *v249; // eax
  void *v250; // eax
  void *v251; // eax
  void *v252; // eax
  void *v253; // eax
  void *v254; // eax
  void *v255; // eax
  void *v256; // eax
  void *v257; // eax
  void *v258; // eax
  void *v259; // eax
  void *v260; // eax
  void *v261; // eax
  void *v262; // eax
  void *v263; // eax
  void *v264; // eax
  void *v265; // eax
  void *v266; // eax
  double v267; // st7
  void *v268; // eax
  void *v269; // eax
  void *v270; // eax
  double v271; // st6
  void *v272; // eax
  void *v273; // eax
  void *v274; // eax
  int v275; // eax
  void *v276; // eax
  void *v277; // eax
  void *v278; // eax
  void *v279; // eax
  double v280; // st7
  long double v281; // st7
  long double v282; // rt0
  void *v283; // eax
  void *v284; // eax
  void *v285; // eax
  __int16 v286; // ax
  _DWORD *v287; // ecx
  void *v288; // eax
  void *v289; // eax
  void *v290; // eax
  double v291; // st7
  long double v292; // st7
  long double v293; // rt1
  void *v294; // eax
  void *v295; // eax
  double v296; // st7
  long double v297; // st7
  long double v298; // rt2
  void *v299; // eax
  void *v300; // eax
  void *v301; // eax
  void *v302; // eax
  void *v303; // eax
  double v304; // st7
  void *v305; // eax
  void *v306; // eax
  void *v307; // eax
  void *v308; // eax
  void *v309; // eax
  void *v310; // eax
  void *v311; // eax
  void *v312; // eax
  void *v313; // eax
  void *v314; // eax
  void *v315; // eax
  void *v316; // eax
  void *v317; // eax
  void *v318; // eax
  void *v319; // eax
  double v320; // st7
  void *v321; // eax
  void *v322; // eax
  double v323; // st7
  void *v324; // eax
  void *v325; // eax
  double v326; // st7
  void *v327; // eax
  void *v328; // eax
  double v329; // st7
  void *v330; // eax
  void *v331; // eax
  double v332; // st7
  void *v333; // eax
  void *v334; // eax
  void *v335; // eax
  void *v336; // eax
  void *v337; // eax
  void *v338; // eax
  double v339; // st7
  void *v340; // eax
  void *v341; // eax
  double v342; // st7
  void *v343; // eax
  void *v344; // eax
  double v345; // st7
  void *v346; // eax
  void *v347; // eax
  void *v348; // eax
  void *v349; // eax
  void *v350; // eax
  void *v351; // eax
  void *v352; // eax
  void *v353; // eax
  double v354; // st7
  void *v355; // eax
  void *v356; // eax
  double v357; // st6
  void *v358; // eax
  void *v359; // eax
  double v360; // st7
  void *v361; // eax
  void *v362; // eax
  void *v363; // eax
  void *v364; // eax
  int v365; // eax
  void *v366; // eax
  void *v367; // eax
  void *v368; // eax
  void *v369; // eax
  void *v370; // eax
  void *v371; // eax
  void *v372; // eax
  double v373; // st7
  void *v374; // eax
  void *v375; // eax
  double v376; // st6
  void *v377; // eax
  void *v378; // eax
  double v379; // st7
  void *v380; // eax
  void *v381; // eax
  void *v382; // eax
  __int16 v383; // ax
  _DWORD *v384; // ecx
  void *v385; // eax
  void *v386; // eax
  void *v387; // eax
  void *v388; // eax
  void *v389; // eax
  void *v390; // eax
  void *v391; // eax
  void *v392; // eax
  int result; // eax
  void *v394; // [esp+12Ch] [ebp-4B0h]
  void *v395; // [esp+12Ch] [ebp-4B0h]
  void *v396; // [esp+130h] [ebp-4ACh]
  void *v397; // [esp+130h] [ebp-4ACh]
  void *v398; // [esp+130h] [ebp-4ACh]
  void *v399; // [esp+130h] [ebp-4ACh]
  void *v400; // [esp+130h] [ebp-4ACh]
  void *v401; // [esp+130h] [ebp-4ACh]
  void *v402; // [esp+130h] [ebp-4ACh]
  void *v403; // [esp+130h] [ebp-4ACh]
  void *v404; // [esp+130h] [ebp-4ACh]
  void *v405; // [esp+130h] [ebp-4ACh]
  void *v406; // [esp+130h] [ebp-4ACh]
  void *v407; // [esp+130h] [ebp-4ACh]
  void *v408; // [esp+130h] [ebp-4ACh]
  double v409; // [esp+130h] [ebp-4ACh]
  void *v410; // [esp+130h] [ebp-4ACh]
  void *v411; // [esp+130h] [ebp-4ACh]
  void *v412; // [esp+130h] [ebp-4ACh]
  void *v413; // [esp+130h] [ebp-4ACh]
  void *v414; // [esp+130h] [ebp-4ACh]
  void *v415; // [esp+134h] [ebp-4A8h]
  void *v416; // [esp+134h] [ebp-4A8h]
  void *v417; // [esp+134h] [ebp-4A8h]
  void *v418; // [esp+134h] [ebp-4A8h]
  void *v419; // [esp+134h] [ebp-4A8h]
  void *v420; // [esp+134h] [ebp-4A8h]
  void *v421; // [esp+134h] [ebp-4A8h]
  void *v422; // [esp+134h] [ebp-4A8h]
  void *v423; // [esp+134h] [ebp-4A8h]
  void *v424; // [esp+134h] [ebp-4A8h]
  void *v425; // [esp+134h] [ebp-4A8h]
  void *v426; // [esp+134h] [ebp-4A8h]
  void *v427; // [esp+134h] [ebp-4A8h]
  void *v428; // [esp+134h] [ebp-4A8h]
  void *v429; // [esp+134h] [ebp-4A8h]
  void *v430; // [esp+134h] [ebp-4A8h]
  void *v431; // [esp+134h] [ebp-4A8h]
  void *v432; // [esp+134h] [ebp-4A8h]
  void *v433; // [esp+134h] [ebp-4A8h]
  void *v434; // [esp+134h] [ebp-4A8h]
  void *v435; // [esp+134h] [ebp-4A8h]
  void *v436; // [esp+134h] [ebp-4A8h]
  void *v437; // [esp+134h] [ebp-4A8h]
  void *v438; // [esp+134h] [ebp-4A8h]
  void *v439; // [esp+134h] [ebp-4A8h]
  void *v440; // [esp+134h] [ebp-4A8h]
  void *v441; // [esp+134h] [ebp-4A8h]
  void *v442; // [esp+134h] [ebp-4A8h]
  void *v443; // [esp+134h] [ebp-4A8h]
  void *v444; // [esp+134h] [ebp-4A8h]
  void *v445; // [esp+134h] [ebp-4A8h]
  void *v446; // [esp+134h] [ebp-4A8h]
  void *v447; // [esp+134h] [ebp-4A8h]
  void *v448; // [esp+134h] [ebp-4A8h]
  void *v449; // [esp+134h] [ebp-4A8h]
  void *v450; // [esp+134h] [ebp-4A8h]
  void *v451; // [esp+134h] [ebp-4A8h]
  void *v452; // [esp+134h] [ebp-4A8h]
  void *v453; // [esp+134h] [ebp-4A8h]
  void *v454; // [esp+134h] [ebp-4A8h]
  void *v455; // [esp+134h] [ebp-4A8h]
  void *v456; // [esp+134h] [ebp-4A8h]
  void *v457; // [esp+134h] [ebp-4A8h]
  void *v458; // [esp+134h] [ebp-4A8h]
  void *v459; // [esp+134h] [ebp-4A8h]
  void *v460; // [esp+134h] [ebp-4A8h]
  void *v461; // [esp+134h] [ebp-4A8h]
  void *v462; // [esp+134h] [ebp-4A8h]
  void *v463; // [esp+134h] [ebp-4A8h]
  int v464; // [esp+138h] [ebp-4A4h] BYREF
  int v465; // [esp+13Ch] [ebp-4A0h]
  int v466; // [esp+140h] [ebp-49Ch]
  int v467; // [esp+148h] [ebp-494h]
  int v468; // [esp+150h] [ebp-48Ch]
  int v469; // [esp+158h] [ebp-484h]
  int v470; // [esp+160h] [ebp-47Ch]
  _DWORD v471[4]; // [esp+168h] [ebp-474h] BYREF
  int v472; // [esp+178h] [ebp-464h] BYREF
  double v473; // [esp+180h] [ebp-45Ch]
  _DWORD v474[2]; // [esp+188h] [ebp-454h] BYREF
  double v475; // [esp+190h] [ebp-44Ch]
  _DWORD v476[2]; // [esp+198h] [ebp-444h] BYREF
  double v477; // [esp+1A0h] [ebp-43Ch]
  _DWORD v478[2]; // [esp+1A8h] [ebp-434h] BYREF
  double v479; // [esp+1B0h] [ebp-42Ch]
  _DWORD v480[2]; // [esp+1B8h] [ebp-424h] BYREF
  double v481; // [esp+1C0h] [ebp-41Ch]
  _DWORD v482[2]; // [esp+1C8h] [ebp-414h] BYREF
  double v483; // [esp+1D0h] [ebp-40Ch]
  _DWORD v484[2]; // [esp+1D8h] [ebp-404h] BYREF
  double v485; // [esp+1E0h] [ebp-3FCh]
  _DWORD v486[2]; // [esp+1E8h] [ebp-3F4h] BYREF
  long double v487; // [esp+1F0h] [ebp-3ECh]
  _DWORD v488[2]; // [esp+1F8h] [ebp-3E4h] BYREF
  long double v489; // [esp+200h] [ebp-3DCh]
  _DWORD v490[2]; // [esp+208h] [ebp-3D4h] BYREF
  long double v491; // [esp+210h] [ebp-3CCh]
  _DWORD v492[2]; // [esp+218h] [ebp-3C4h] BYREF
  double v493; // [esp+220h] [ebp-3BCh]
  _DWORD left[2]; // [esp+228h] [ebp-3B4h] BYREF
  long double v495; // [esp+230h] [ebp-3ACh]
  _DWORD v496[2]; // [esp+238h] [ebp-3A4h] BYREF
  double v497; // [esp+240h] [ebp-39Ch]
  _DWORD scratch[2]; // [esp+248h] [ebp-394h] BYREF
  double v499; // [esp+250h] [ebp-38Ch]
  _DWORD v500[4]; // [esp+258h] [ebp-384h] BYREF
  _DWORD v501[4]; // [esp+268h] [ebp-374h] BYREF
  _DWORD v502[4]; // [esp+278h] [ebp-364h] BYREF
  _DWORD v503[4]; // [esp+288h] [ebp-354h] BYREF
  _DWORD v504[4]; // [esp+298h] [ebp-344h] BYREF
  _DWORD v505[4]; // [esp+2A8h] [ebp-334h] BYREF
  _DWORD v506[4]; // [esp+2B8h] [ebp-324h] BYREF
  _DWORD v507[4]; // [esp+2C8h] [ebp-314h] BYREF
  _DWORD v508[4]; // [esp+2D8h] [ebp-304h] BYREF
  _DWORD format[4]; // [esp+2E8h] [ebp-2F4h] BYREF
  _DWORD value[4]; // [esp+2F8h] [ebp-2E4h] BYREF
  unsigned int raw_slot_0a[4]; // [esp+308h] [ebp-2D4h] BYREF
  _DWORD v512[4]; // [esp+318h] [ebp-2C4h] BYREF
  _DWORD out[4]; // [esp+328h] [ebp-2B4h] BYREF
  _DWORD v514[4]; // [esp+338h] [ebp-2A4h] BYREF
  _DWORD v515[4]; // [esp+348h] [ebp-294h] BYREF
  _DWORD v516[4]; // [esp+358h] [ebp-284h] BYREF
  _DWORD v517[4]; // [esp+368h] [ebp-274h] BYREF
  _DWORD v518[4]; // [esp+378h] [ebp-264h] BYREF
  _DWORD v519[4]; // [esp+388h] [ebp-254h] BYREF
  _DWORD v520[4]; // [esp+398h] [ebp-244h] BYREF
  _DWORD v521[4]; // [esp+3A8h] [ebp-234h] BYREF
  unsigned int raw_slot_1a[4]; // [esp+3B8h] [ebp-224h] BYREF
  _DWORD v523[4]; // [esp+3C8h] [ebp-214h] BYREF
  _DWORD v524[4]; // [esp+3D8h] [ebp-204h] BYREF
  _DWORD v525[4]; // [esp+3E8h] [ebp-1F4h] BYREF
  unsigned int raw_slot_2a[4]; // [esp+3F8h] [ebp-1E4h] BYREF
  _DWORD v527[4]; // [esp+408h] [ebp-1D4h] BYREF
  _DWORD v528[4]; // [esp+418h] [ebp-1C4h] BYREF
  _DWORD v529[4]; // [esp+428h] [ebp-1B4h] BYREF
  _DWORD v530[4]; // [esp+438h] [ebp-1A4h] BYREF
  _DWORD v531[4]; // [esp+448h] [ebp-194h] BYREF
  _DWORD v532[4]; // [esp+458h] [ebp-184h] BYREF
  _DWORD v533[4]; // [esp+468h] [ebp-174h] BYREF
  _DWORD v534[4]; // [esp+478h] [ebp-164h] BYREF
  _DWORD v535[4]; // [esp+488h] [ebp-154h] BYREF
  _DWORD v536[4]; // [esp+498h] [ebp-144h] BYREF
  _DWORD v537[4]; // [esp+4A8h] [ebp-134h] BYREF
  _DWORD v538[4]; // [esp+4B8h] [ebp-124h] BYREF
  int v539; // [esp+4C8h] [ebp-114h]
  _DWORD v540[4]; // [esp+4CCh] [ebp-110h] BYREF
  _DWORD v541[4]; // [esp+4DCh] [ebp-100h] BYREF
  _DWORD v542[4]; // [esp+4ECh] [ebp-F0h] BYREF
  _DWORD v543[4]; // [esp+4FCh] [ebp-E0h] BYREF
  _DWORD v544[4]; // [esp+50Ch] [ebp-D0h] BYREF
  _DWORD v545[4]; // [esp+51Ch] [ebp-C0h] BYREF
  _DWORD v546[4]; // [esp+52Ch] [ebp-B0h] BYREF
  _DWORD v547[4]; // [esp+53Ch] [ebp-A0h] BYREF
  _DWORD right[4]; // [esp+54Ch] [ebp-90h] BYREF
  _DWORD v549[4]; // [esp+55Ch] [ebp-80h] BYREF
  _DWORD v550[4]; // [esp+56Ch] [ebp-70h] BYREF
  _DWORD v551[4]; // [esp+57Ch] [ebp-60h] BYREF
  _DWORD v552[4]; // [esp+58Ch] [ebp-50h] BYREF
  _DWORD v553[4]; // [esp+59Ch] [ebp-40h] BYREF
  _DWORD v554[4]; // [esp+5ACh] [ebp-30h] BYREF
  _DWORD v555[8]; // [esp+5BCh] [ebp-20h] BYREF

  v555[5] = &_vbaExceptHandler;
  v555[4] = NtCurrentTeb()->NtTib.ExceptionList;
  v466 = v8;
  v465 = v10;
  v464 = v9;
  v555[6] = &v464;
  v555[7] = dword_415DD8;
  v555[0] = 0;
  v554[0] = 0;
  v553[0] = 0;
  v552[0] = 0;
  v551[0] = 0;
  v550[0] = 0;
  v549[0] = 0;
  right[0] = 0;
  v547[0] = 0;
  v546[0] = 0;
  v545[0] = 0;
  v544[0] = 0;
  v543[0] = 0;
  v542[0] = 0;
  v541[0] = 0;
  v540[0] = 0;
  v538[0] = 0;
  v537[0] = 0;
  v536[0] = 0;
  v535[0] = 0;
  v534[0] = 0;
  v533[0] = 0;
  v532[0] = 0;
  v531[0] = 0;
  v530[0] = 0;
  v529[0] = 0;
  v528[0] = 0;
  v527[0] = 0;
  raw_slot_2a[0] = 0;
  v525[0] = 0;
  v524[0] = 0;
  v523[0] = 0;
  raw_slot_1a[0] = 0;
  v521[0] = 0;
  v520[0] = 0;
  v519[0] = 0;
  v518[0] = 0;
  v517[0] = 0;
  v516[0] = 0;
  v515[0] = 0;
  v514[0] = 0;
  out[0] = 0;
  v512[0] = 0;
  raw_slot_0a[0] = 0;
  value[0] = 0;
  format[0] = 0;
  v508[0] = 0;
  v507[0] = 0;
  v506[0] = 0;
  v505[0] = 0;
  v504[0] = 0;
  v503[0] = 0;
  v502[0] = 0;
  v501[0] = 0;
  v500[0] = 0;
  scratch[0] = 0;
  v496[0] = 0;
  left[0] = 0;
  v492[0] = 0;
  v490[0] = 0;
  v488[0] = 0;
  v486[0] = 0;
  v484[0] = 0;
  v482[0] = 0;
  v480[0] = 0;
  v478[0] = 0;
  v476[0] = 0;
  v474[0] = 0;
  v472 = 0;
  v471[0] = 0;
  v11 = __vbaVarVargNofree(scratch, (void *)raw_slot_0);
  v497 = __vbaR8ErrVar(v11);
  v496[0] = 5;
  __vbaVargVarMove((void *)raw_slot_0, v496);
  v12 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
  v497 = __vbaR8ErrVar(v12);
  v496[0] = 5;
  __vbaVargVarMove((void *)raw_slot_1, v496);
  v13 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
  v497 = __vbaR8ErrVar(v13);
  v496[0] = 5;
  __vbaVargVarMove((void *)raw_slot_2, v496);
  v14 = __vbaVarVargNofree(scratch, (void *)raw_slot_3);
  v497 = __vbaR8ErrVar(v14);
  v496[0] = 5;
  __vbaVargVarMove((void *)raw_slot_3, v496);
  v15 = __vbaVarVargNofree(scratch, (void *)raw_slot_5);
  v497 = __vbaR8ErrVar(v15);
  v496[0] = 5;
  __vbaVargVarMove((void *)raw_slot_5, v496);
  v16 = __vbaVarVargNofree(scratch, (void *)raw_slot_6);
  v497 = __vbaR8ErrVar(v16);
  v496[0] = 5;
  __vbaVargVarMove((void *)raw_slot_6, v496);
  LODWORD(v495) = 0;
  left[0] = 32770;
  v415 = __vbaVarVargNofree(scratch, (void *)raw_slot_0);
  v17 = __vbaVarVargNofree(v496, (void *)raw_slot_1);
  v18 = __vbaVarMul(out, v17, v415);
  if ( __vbaVarTstEq(left, v18) == 0 )
  {
    v499 = base;
    scratch[0] = 5;
    v19 = __vbaVarVargNofree(v496, (void *)raw_slot_0);
    v20 = __vbaVarDiv(out, scratch, v19);
    v21 = __vbaR8Var(v20);
    left[0] = 5;
    v495 = sqrt(v21);
    __vbaVarMove(v555, left);
    v499 = base;
    scratch[0] = 5;
    v22 = __vbaVarVargNofree(v496, (void *)raw_slot_1);
    v23 = __vbaVarDiv(out, scratch, v22);
    v24 = __vbaR8Var(v23);
    left[0] = 5;
    v495 = sqrt(v24);
    __vbaVarMove(v549, left);
    v25 = __vbaVarVargNofree(scratch, (void *)raw_slot_4);
    __vbaVarCopy(v471, v25);
    LODWORD(v499) = &off_4586E0;
    scratch[0] = 32776;
    if ( __vbaVarTstEq(scratch, v471) != 0 )
    {
      LODWORD(v499) = -1;
      scratch[0] = 32770;
      if ( __vbaVarTstEq(scratch, &unk_1187330) != 0 )
      {
        v499 = -0.999999999;
        scratch[0] = 5;
        __vbaVarMove(right, scratch);
      }
      else
      {
        __vbaVarCopy(right, &unk_1187330);
      }
      LODWORD(v495) = 1;
      left[0] = 2;
      LODWORD(v493) = 1;
      v492[0] = 2;
      v416 = __vbaVarVargNofree(v490, (void *)raw_slot_2);
      v396 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
      v26 = __vbaVarVargNofree(v496, (void *)raw_slot_0);
      v397 = __vbaVarDiv(out, v26, v396);
      v27 = __vbaVarDiv(v512, right, left);
      v28 = __vbaVarPow(raw_slot_0a, v27, v397);
      v29 = __vbaVarSub(value, v492, v28);
      v30 = __vbaVarDiv(format, v29, v416);
      __vbaVarMove(v518, v30);
      LODWORD(v497) = 1;
      v496[0] = 2;
      LODWORD(v495) = 1;
      left[0] = 2;
      v31 = __vbaVarVargNofree(scratch, (void *)raw_slot_0);
      v417 = __vbaVarMul(out, v518, v31);
      v32 = __vbaVarPow(v512, right, v496);
      v418 = __vbaVarMul(raw_slot_0a, v32, v417);
      v33 = __vbaVarAdd(value, left, right);
      v34 = __vbaVarDiv(format, v33, v418);
      __vbaVarMove(v544, v34);
      __vbaFreeVar(value);
      LODWORD(v493) = 1;
      v492[0] = 2;
      LODWORD(v491) = 1;
      v490[0] = 2;
      v419 = __vbaVarVargNofree(v496, (void *)raw_slot_0);
      v35 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
      v36 = __vbaVarAdd(out, v35, v518);
      v420 = __vbaVarMul(v512, v36, v419);
      v37 = __vbaVarVargNofree(left, (void *)raw_slot_2);
      v38 = __vbaVarDiv(raw_slot_0a, v518, v37);
      v39 = __vbaVarAdd(value, v492, v38);
      v40 = __vbaVarPow(format, right, v39);
      v421 = __vbaVarMul(v508, v40, v420);
      v41 = __vbaVarAdd(v507, v490, right);
      v42 = __vbaVarDiv(v506, v41, v421);
      __vbaVarMove(v541, v42);
      __vbaFreeVarList(3, out, value, v507);
      v43 = __vbaVarSub(out, v544, v541);
      __vbaVarMove(v547, v43);
      goto LABEL_17;
    }
    LODWORD(v499) = aCo;
    scratch[0] = 32776;
    if ( __vbaVarTstEq(scratch, v471) != 0 )
      goto LABEL_9;
    LODWORD(v499) = aCy;
    scratch[0] = 32776;
    if ( __vbaVarTstEq(scratch, v471) != 0 )
    {
      v423 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
      v400 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
      v50 = __vbaVarMul(out, v400, v423);
    }
    else
    {
      LODWORD(v499) = aEx;
      scratch[0] = 32776;
      if ( __vbaVarTstEq(scratch, v471) == 0 )
      {
        LODWORD(v499) = &off_4586F8;
        scratch[0] = 32776;
        if ( __vbaVarTstEq(scratch, v471) == 0 )
        {
          LODWORD(v499) = &off_458704;
          scratch[0] = 32776;
          if ( __vbaVarTstEq(scratch, v471) != 0 )
          {
            v160 = 1;
            v539 = 1;
            v469 = dword_11886A0 - 1;
            while ( v160 <= v469 )
            {
              v161 = __vbaVarSub(
                       out,
                       (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (v160 - *((_DWORD *)dword_1188644 + 5))),
                       (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (v160 - *((_DWORD *)dword_1188644 + 5) + 1)));
              __vbaVarMove(v523, v161);
              v495 = base;
              left[0] = 5;
              LODWORD(v499) = 2;
              scratch[0] = 2;
              LODWORD(v497) = 2;
              v496[0] = 2;
              v162 = __vbaVarAdd(
                       out,
                       (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (v539 - *((_DWORD *)dword_1188648 + 5) + 1)),
                       (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (v539 - *((_DWORD *)dword_1188648 + 5))));
              v163 = __vbaVarDiv(v512, scratch, v162);
              v164 = __vbaVarPow(raw_slot_0a, v496, v163);
              v165 = __vbaVarMul(value, v164, left);
              v166 = __vbaVarMul(format, v523, v165);
              v167 = __vbaVarAdd(v508, v166, v547);
              __vbaVarMove(v547, v167);
              __vbaFreeVar(out);
              v160 = ++v539;
            }
            v497 = base;
            v496[0] = 5;
            LODWORD(v499) = 2;
            scratch[0] = 2;
            v168 = __vbaI4Var(&unk_11886A8);
            v169 = __vbaVarPow(
                     out,
                     scratch,
                     (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (v168 - *((_DWORD *)dword_1188648 + 5))));
            v170 = __vbaVarMul(v512, v169, v496);
            __vbaVarMove(&unk_1187514, v170);
          }
          else
          {
            LODWORD(v499) = &off_45857C;
            scratch[0] = 32776;
            if ( __vbaVarTstEq(scratch, v471) != 0 )
            {
              v495 = base;
              left[0] = 5;
              v171 = __vbaVarVargNofree(v492, (void *)raw_slot_0);
              v172 = __vbaVarMul(v512, v171, left);
              v173 = sqrt(__vbaR8Var(v172));
              v490[0] = 5;
              v483 = base;
              LODWORD(v487) = 180;
              v486[0] = 2;
              v482[0] = 5;
              v491 = v173 + v173;
              v174 = __vbaVarVargNofree(v484, (void *)raw_slot_6);
              v175 = __vbaVarDiv(value, v486, v174);
              v176 = __vbaVarMul(format, v482, v175);
              v177 = __vbaR8Var(v176);
              if ( dword_1187000 != 0 )
                adj_fptan(v464, v465);
              else
                v177 = tan(v177);
              v475 = base;
              v480[0] = 5;
              v474[0] = 5;
              LODWORD(v479) = 2;
              v478[0] = 2;
              v481 = v177;
              v438 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
              v178 = __vbaVarVargNofree(v496, (void *)raw_slot_0);
              v439 = __vbaVarSub(out, v178, v438);
              v179 = __vbaVarVargNofree(v488, (void *)raw_slot_2);
              v180 = __vbaVarMul(raw_slot_0a, v179, v490);
              v181 = __vbaVarMul(v508, v480, v180);
              v440 = __vbaVarSub(v507, v181, v439);
              v182 = __vbaVarVargNofree(v476, (void *)raw_slot_2);
              v183 = __vbaVarPow(v506, v478, v182);
              v184 = __vbaVarMul(v505, v183, v474);
              v185 = __vbaVarDiv(v504, v184, v440);
              v186 = sqrt(__vbaR8Var(v185));
              v472 = 5;
              if ( dword_1187000 != 0 )
                v187 = adj_fpatan(v186, 1.0);
              else
                v187 = atan2(v186, 1.0);
              v473 = v187;
              __vbaVarMove(v551, &v472);
              v475 = base;
              v487 = base;
              v474[0] = 5;
              LODWORD(v499) = 2;
              scratch[0] = 2;
              LODWORD(v495) = 2;
              left[0] = 2;
              LODWORD(v491) = 180;
              v490[0] = 2;
              v486[0] = 5;
              v188 = __vbaVarVargNofree(v488, (void *)raw_slot_6);
              v189 = __vbaVarDiv(format, v490, v188);
              v190 = __vbaVarMul(v508, v486, v189);
              v191 = __vbaR8Var(v190);
              if ( dword_1187000 != 0 )
                adj_fptan(v464, v465);
              else
                v191 = tan(v191);
              v484[0] = 5;
              v478[0] = 5;
              v485 = v191;
              if ( dword_1187000 != 0 )
                v192 = adj_fdiv_m64(1.0, 3.0);
              else
                v192 = 1.0 / 3.0;
              v479 = v192;
              v409 = 2.0;
              LODWORD(v483) = 3;
              v482[0] = 2;
              v193 = __vbaR8Var(v551);
              if ( dword_1187000 != 0 )
                adj_fptan(0, 0x40000000);
              else
                v193 = tan(v193);
              v477 = __vbaPowerR8(v193, v409);
              v476[0] = 5;
              v410 = __vbaVarPow(out, scratch, v555);
              v194 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
              v411 = __vbaVarMul(v512, v194, v410);
              v195 = __vbaVarVargNofree(v492, (void *)raw_slot_2);
              v196 = __vbaVarPow(raw_slot_0a, left, v195);
              v197 = __vbaVarMul(value, v196, v555);
              v198 = __vbaVarMul(v507, v484, v197);
              v412 = __vbaVarAdd(v506, v198, v411);
              v199 = __vbaVarVargNofree(v480, (void *)raw_slot_2);
              v200 = __vbaVarPow(v505, v482, v199);
              v201 = __vbaVarMul(v504, v200, v478);
              v202 = __vbaVarMul(v503, v476, v201);
              v203 = __vbaVarAdd(v502, v202, v412);
              v204 = __vbaVarMul(v501, v203, v474);
              __vbaVarMove(v547, v204);
              __vbaFreeVarList(2, v506, v502);
            }
            else
            {
              LODWORD(v499) = aPa;
              scratch[0] = 32776;
              if ( __vbaVarTstEq(scratch, v471) != 0 )
              {
                LODWORD(v495) = 2;
                left[0] = 2;
                v441 = __vbaVarVargNofree(scratch, (void *)raw_slot_0);
                v205 = __vbaVarVargNofree(v496, (void *)raw_slot_1);
                v206 = __vbaVarAdd(out, v205, v441);
                v442 = __vbaVarDiv(v512, left, v206);
                v207 = __vbaVarVargNofree(v492, (void *)raw_slot_2);
                v208 = __vbaVarMul(raw_slot_0a, v207, v442);
                __vbaVarMove(v547, v208);
                __vbaFreeVar(out);
              }
              else
              {
                LODWORD(v499) = &off_458394;
                scratch[0] = 32776;
                if ( __vbaVarTstEq(scratch, v471) != 0 )
                {
                  v209 = __vbaVarVargNofree(scratch, (void *)raw_slot_5);
                  __vbaVarCopy(v530, v209);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  LODWORD(v497) = 2;
                  v496[0] = 2;
                  v210 = __vbaVarSub(out, v555, v549);
                  v443 = __vbaVarPow(v512, scratch, v210);
                  v211 = __vbaVarVargNofree(left, (void *)raw_slot_2);
                  v212 = __vbaVarPow(raw_slot_0a, v496, v211);
                  v213 = __vbaVarAdd(value, v212, v443);
                  v214 = sqrt(__vbaR8Var(v213));
                  v492[0] = 5;
                  if ( dword_1187000 != 0 )
                    v215 = adj_fdiv_m64(v214, 2.0);
                  else
                    v215 = v214 / 2.0;
                  v493 = v215;
                  __vbaVarMove(v528, v492);
                  __vbaFreeVar(value);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  LODWORD(v497) = 2;
                  v496[0] = 2;
                  v444 = __vbaVarPow(out, scratch, v530);
                  v216 = __vbaVarPow(v512, v496, v528);
                  v217 = __vbaVarSub(raw_slot_0a, v216, v444);
                  v218 = __vbaR8Var(v217);
                  left[0] = 5;
                  v495 = sqrt(v218);
                  __vbaVarMove(raw_slot_2a, left);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  v445 = __vbaVarSub(out, v555, v549);
                  v219 = __vbaVarMul(v512, v528, scratch);
                  v220 = __vbaVarDiv(raw_slot_0a, v219, v445);
                  v221 = __vbaVarMul(value, raw_slot_2a, v220);
                  __vbaVarMove(raw_slot_1a, v221);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  v446 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
                  v222 = __vbaVarMul(out, v528, scratch);
                  v223 = __vbaVarDiv(v512, v222, v446);
                  v224 = __vbaVarMul(raw_slot_0a, raw_slot_2a, v223);
                  __vbaVarMove(v520, v224);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  v225 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
                  v226 = __vbaVarDiv(out, scratch, v225);
                  v227 = __vbaVarSub(v512, raw_slot_1a, v226);
                  __vbaVarMove(v518, v227);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  v228 = __vbaVarAdd(out, v549, v555);
                  v229 = __vbaVarDiv(v512, scratch, v228);
                  v230 = __vbaVarAdd(raw_slot_0a, v520, v229);
                  __vbaVarMove(v517, v230);
                  __vbaFreeVar(out);
                  LODWORD(v499) = 0;
                  scratch[0] = 2;
                  __vbaVarMove(v528, scratch);
                  v231 = __vbaVarNeg(out, v518);
                  __vbaVarMove(raw_slot_2a, v231);
                  v232 = __vbaVarSub(out, v555, v517);
                  __vbaVarMove(raw_slot_1a, v232);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  sub_10EE450((unsigned int)raw_slot_0a, (unsigned int)raw_slot_1a, (unsigned int)raw_slot_2a);
                  v394 = __vbaVarMul(out, raw_slot_1a, raw_slot_2a);
                  v233 = __vbaVarPow(v512, scratch, v530);
                  v234 = __vbaVarMul(value, raw_slot_0a, v233);
                  v235 = __vbaVarAdd(format, v234, v394);
                  v236 = __vbaVarMul(v508, v235, v517);
                  v237 = __vbaVarSub(v507, v236, v528);
                  __vbaVarMove(v544, v237);
                  __vbaFreeVarList(2, raw_slot_0a, format);
                  LODWORD(v491) = 3;
                  LODWORD(v487) = 3;
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  LODWORD(v495) = 2;
                  left[0] = 2;
                  v490[0] = 2;
                  v486[0] = 2;
                  LODWORD(v485) = 2;
                  v484[0] = 2;
                  LODWORD(v481) = 2;
                  v480[0] = 2;
                  v447 = __vbaVarPow(out, scratch, v517);
                  v238 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
                  v448 = __vbaVarMul(v512, v238, v447);
                  v413 = __vbaVarPow(raw_slot_0a, left, v530);
                  v239 = __vbaVarVargNofree(v492, (void *)raw_slot_2);
                  v240 = __vbaVarMul(value, v239, v413);
                  v449 = __vbaVarAdd(format, v240, v448);
                  v241 = __vbaVarVargNofree(v488, (void *)raw_slot_2);
                  v242 = __vbaVarPow(v508, v490, v241);
                  v243 = __vbaVarDiv(v507, v486, v242);
                  v450 = __vbaVarSub(v506, v243, v449);
                  v244 = __vbaVarVargNofree(v482, (void *)raw_slot_2);
                  v245 = __vbaVarPow(v505, v484, v244);
                  v246 = __vbaVarMul(v504, v518, v245);
                  v451 = __vbaVarAdd(v503, v246, v450);
                  v414 = __vbaVarPow(v502, v480, v518);
                  v247 = __vbaVarVargNofree(v478, (void *)raw_slot_2);
                  v248 = __vbaVarMul(v501, v247, v414);
                  v249 = __vbaVarSub(v500, v248, v451);
                  __vbaVarMove(v528, v249);
                  __vbaFreeVarList(2, format, v503);
                  v250 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
                  v251 = __vbaVarSub(out, v518, v250);
                  __vbaVarMove(raw_slot_2a, v251);
                  v252 = __vbaVarSub(out, v549, v517);
                  __vbaVarMove(raw_slot_1a, v252);
                  LODWORD(v499) = 2;
                  scratch[0] = 2;
                  sub_10EE450((unsigned int)raw_slot_0a, (unsigned int)raw_slot_1a, (unsigned int)raw_slot_2a);
                  v395 = __vbaVarMul(out, raw_slot_1a, raw_slot_2a);
                  v253 = __vbaVarPow(v512, scratch, v530);
                  v254 = __vbaVarMul(value, raw_slot_0a, v253);
                  v255 = __vbaVarAdd(format, v254, v395);
                  v256 = __vbaVarMul(v508, v255, v517);
                  v257 = __vbaVarSub(v507, v256, v528);
                  __vbaVarMove(v541, v257);
                  __vbaFreeVarList(2, raw_slot_0a, format);
                  v499 = base;
                  scratch[0] = 5;
                  v258 = __vbaVarSub(out, v544, v541);
                  v259 = __vbaVarMul(v512, v258, scratch);
                  __vbaVarMove(v547, v259);
                }
                else
                {
                  LODWORD(v499) = &off_4583A0;
                  scratch[0] = 32776;
                  if ( __vbaVarTstEq(scratch, v471) != 0 )
                  {
                    v260 = __vbaVarVargNofree(scratch, (void *)raw_slot_3);
                    __vbaVarCopy(v535, v260);
                    v499 = base * 4.0;
                    scratch[0] = 5;
                    v261 = __vbaVarMul(out, v535, scratch);
                    v262 = __vbaVarDiv(v512, &unk_1187024, v261);
                    __vbaVarMove(&unk_11874A8, v262);
                    LODWORD(v499) = 4;
                    scratch[0] = 2;
                    v452 = __vbaVarDiv(out, &unk_11874A8, scratch);
                    v263 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
                    v264 = __vbaVarMul(v512, v263, v452);
                    __vbaVarMove(v514, v264);
                    LODWORD(v499) = 2;
                    scratch[0] = 2;
                    LODWORD(v497) = 2;
                    v496[0] = 2;
                    v453 = __vbaVarPow(out, scratch, v514);
                    v265 = __vbaVarPow(v512, v496, v555);
                    v266 = __vbaVarSub(raw_slot_0a, v265, v453);
                    v267 = __vbaR8Var(v266);
                    left[0] = 5;
                    v495 = sqrt(v267);
                    v268 = __vbaVarSub(value, left, v514);
                    __vbaVarMove(v521, v268);
                    LODWORD(v499) = 1;
                    scratch[0] = 2;
                    v269 = __vbaVarMul(out, &unk_11874A8, v521);
                    v270 = __vbaVarDiv(v512, v269, scratch);
                    v271 = __vbaR8Var(v270);
                    v496[0] = 5;
                    v497 = __FYL2X__(v271, 0.6931471805599453094);
                    v272 = __vbaVarDiv(raw_slot_0a, &unk_11874A8, v496);
                    __vbaVarMove(v532, v272);
                    dword_11872D4 = 1000;
                    LODWORD(v499) = 1000;
                    scratch[0] = 3;
                    v273 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
                    v274 = __vbaVarDiv(out, scratch, v273);
                    __vbaVarMove(v523, v274);
                    __vbaVarCopy(v531, v555);
                    v275 = 0;
                    v468 = dword_11872D4;
                    v539 = 0;
                    while ( v275 <= v468 )
                    {
                      LODWORD(v499) = v275;
                      scratch[0] = 3;
                      v276 = __vbaVarMul(out, v523, scratch);
                      __vbaVarMove(v515, v276);
                      __vbaVarCopy(v540, v515);
                      __vbaVarCopy(v536, v532);
                      do
                      {
                        LODWORD(v499) = 2;
                        scratch[0] = 2;
                        v277 = __vbaVarAdd(out, v536, v540);
                        v278 = __vbaVarDiv(v512, scratch, v277);
                        __vbaVarMove(v527, v278);
                        __vbaFreeVar(out);
                        v279 = __vbaVarMul(v512, v527, &unk_11874A8);
                        v280 = __vbaR8Var(v279);
                        scratch[0] = 5;
                        v281 = v280 * 1.442695040888963407;
                        v282 = rint(v281);
                        v499 = __FSCALE__(__F2XM1__(v281 - v282) + 1.0, v282);
                        v454 = __vbaVarAdd(out, v527, v521);
                        v283 = __vbaVarMul(raw_slot_0a, scratch, v521);
                        v284 = __vbaVarSub(value, v283, v454);
                        v285 = __vbaVarSub(format, v515, v284);
                        __vbaVarMove(v519, v285);
                        __vbaFreeVar(out);
                        LODWORD(v499) = 0;
                        scratch[0] = 32770;
                        v286 = __vbaVarTstLt(scratch, v519);
                        v287 = v540;
                        if ( v286 == 0 )
                          v287 = v536;
                        __vbaVarCopy(v287, v527);
                        v499 = __vbaPowerR8(10.0, -6.0);
                        scratch[0] = 32773;
                        v288 = __vbaVarSub(out, v536, v540);
                        v289 = __vbaVarAbs(v512, v288);
                      }
                      while ( __vbaVarTstLt(scratch, v289) == 0 );
                      LODWORD(v499) = 2;
                      scratch[0] = 2;
                      v290 = __vbaVarMul(raw_slot_0a, v527, &unk_11874A8);
                      v291 = __vbaR8Var(v290);
                      v496[0] = 5;
                      LODWORD(v495) = 2;
                      left[0] = 2;
                      v292 = v291 * 1.442695040888963407;
                      LODWORD(v493) = 2;
                      v492[0] = 2;
                      v293 = rint(v292);
                      v497 = __FSCALE__(__F2XM1__(v292 - v293) + 1.0, v293);
                      v294 = __vbaVarMul(v508, &unk_11874A8, v492);
                      v295 = __vbaVarMul(v507, v527, v294);
                      v296 = __vbaR8Var(v295);
                      v490[0] = 5;
                      v297 = v296 * 1.442695040888963407;
                      v298 = rint(v297);
                      v491 = __FSCALE__(__F2XM1__(v297 - v298) + 1.0, v298);
                      v299 = __vbaVarMul(out, v514, scratch);
                      v300 = __vbaVarMul(v512, v521, v299);
                      v455 = __vbaVarMul(value, v496, v300);
                      v301 = __vbaVarPow(format, left, v521);
                      v302 = __vbaVarMul(v506, v490, v301);
                      v303 = __vbaVarSub(v505, v302, v455);
                      v304 = __vbaR8Var(v303);
                      v488[0] = 5;
                      v489 = sqrt(v304);
                      __vbaVarMove(v530, v488);
                      if ( v539 > 0 )
                      {
                        v495 = base;
                        left[0] = 5;
                        LODWORD(v499) = 2;
                        scratch[0] = 2;
                        LODWORD(v497) = 2;
                        v496[0] = 2;
                        v305 = __vbaVarAdd(out, v530, v531);
                        v306 = __vbaVarDiv(v512, scratch, v305);
                        v307 = __vbaVarPow(raw_slot_0a, v496, v306);
                        v308 = __vbaVarMul(value, v307, left);
                        v309 = __vbaVarMul(format, v523, v308);
                        v310 = __vbaVarAdd(v508, v309, v547);
                        __vbaVarMove(v547, v310);
                        __vbaFreeVar(out);
                      }
                      __vbaVarCopy(v531, v530);
                      v275 = ++v539;
                    }
                  }
                  else
                  {
                    LODWORD(v499) = &off_4583AC;
                    scratch[0] = 32776;
                    if ( __vbaVarTstEq(scratch, v471) != 0 )
                    {
                      v499 = base + base;
                      scratch[0] = 5;
                      v311 = __vbaVarVargNofree(v496, (void *)raw_slot_3);
                      v312 = __vbaVarMul(out, v311, scratch);
                      v313 = __vbaVarDiv(v512, v312, &unk_1187024);
                      __vbaVarMove(v524, v313);
                      v497 = base;
                      v496[0] = 5;
                      LODWORD(v499) = 2;
                      scratch[0] = 2;
                      v314 = __vbaVarPow(out, scratch, v524);
                      v315 = __vbaVarMul(v512, v314, v496);
                      __vbaVarMove(v550, v315);
                      LODWORD(v495) = L"0.00";
                      left[0] = 8;
                      __vbaVarDup(format, left);
                      LODWORD(v499) = 100;
                      LODWORD(v497) = 100;
                      scratch[0] = 2;
                      v496[0] = 2;
                      v316 = __vbaVarMul(out, scratch, v550);
                      v317 = __vbaVarInt(v512, v316);
                      v318 = __vbaVarDiv(raw_slot_0a, v496, v317);
                      __vbaVarMove(value, v318);
                      rtcVarFromFormatVar(v508, value, format, 1, 1);
                      v493 = __vbaR8ErrVar(v508);
                      v492[0] = 5;
                      __vbaVarMove(v550, v492);
                      __vbaFreeVarList(4, value, format, v508, v508);
                      v499 = base;
                      scratch[0] = 5;
                      v319 = __vbaVarDiv(out, scratch, v550);
                      v320 = __vbaR8Var(v319);
                      v496[0] = 5;
                      v497 = sqrt(v320);
                      __vbaVarMove(v524, v496);
                      v499 = base;
                      scratch[0] = 5;
                      v321 = __vbaVarVargNofree(v496, (void *)raw_slot_0);
                      v322 = __vbaVarDiv(out, scratch, v321);
                      v323 = __vbaR8Var(v322);
                      left[0] = 5;
                      v495 = sqrt(v323);
                      __vbaVarMove(v555, left);
                      v499 = base;
                      scratch[0] = 5;
                      v324 = __vbaVarVargNofree(v496, (void *)raw_slot_1);
                      v325 = __vbaVarDiv(out, scratch, v324);
                      v326 = __vbaR8Var(v325);
                      left[0] = 5;
                      v495 = sqrt(v326);
                      __vbaVarMove(v549, left);
                      LODWORD(v499) = 2;
                      scratch[0] = 2;
                      LODWORD(v497) = 2;
                      v496[0] = 2;
                      v456 = __vbaVarPow(out, scratch, v524);
                      v327 = __vbaVarPow(v512, v496, v555);
                      v328 = __vbaVarSub(raw_slot_0a, v327, v456);
                      v329 = __vbaR8Var(v328);
                      left[0] = 5;
                      v495 = sqrt(v329);
                      v330 = __vbaVarAdd(value, left, v524);
                      v331 = __vbaVarDiv(format, v555, v330);
                      v332 = __vbaR8Var(v331);
                      v492[0] = 5;
                      LODWORD(v491) = 2;
                      v490[0] = 2;
                      LODWORD(v489) = 2;
                      v488[0] = 2;
                      v493 = __FYL2X__(v332, 0.6931471805599453094);
                      v457 = __vbaVarPow(v507, v490, v524);
                      v333 = __vbaVarPow(v506, v488, v555);
                      v334 = __vbaVarSub(v505, v333, v457);
                      v487 = sqrt(__vbaR8Var(v334));
                      v486[0] = 5;
                      v335 = __vbaVarMul(v508, v492, v524);
                      v336 = __vbaVarSub(v504, v486, v335);
                      __vbaVarMove(v518, v336);
                      __vbaFreeVar(value);
                      LODWORD(v499) = 2;
                      scratch[0] = 2;
                      LODWORD(v497) = 2;
                      v496[0] = 2;
                      v458 = __vbaVarPow(out, scratch, v524);
                      v337 = __vbaVarPow(v512, v496, v549);
                      v338 = __vbaVarSub(raw_slot_0a, v337, v458);
                      v339 = __vbaR8Var(v338);
                      left[0] = 5;
                      v495 = sqrt(v339);
                      v340 = __vbaVarAdd(value, left, v524);
                      v341 = __vbaVarDiv(format, v549, v340);
                      v342 = __vbaR8Var(v341);
                      v492[0] = 5;
                      LODWORD(v491) = 2;
                      v490[0] = 2;
                      LODWORD(v489) = 2;
                      v488[0] = 2;
                      v493 = __FYL2X__(v342, 0.6931471805599453094);
                      v459 = __vbaVarPow(v507, v490, v524);
                      v343 = __vbaVarPow(v506, v488, v549);
                      v344 = __vbaVarSub(v505, v343, v459);
                      v345 = __vbaR8Var(v344);
                      v486[0] = 5;
                      v487 = sqrt(v345);
                      v346 = __vbaVarMul(v508, v492, v524);
                      v347 = __vbaVarSub(v504, v486, v346);
                      __vbaVarMove(v516, v347);
                      __vbaFreeVar(value);
                      LODWORD(v499) = L"0.00";
                      scratch[0] = 8;
                      __vbaVarDup(raw_slot_0a, scratch);
                      v348 = __vbaVarSub(out, v516, v518);
                      __vbaVarMove(v512, v348);
                      rtcVarFromFormatVar(value, v512, raw_slot_0a, 1, 1);
                      __vbaVargVarMove((void *)raw_slot_2, value);
                      __vbaFreeVarList(2, v512, raw_slot_0a);
                      v499 = base + base;
                      scratch[0] = 5;
                      v349 = __vbaVarVargNofree(v496, (void *)raw_slot_3);
                      v350 = __vbaVarMul(out, v349, scratch);
                      v351 = __vbaVarDiv(v512, v350, &unk_1187024);
                      __vbaVarMove(v524, v351);
                      LODWORD(v499) = 2;
                      scratch[0] = 2;
                      LODWORD(v497) = 2;
                      v496[0] = 2;
                      v460 = __vbaVarPow(out, scratch, v524);
                      v352 = __vbaVarPow(v512, v496, v555);
                      v353 = __vbaVarSub(raw_slot_0a, v352, v460);
                      v354 = __vbaR8Var(v353);
                      left[0] = 5;
                      v495 = sqrt(v354);
                      v355 = __vbaVarAdd(value, left, v524);
                      v356 = __vbaVarDiv(format, v555, v355);
                      v357 = __vbaR8Var(v356);
                      v492[0] = 5;
                      LODWORD(v491) = 2;
                      v490[0] = 2;
                      LODWORD(v489) = 2;
                      v488[0] = 2;
                      v493 = __FYL2X__(v357, 0.6931471805599453094);
                      v461 = __vbaVarPow(v507, v490, v524);
                      v358 = __vbaVarPow(v506, v488, v555);
                      v359 = __vbaVarSub(v505, v358, v461);
                      v360 = __vbaR8Var(v359);
                      v486[0] = 5;
                      v487 = sqrt(v360);
                      v361 = __vbaVarMul(v508, v492, v524);
                      v362 = __vbaVarSub(v504, v486, v361);
                      __vbaVarMove(v552, v362);
                      __vbaFreeVar(value);
                      dword_11872D4 = 1000;
                      LODWORD(v499) = 1000;
                      scratch[0] = 3;
                      v363 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
                      v364 = __vbaVarDiv(out, scratch, v363);
                      __vbaVarMove(v523, v364);
                      __vbaVarCopy(v531, v555);
                      v365 = 0;
                      v467 = dword_11872D4;
                      v539 = 0;
                      while ( v365 <= v467 )
                      {
                        LODWORD(v499) = v365;
                        scratch[0] = 3;
                        v366 = __vbaVarMul(out, v523, scratch);
                        __vbaVarMove(v515, v366);
                        v367 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
                        if ( __vbaVarTstGt(v367, v515) != 0 )
                        {
                          v368 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
                          __vbaVarCopy(v515, v368);
                        }
                        __vbaVarCopy(v546, v555);
                        __vbaVarCopy(v543, v524);
                        do
                        {
                          LODWORD(v499) = 2;
                          scratch[0] = 2;
                          v369 = __vbaVarAdd(out, v543, v546);
                          v370 = __vbaVarDiv(v512, scratch, v369);
                          __vbaVarMove(v530, v370);
                          __vbaFreeVar(out);
                          LODWORD(v499) = 2;
                          scratch[0] = 2;
                          LODWORD(v497) = 2;
                          v496[0] = 2;
                          v462 = __vbaVarPow(out, scratch, v524);
                          v371 = __vbaVarPow(v512, v496, v530);
                          v372 = __vbaVarSub(raw_slot_0a, v371, v462);
                          v373 = __vbaR8Var(v372);
                          left[0] = 5;
                          v495 = sqrt(v373);
                          v374 = __vbaVarAdd(value, left, v524);
                          v375 = __vbaVarDiv(format, v530, v374);
                          v376 = __vbaR8Var(v375);
                          v492[0] = 5;
                          LODWORD(v491) = 2;
                          v490[0] = 2;
                          LODWORD(v489) = 2;
                          v488[0] = 2;
                          v493 = __FYL2X__(v376, 0.6931471805599453094);
                          v463 = __vbaVarPow(v507, v490, v524);
                          v377 = __vbaVarPow(v506, v488, v530);
                          v378 = __vbaVarSub(v505, v377, v463);
                          v379 = __vbaR8Var(v378);
                          v486[0] = 5;
                          v487 = sqrt(v379);
                          v380 = __vbaVarMul(v508, v492, v524);
                          v381 = __vbaVarSub(v504, v486, v380);
                          __vbaVarMove(v529, v381);
                          __vbaFreeVar(value);
                          v382 = __vbaVarSub(out, v529, v552);
                          v499 = __vbaR8ErrVar(v382);
                          scratch[0] = 32773;
                          v383 = __vbaVarTstLt(v515, scratch);
                          v384 = v546;
                          if ( v383 == 0 )
                            v384 = v543;
                          __vbaVarCopy(v384, v530);
                          v499 = __vbaPowerR8(10.0, -6.0);
                          scratch[0] = 32773;
                          v385 = __vbaVarSub(out, v543, v546);
                          v386 = __vbaVarAbs(v512, v385);
                        }
                        while ( __vbaVarTstLt(scratch, v386) == 0 );
                        if ( v539 > 0 )
                        {
                          v495 = base;
                          left[0] = 5;
                          LODWORD(v499) = 2;
                          scratch[0] = 2;
                          LODWORD(v497) = 2;
                          v496[0] = 2;
                          v387 = __vbaVarAdd(out, v530, v531);
                          v388 = __vbaVarDiv(v512, scratch, v387);
                          v389 = __vbaVarPow(raw_slot_0a, v496, v388);
                          v390 = __vbaVarMul(value, v389, left);
                          v391 = __vbaVarMul(format, v523, v390);
                          v392 = __vbaVarAdd(v508, v391, v547);
                          __vbaVarMove(v547, v392);
                          __vbaFreeVar(out);
                        }
                        __vbaVarCopy(v531, v530);
                        v365 = ++v539;
                      }
                    }
                  }
                }
              }
            }
          }
          goto LABEL_17;
        }
        v499 = 99999.99000000001;
        scratch[0] = 32773;
        v63 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
        if ( __vbaVarTstEq(scratch, v63) == 0 )
        {
          LODWORD(v499) = 1;
          scratch[0] = 2;
          v64 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
          v65 = __vbaVarAdd(out, v64, scratch);
          __vbaVarMove(v525, v65);
          LODWORD(v499) = -2;
          scratch[0] = 2;
          v66 = __vbaVarMul(out, v549, scratch);
          v67 = __vbaVarDiv(v512, v555, v66);
          __vbaVarMove(v554, v67);
          LODWORD(v499) = 1;
          scratch[0] = 2;
          v68 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
          v69 = __vbaVarSub(out, v68, scratch);
          __vbaVarMove(v538, v69);
          LODWORD(v499) = 2;
          scratch[0] = 2;
          LODWORD(v497) = 4;
          v496[0] = 2;
          v427 = __vbaVarPow(v512, scratch, v554);
          v70 = __vbaVarMul(raw_slot_0a, v525, v496);
          v71 = __vbaVarMul(value, v538, v70);
          v72 = __vbaVarSub(format, v71, v427);
          v73 = __vbaR8Var(v72);
          left[0] = 5;
          v495 = sqrt(v73);
          LODWORD(v493) = 2;
          v492[0] = 2;
          v74 = __vbaVarNeg(out, v554);
          v428 = __vbaVarAdd(v508, left, v74);
          v75 = __vbaVarMul(v507, v525, v492);
          v76 = __vbaVarDiv(v506, v75, v428);
          v77 = __vbaR8Var(v76);
          v490[0] = 5;
          v491 = __FYL2X__(v77, 0.6931471805599453094);
          __vbaVarMove(v515, v490);
          __vbaFreeVar(v508);
          v78 = __vbaVarVargNofree(scratch, (void *)raw_slot_2);
          v79 = __vbaVarDiv(out, v78, v515);
          __vbaVarMove(v542, v79);
          LODWORD(v499) = dword_1187784;
          scratch[0] = 3;
          v80 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
          v81 = __vbaVarDiv(out, scratch, v80);
          v82 = __vbaVarInt(v512, v81);
          v83 = __vbaI4Var(v82);
          dword_11872D4 = v83;
          if ( v83 == 0 )
          {
            v83 = 1;
            dword_11872D4 = 1;
          }
          LODWORD(v499) = v83;
          scratch[0] = 3;
          v84 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
          v85 = __vbaVarDiv(out, scratch, v84);
          __vbaVarMove(v523, v85);
          __vbaVarCopy(v531, v555);
          v470 = dword_11872D4;
          v86 = 0;
          v539 = 0;
          while ( v86 <= v470 )
          {
            LODWORD(v499) = v86;
            scratch[0] = 3;
            v87 = __vbaVarMul(out, v523, scratch);
            __vbaVarMove(v515, v87);
            LODWORD(v499) = 2;
            scratch[0] = 2;
            LODWORD(v497) = 1;
            v496[0] = 2;
            v88 = __vbaVarMul(raw_slot_0a, v515, v542);
            v89 = __vbaR8Var(v88);
            v492[0] = 5;
            LODWORD(v491) = 1;
            v490[0] = 2;
            v90 = v89 * 1.442695040888963407;
            v91 = rint(v90);
            v493 = __FSCALE__(__F2XM1__(v90 - v91) + 1.0, v91);
            v92 = __vbaVarNeg(v508, v542);
            v93 = __vbaVarMul(v507, v515, v92);
            v94 = __vbaR8Var(v93);
            v486[0] = 5;
            v95 = v94 * 1.442695040888963407;
            v96 = rint(v95);
            v487 = __FSCALE__(__F2XM1__(v95 - v96) + 1.0, v96);
            v429 = __vbaVarDiv(out, scratch, v555);
            v97 = __vbaVarVargNofree(left, (void *)raw_slot_5);
            v98 = __vbaVarAdd(v512, v97, v496);
            v402 = __vbaVarMul(value, v492, v98);
            v99 = __vbaVarVargNofree(v488, (void *)raw_slot_5);
            v100 = __vbaVarSub(format, v99, v490);
            v101 = __vbaVarMul(v506, v486, v100);
            v102 = __vbaVarAdd(v505, v101, v402);
            v103 = __vbaVarMul(v504, v102, v429);
            __vbaVarMove(v530, v103);
            __vbaFreeVarList(2, v512, v505);
            if ( v539 > 0 )
            {
              v495 = base;
              left[0] = 5;
              LODWORD(v499) = 2;
              scratch[0] = 2;
              LODWORD(v497) = 2;
              v496[0] = 2;
              v104 = __vbaVarAdd(out, v530, v531);
              v105 = __vbaVarDiv(v512, scratch, v104);
              v106 = __vbaVarPow(raw_slot_0a, v496, v105);
              v107 = __vbaVarMul(value, v106, left);
              v108 = __vbaVarMul(format, v523, v107);
              v109 = __vbaVarAdd(v508, v108, v544);
              __vbaVarMove(v544, v109);
              __vbaFreeVar(out);
            }
            __vbaVarCopy(v531, v530);
            v86 = ++v539;
          }
          LODWORD(v499) = 0;
          scratch[0] = 32770;
          if ( __vbaVarTstEq(scratch, v542) == 0 )
          {
            v499 = base;
            scratch[0] = 5;
            LODWORD(v495) = 2;
            left[0] = 2;
            LODWORD(v493) = 2;
            v492[0] = 2;
            LODWORD(v491) = 3;
            v490[0] = 2;
            v113 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
            v431 = __vbaVarMul(out, v113, scratch);
            v403 = __vbaVarPow(v512, left, v555);
            v114 = __vbaVarMul(raw_slot_0a, v549, v555);
            v404 = __vbaVarAdd(value, v114, v403);
            v115 = __vbaVarPow(format, v492, v549);
            v116 = __vbaVarAdd(v508, v115, v404);
            v117 = __vbaVarMul(v507, v116, v431);
            v118 = __vbaVarDiv(v506, v490, v117);
            __vbaVarMove(v541, v118);
            __vbaFreeVarList(2, value, v508);
            LODWORD(v499) = 1;
            scratch[0] = 2;
            LODWORD(v495) = 2;
            left[0] = 2;
            LODWORD(v493) = 2;
            v492[0] = 2;
            LODWORD(v491) = 1;
            v490[0] = 2;
            LODWORD(v487) = 2;
            v486[0] = 2;
            LODWORD(v485) = 2;
            v484[0] = 2;
            v119 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
            v120 = __vbaVarAdd(out, v119, scratch);
            v432 = __vbaVarPow(v512, left, v120);
            v121 = __vbaVarMul(raw_slot_0a, v542, v492);
            v433 = __vbaVarDiv(value, v121, v432);
            v122 = __vbaVarVargNofree(v488, (void *)raw_slot_5);
            v123 = __vbaVarSub(format, v122, v490);
            v405 = __vbaVarPow(v508, v486, v123);
            v124 = __vbaVarMul(v507, v542, v484);
            v125 = __vbaVarDiv(v506, v124, v405);
            v126 = __vbaVarSub(v505, v125, v433);
            __vbaVarMove(v537, v126);
            __vbaFreeVar(out);
            LODWORD(v499) = 1;
            scratch[0] = 2;
            LODWORD(v495) = 2;
            left[0] = 2;
            LODWORD(v493) = 2;
            v492[0] = 2;
            v434 = __vbaVarMul(raw_slot_0a, v542, v492);
            v127 = __vbaVarVargNofree(v490, (void *)raw_slot_2);
            v128 = __vbaVarMul(value, v127, v434);
            v129 = __vbaR8Var(v128);
            v488[0] = 5;
            LODWORD(v487) = 2;
            v486[0] = 2;
            v130 = v129 * 1.442695040888963407;
            v131 = rint(v130);
            v489 = __FSCALE__(__F2XM1__(v130 - v131) + 1.0, v131);
            v132 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
            v133 = __vbaVarAdd(out, v132, scratch);
            v134 = __vbaVarPow(v512, left, v133);
            v435 = __vbaVarMul(format, v488, v134);
            v135 = __vbaVarMul(v508, v542, v486);
            v136 = __vbaVarDiv(v507, v135, v435);
            __vbaVarMove(v534, v136);
            __vbaFreeVar(out);
            LODWORD(v499) = 1;
            scratch[0] = 2;
            LODWORD(v495) = 2;
            left[0] = 2;
            LODWORD(v493) = -2;
            v492[0] = 2;
            v436 = __vbaVarMul(raw_slot_0a, v542, v492);
            v137 = __vbaVarVargNofree(v490, (void *)raw_slot_2);
            v138 = __vbaVarMul(value, v137, v436);
            v139 = __vbaR8Var(v138);
            v488[0] = 5;
            LODWORD(v487) = 2;
            v140 = v139 * 1.442695040888963407;
            v486[0] = 2;
            v141 = rint(v140);
            v489 = __FSCALE__(__F2XM1__(v140 - v141) + 1.0, v141);
            v142 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
            v143 = __vbaVarSub(out, v142, scratch);
            v144 = __vbaVarPow(v512, left, v143);
            v406 = __vbaVarMul(format, v488, v144);
            v145 = __vbaVarMul(v508, v542, v486);
            v146 = __vbaVarDiv(v507, v145, v406);
            v147 = __vbaVarSub(v506, v146, v534);
            __vbaVarMove(v534, v147);
            LODWORD(v499) = 1;
            LODWORD(v493) = 1;
            LODWORD(v495) = 2;
            left[0] = 2;
            scratch[0] = 2;
            v492[0] = 2;
            v148 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
            v149 = __vbaVarAdd(out, v148, scratch);
            v407 = __vbaVarMul(v512, v149, left);
            v150 = __vbaVarVargNofree(v490, (void *)raw_slot_5);
            v151 = __vbaVarSub(raw_slot_0a, v150, v492);
            v408 = __vbaVarMul(value, v151, v407);
            v152 = __vbaVarVargNofree(v488, (void *)raw_slot_2);
            v153 = __vbaVarMul(format, v152, v408);
            v154 = __vbaVarAdd(v508, v153, v534);
            __vbaVarMove(v534, v154);
            __vbaFreeVar(out);
            v497 = base;
            v496[0] = 5;
            LODWORD(v499) = 2;
            scratch[0] = 2;
            LODWORD(v495) = 4;
            left[0] = 2;
            v155 = __vbaVarPow(out, scratch, v555);
            v156 = __vbaVarMul(v512, v155, v496);
            v437 = __vbaVarDiv(raw_slot_0a, left, v156);
            v157 = __vbaVarSub(value, v537, v534);
            v158 = __vbaVarMul(format, v157, v437);
            __vbaVarMove(v533, v158);
            LODWORD(v499) = 100;
            scratch[0] = 32770;
            v159 = __vbaVarVargNofree(v496, (void *)raw_slot_5);
            if ( __vbaVarTstGt(scratch, v159) != 0 )
            {
              if ( __vbaVarTstLt(v541, v544) != 0 )
              {
                __vbaVarCopy(v547, v544);
                goto LABEL_17;
              }
            }
            else if ( __vbaVarTstLt(v541, v533) != 0 )
            {
              __vbaVarCopy(v547, v533);
              goto LABEL_17;
            }
            __vbaVarCopy(v547, v541);
            goto LABEL_17;
          }
          v497 = base;
          v496[0] = 5;
          LODWORD(v499) = 2;
          scratch[0] = 2;
          v110 = __vbaVarPow(out, scratch, v555);
          v430 = __vbaVarMul(v512, v110, v496);
          v111 = __vbaVarVargNofree(left, (void *)raw_slot_2);
          v112 = __vbaVarMul(raw_slot_0a, v111, v430);
          __vbaVarMove(v547, v112);
LABEL_17:
          LODWORD(v497) = L"0.000";
          v496[0] = 8;
          __vbaVarDup(raw_slot_0a, v496);
          LODWORD(v499) = 1000;
          scratch[0] = 2;
          v56 = __vbaVarDiv(out, scratch, v547);
          __vbaVarMove(v512, v56);
          rtcVarFromFormatVar(value, v512, raw_slot_0a, 1, 1);
          __vbaVargVarMove((void *)raw_slot_7, value);
          __vbaFreeVarList(2, v512, raw_slot_0a);
          goto LABEL_87;
        }
LABEL_9:
        v499 = base;
        scratch[0] = 5;
        LODWORD(v495) = 2;
        left[0] = 2;
        LODWORD(v493) = 2;
        v492[0] = 2;
        LODWORD(v491) = 3;
        v490[0] = 2;
        v44 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
        v422 = __vbaVarMul(out, v44, scratch);
        v398 = __vbaVarPow(v512, left, v555);
        v45 = __vbaVarMul(raw_slot_0a, v549, v555);
        v399 = __vbaVarAdd(value, v45, v398);
        v46 = __vbaVarPow(format, v492, v549);
        v47 = __vbaVarAdd(v508, v46, v399);
        v48 = __vbaVarMul(v507, v47, v422);
        v49 = __vbaVarDiv(v506, v490, v48);
        __vbaVarMove(v547, v49);
        __vbaFreeVarList(2, value, v508);
        goto LABEL_17;
      }
      v424 = __vbaVarVargNofree(scratch, (void *)raw_slot_1);
      v51 = __vbaVarVargNofree(v496, (void *)raw_slot_0);
      v52 = __vbaVarDiv(out, v51, v424);
      v53 = __vbaR8Var(v52);
      left[0] = 5;
      v495 = __FYL2X__(v53, 0.6931471805599453094);
      v54 = __vbaVarVargNofree(v492, (void *)raw_slot_2);
      v55 = __vbaVarDiv(v512, v54, left);
      __vbaVarMove(v542, v55);
      LODWORD(v499) = 0;
      scratch[0] = 32770;
      if ( __vbaVarTstEq(scratch, v542) != 0 )
      {
        v425 = __vbaVarVargNofree(scratch, (void *)raw_slot_0);
        v401 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
        v50 = __vbaVarMul(out, v401, v425);
      }
      else
      {
        v57 = __vbaVarVargNofree(v496, (void *)raw_slot_2);
        v58 = __vbaVarMul(v512, v57, v542);
        v59 = __vbaR8Var(v58);
        left[0] = 5;
        v60 = v59 * 1.442695040888963407;
        v61 = rint(v60);
        v495 = __FSCALE__(__F2XM1__(v60 - v61) + 1.0, v61) - 1.0;
        v62 = __vbaVarVargNofree(scratch, (void *)raw_slot_0);
        v426 = __vbaVarDiv(out, v542, v62);
        v50 = __vbaVarMul(raw_slot_0a, left, v426);
      }
    }
    __vbaVarMove(v547, v50);
    goto LABEL_17;
  }
  LODWORD(v499) = 0;
  scratch[0] = 2;
  __vbaVargVarMove((void *)raw_slot_7, scratch);
LABEL_87:
  __vbaFreeVar(v471);
  __vbaFreeVar(v555);
  __vbaFreeVar(v554);
  __vbaFreeVar(v553);
  __vbaFreeVar(v552);
  __vbaFreeVar(v551);
  __vbaFreeVar(v550);
  __vbaFreeVar(v549);
  __vbaFreeVar(right);
  __vbaFreeVar(v547);
  __vbaFreeVar(v546);
  __vbaFreeVar(v545);
  __vbaFreeVar(v544);
  __vbaFreeVar(v543);
  __vbaFreeVar(v542);
  __vbaFreeVar(v541);
  __vbaFreeVar(v540);
  __vbaFreeVar(v538);
  __vbaFreeVar(v537);
  __vbaFreeVar(v536);
  __vbaFreeVar(v535);
  __vbaFreeVar(v534);
  __vbaFreeVar(v533);
  __vbaFreeVar(v532);
  __vbaFreeVar(v531);
  __vbaFreeVar(v530);
  __vbaFreeVar(v529);
  __vbaFreeVar(v528);
  __vbaFreeVar(v527);
  __vbaFreeVar(raw_slot_2a);
  __vbaFreeVar(v525);
  __vbaFreeVar(v524);
  __vbaFreeVar(v523);
  __vbaFreeVar(raw_slot_1a);
  __vbaFreeVar(v521);
  __vbaFreeVar(v520);
  __vbaFreeVar(v519);
  __vbaFreeVar(v518);
  __vbaFreeVar(v517);
  __vbaFreeVar(v516);
  __vbaFreeVar(v515);
  __vbaFreeVar(v514);
  return result;
}

