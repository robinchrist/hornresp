unsigned int __stdcall sub_8A5E60(unsigned int raw_slot_0)
{
  int v1; // ebx
  int v2; // edi
  int v3; // esi
  int v4; // ecx
  void *v5; // eax
  void *v6; // esi
  int v7; // eax
  void *v8; // esi
  int v9; // eax
  void *v10; // eax
  int *v11; // eax
  int v12; // ecx
  int v13; // eax
  int v14; // edx
  int v15; // eax
  void *v16; // eax
  int *v17; // eax
  int v18; // ecx
  int v19; // eax
  int v20; // edx
  int v21; // eax
  void *v22; // eax
  int *v23; // eax
  int v24; // ecx
  int v25; // eax
  int v26; // edx
  int v27; // eax
  void *v28; // eax
  int *v29; // eax
  int v30; // ecx
  int v31; // eax
  void *v32; // eax
  int *v33; // eax
  int v34; // ecx
  int v35; // eax
  int v36; // edx
  int v37; // eax
  void *v38; // eax
  void *v39; // eax
  void *v40; // eax
  void *v41; // eax
  int *v42; // eax
  int v43; // ecx
  int v44; // eax
  int v45; // edx
  int v46; // eax
  void *v47; // eax
  void *v48; // eax
  int *v49; // eax
  int v50; // ecx
  int v51; // eax
  int v52; // edx
  int v53; // eax
  void *(__stdcall *v54)(void *, void *, void *); // edi
  void *v55; // eax
  double v56; // st7
  void *v57; // eax
  void *v58; // eax
  void *v59; // eax
  void *v60; // eax
  void *v61; // eax
  void *v62; // eax
  double v63; // st7
  double v64; // st7
  void *v65; // eax
  double v66; // st7
  void *v67; // eax
  void *v68; // eax
  double v69; // st7
  void *v70; // eax
  void *v71; // eax
  void *v72; // eax
  void *v73; // eax
  double v74; // st7
  void *v75; // eax
  void *v76; // eax
  void *v77; // eax
  void *v78; // eax
  int *v79; // eax
  int v80; // ecx
  int v81; // eax
  void *v82; // eax
  int *v83; // eax
  int v84; // ecx
  int v85; // eax
  int v86; // edx
  int v87; // eax
  int v88; // eax
  void *v89; // eax
  int *v90; // eax
  int v91; // ecx
  int v92; // eax
  int v93; // edx
  int v94; // eax
  void *v95; // eax
  int *v96; // eax
  int v97; // ecx
  int v98; // eax
  int v99; // edx
  int v100; // eax
  void *v101; // eax
  int *v102; // eax
  int v103; // ecx
  int v104; // eax
  int v105; // edx
  int v106; // eax
  int v107; // eax
  void *v108; // eax
  void *v109; // eax
  void *v110; // eax
  double v111; // st7
  void *v112; // eax
  void *v113; // eax
  void *v114; // eax
  void *v115; // eax
  double v116; // st7
  void *v117; // eax
  void *v118; // eax
  double v119; // st7
  long double v120; // st7
  long double v121; // rt1
  void *v122; // eax
  void *v123; // eax
  void *v124; // eax
  void *v125; // eax
  double v126; // st7
  void *v127; // eax
  void *v128; // eax
  void *v129; // eax
  void *v130; // eax
  void *v131; // eax
  void *v132; // eax
  void *v133; // eax
  void *v134; // eax
  int *v135; // eax
  int v136; // ecx
  int v137; // eax
  int v138; // edx
  int v139; // eax
  void *v140; // eax
  int *v141; // eax
  int v142; // ecx
  int v143; // eax
  int v144; // edx
  int v145; // eax
  int v146; // eax
  int v147; // edx
  int v148; // eax
  void *v149; // eax
  void *v150; // eax
  int *v151; // eax
  int v152; // ecx
  int v153; // eax
  int v154; // edx
  int v155; // eax
  int v156; // eax
  void *v157; // eax
  int *v158; // eax
  int v159; // ecx
  int v160; // eax
  int v161; // edx
  int v162; // eax
  void *v163; // eax
  void *v164; // eax
  void *v165; // eax
  void *v166; // eax
  int v167; // eax
  void *v168; // eax
  void *v169; // eax
  void *v170; // eax
  void *v171; // eax
  int *v172; // eax
  int v173; // ecx
  int v174; // eax
  int v175; // edx
  int v176; // eax
  void *v177; // edx
  void *v178; // eax
  double v179; // st6
  void *v180; // eax
  void *v181; // eax
  double v182; // st7
  void *v183; // eax
  void *v184; // eax
  double v185; // st7
  long double v186; // st7
  long double v187; // rtt
  void *v188; // eax
  void *v189; // eax
  double v190; // st7
  void *v191; // eax
  void *v192; // eax
  void *v193; // eax
  void *v194; // eax
  void *v195; // eax
  double v196; // st7
  void *v197; // eax
  void *v198; // eax
  void *v199; // eax
  void *v200; // eax
  void *v201; // eax
  void *v202; // eax
  int *v203; // eax
  int v204; // ecx
  int v205; // eax
  int v206; // edx
  int v207; // eax
  void *v208; // eax
  void *v209; // eax
  double v210; // st7
  void *v211; // eax
  void *v212; // eax
  double v213; // st7
  void *v214; // eax
  int *v215; // eax
  int v216; // ecx
  int v217; // eax
  int v218; // edx
  int v219; // eax
  double v220; // st7
  double v221; // st7
  void *v222; // eax
  void *v223; // eax
  long double v224; // st7
  long double v225; // rt1
  void *v226; // eax
  void *v227; // eax
  long double v228; // st7
  long double v229; // rt2
  _DWORD *v230; // edx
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
  double v241; // st7
  _DWORD *v242; // edx
  void *v243; // eax
  double v244; // st7
  void *v245; // eax
  double v246; // st7
  void *v247; // eax
  int *v248; // eax
  int v249; // ecx
  int v250; // eax
  int v251; // edx
  int v252; // eax
  double v253; // st7
  double v254; // st7
  void *v255; // eax
  long double v256; // st7
  double v257; // st7
  void *v258; // eax
  void *v259; // eax
  void *v260; // eax
  void *v261; // eax
  void *v262; // eax
  long double v263; // st7
  double v264; // st7
  double v265; // st7
  double v266; // st7
  void *v267; // eax
  void *v268; // eax
  void *v269; // eax
  double v270; // st7
  double v271; // st7
  void *v272; // eax
  int *v273; // eax
  int v274; // ecx
  int v275; // eax
  void *v276; // eax
  void *v277; // eax
  void *v278; // eax
  void *v279; // edx
  void *v280; // eax
  void *v281; // eax
  double v282; // st7
  double v283; // st7
  void *v284; // eax
  void *v285; // eax
  void *v286; // eax
  void *v287; // eax
  void *v288; // eax
  void *v289; // eax
  double v290; // st7
  double v291; // st7
  double v292; // st7
  void *v293; // eax
  void *v294; // eax
  void *v295; // eax
  double v296; // st7
  double v297; // st7
  __int16 v298; // ax
  _DWORD *v299; // ecx
  void *v300; // eax
  void *v301; // eax
  void *v302; // eax
  double v303; // st7
  void *v304; // eax
  double v305; // st7
  double v306; // st7
  void *v307; // eax
  void *v308; // eax
  void *v309; // eax
  void *v310; // eax
  void *v311; // eax
  void *v312; // eax
  void *v313; // eax
  int *v314; // eax
  int v315; // ecx
  int v316; // eax
  int v317; // edx
  int v318; // eax
  void *v319; // eax
  double v320; // st7
  void *v321; // eax
  double v322; // st7
  void *v323; // eax
  void *v324; // eax
  void *v325; // eax
  double v326; // st7
  double v327; // st7
  void *v328; // eax
  void *v329; // eax
  double v330; // st7
  void *v331; // eax
  void *v332; // eax
  void *v333; // eax
  void *v334; // eax
  void *v335; // eax
  void *v336; // eax
  void *v337; // eax
  void *v338; // eax
  void *v339; // eax
  void *v340; // eax
  void *v341; // eax
  void *v342; // eax
  __int16 v343; // ax
  void *v344; // eax
  void *v345; // eax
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
  __int16 v356; // ax
  _DWORD *v357; // eax
  void *v358; // eax
  int *v359; // eax
  int v360; // ecx
  int v361; // eax
  int v362; // edx
  int v363; // eax
  void *v364; // eax
  int *v365; // eax
  int v366; // ecx
  int v367; // eax
  int v368; // edx
  int v369; // eax
  void *v370; // eax
  void *v371; // eax
  void *v372; // eax
  void *v373; // eax
  void *v374; // eax
  double v375; // st7
  void *v376; // eax
  void *v377; // eax
  double v378; // st7
  void *v379; // eax
  void *v380; // eax
  void *v381; // eax
  double v382; // st6
  void *v383; // eax
  void *v384; // eax
  void *v385; // eax
  void *v386; // eax
  void *v387; // eax
  double v388; // st7
  long double v389; // st7
  long double v390; // rt0
  void *v391; // eax
  void *v392; // eax
  void *v393; // eax
  __int16 v394; // ax
  _DWORD *v395; // ecx
  void *v396; // eax
  void *v397; // eax
  double v398; // st7
  long double v399; // st7
  long double v400; // rt1
  void *v401; // eax
  void *v402; // eax
  double v403; // st7
  long double v404; // st7
  long double v405; // rt2
  void *v406; // eax
  void *v407; // eax
  void *v408; // eax
  void *v409; // eax
  void *v410; // eax
  double v411; // st7
  void *v412; // eax
  int *v413; // eax
  int v414; // ecx
  int v415; // eax
  int v416; // edx
  int v417; // eax
  void *v418; // eax
  double v419; // st7
  void *v420; // eax
  void *v421; // eax
  void *v422; // eax
  void *v423; // eax
  void *v424; // eax
  void *v425; // eax
  double v426; // st7
  void *v427; // eax
  void *v428; // eax
  double v429; // st6
  void *v430; // eax
  void *v431; // eax
  double v432; // st7
  void *v433; // eax
  void *v434; // edx
  void *v435; // eax
  void *v436; // eax
  void *v437; // eax
  void *v438; // eax
  double v439; // st7
  void *v440; // eax
  void *v441; // eax
  double v442; // st7
  void *v443; // eax
  void *v444; // eax
  double v445; // st6
  void *v446; // eax
  void *v447; // eax
  double v448; // st7
  void *v449; // eax
  void *v450; // edx
  void *v451; // eax
  __int16 v452; // ax
  _DWORD *v453; // ecx
  void *v454; // eax
  void *v455; // eax
  void *v456; // eax
  double v457; // st7
  void *v458; // eax
  int *v459; // eax
  int v460; // ecx
  int v461; // eax
  int v462; // edx
  int v463; // eax
  void *v464; // eax
  int *v465; // eax
  int v466; // ecx
  int v467; // eax
  int v468; // edx
  int v469; // eax
  void *v470; // eax
  void *v471; // eax
  void *v472; // eax
  double v473; // st7
  void *v474; // eax
  void *v475; // eax
  void *v476; // eax
  void *v477; // eax
  double v478; // st7
  void *v479; // eax
  void *v480; // eax
  void *v481; // eax
  double v482; // st7
  void *v483; // eax
  void *v484; // eax
  double v485; // st7
  void *v486; // eax
  void *v487; // eax
  double v488; // st7
  long double v489; // st7
  long double v490; // rt2
  void *v491; // eax
  void *v492; // eax
  double v493; // st7
  long double v494; // st7
  long double v495; // rtt
  void *v496; // eax
  void *v497; // eax
  void *v498; // eax
  void *v499; // eax
  void *v500; // eax
  __int16 v501; // ax
  void *v502; // eax
  void *v503; // eax
  void *v504; // eax
  void *v505; // eax
  void *v506; // eax
  double v507; // st7
  void *v508; // eax
  double v509; // st7
  void *v510; // eax
  void *v511; // eax
  void *v512; // eax
  void *v513; // eax
  double v514; // st7
  void *v515; // eax
  void *v516; // eax
  void *v517; // eax
  void *v518; // eax
  void *v519; // eax
  void *v520; // eax
  void *v521; // eax
  void *v522; // eax
  void *v523; // eax
  unsigned int result; // eax
  void *v525; // [esp+1E0h] [ebp-4D0h]
  void *v526; // [esp+1E0h] [ebp-4D0h]
  void *v527; // [esp+1E0h] [ebp-4D0h]
  void *v528; // [esp+1E0h] [ebp-4D0h]
  void *v529; // [esp+1E0h] [ebp-4D0h]
  double v530; // [esp+1E0h] [ebp-4D0h]
  double v531; // [esp+1E0h] [ebp-4D0h]
  double v532; // [esp+1E0h] [ebp-4D0h]
  double v533; // [esp+1E0h] [ebp-4D0h]
  void *v534; // [esp+1E0h] [ebp-4D0h]
  void *v535; // [esp+1E0h] [ebp-4D0h]
  void *v536; // [esp+1E0h] [ebp-4D0h]
  void *v537; // [esp+1E4h] [ebp-4CCh]
  void *v538; // [esp+1E4h] [ebp-4CCh]
  void *v539; // [esp+1E4h] [ebp-4CCh]
  void *v540; // [esp+1E4h] [ebp-4CCh]
  void *v541; // [esp+1E4h] [ebp-4CCh]
  void *v542; // [esp+1E4h] [ebp-4CCh]
  void *v543; // [esp+1E4h] [ebp-4CCh]
  void *v544; // [esp+1E4h] [ebp-4CCh]
  void *v545; // [esp+1E4h] [ebp-4CCh]
  void *v546; // [esp+1E4h] [ebp-4CCh]
  void *v547; // [esp+1E4h] [ebp-4CCh]
  void *v548; // [esp+1E4h] [ebp-4CCh]
  void *v549; // [esp+1E4h] [ebp-4CCh]
  void *v550; // [esp+1E4h] [ebp-4CCh]
  void *v551; // [esp+1E4h] [ebp-4CCh]
  void *v552; // [esp+1E4h] [ebp-4CCh]
  void *v553; // [esp+1E4h] [ebp-4CCh]
  void *v554; // [esp+1E4h] [ebp-4CCh]
  void *v555; // [esp+1E4h] [ebp-4CCh]
  void *v556; // [esp+1E4h] [ebp-4CCh]
  void *v557; // [esp+1E4h] [ebp-4CCh]
  void *v558; // [esp+1E4h] [ebp-4CCh]
  void *v559; // [esp+1E4h] [ebp-4CCh]
  void *v560; // [esp+1E4h] [ebp-4CCh]
  void *v561; // [esp+1E4h] [ebp-4CCh]
  void *v562; // [esp+1E4h] [ebp-4CCh]
  void *v563; // [esp+1E4h] [ebp-4CCh]
  void *v564; // [esp+1E4h] [ebp-4CCh]
  void *v565; // [esp+1E4h] [ebp-4CCh]
  void *v566; // [esp+1E4h] [ebp-4CCh]
  void *v567; // [esp+1E4h] [ebp-4CCh]
  int v568; // [esp+1E8h] [ebp-4C8h] BYREF
  int v569; // [esp+1ECh] [ebp-4C4h]
  int v570; // [esp+1F0h] [ebp-4C0h]
  int v571; // [esp+1F4h] [ebp-4BCh]
  int v572; // [esp+1F8h] [ebp-4B8h]
  int v573; // [esp+1FCh] [ebp-4B4h]
  void *v574; // [esp+200h] [ebp-4B0h]
  int v575; // [esp+204h] [ebp-4ACh]
  int v576; // [esp+208h] [ebp-4A8h]
  int v577; // [esp+20Ch] [ebp-4A4h]
  int v578; // [esp+210h] [ebp-4A0h]
  int v579; // [esp+214h] [ebp-49Ch]
  int v580; // [esp+218h] [ebp-498h]
  void *v581; // [esp+21Ch] [ebp-494h]
  int v582; // [esp+220h] [ebp-490h]
  __int16 v583; // [esp+224h] [ebp-48Ch]
  int v584; // [esp+228h] [ebp-488h]
  int v585; // [esp+240h] [ebp-470h]
  int v586; // [esp+248h] [ebp-468h]
  int v587; // [esp+250h] [ebp-460h]
  int v588; // [esp+258h] [ebp-458h]
  int v589; // [esp+260h] [ebp-450h]
  int v590; // [esp+268h] [ebp-448h]
  int v591; // [esp+270h] [ebp-440h]
  int v592; // [esp+278h] [ebp-438h]
  int v593; // [esp+280h] [ebp-430h]
  int v594; // [esp+288h] [ebp-428h]
  int v595; // [esp+290h] [ebp-420h]
  int v596; // [esp+298h] [ebp-418h]
  void *v597; // [esp+2A0h] [ebp-410h] BYREF
  int v598; // [esp+2A4h] [ebp-40Ch]
  void *v599; // [esp+2ACh] [ebp-404h]
  void *v600; // [esp+2B4h] [ebp-3FCh]
  void *v601; // [esp+2BCh] [ebp-3F4h]
  void *v602; // [esp+2C4h] [ebp-3ECh]
  long double base; // [esp+2D0h] [ebp-3E0h]
  _DWORD v604[2]; // [esp+2D8h] [ebp-3D8h] BYREF
  long double v605; // [esp+2E0h] [ebp-3D0h]
  _DWORD v606[2]; // [esp+2E8h] [ebp-3C8h] BYREF
  long double v607; // [esp+2F0h] [ebp-3C0h]
  _DWORD v608[2]; // [esp+2F8h] [ebp-3B8h] BYREF
  long double v609; // [esp+300h] [ebp-3B0h]
  _DWORD v610[2]; // [esp+308h] [ebp-3A8h] BYREF
  long double v611; // [esp+310h] [ebp-3A0h]
  _DWORD v612[2]; // [esp+318h] [ebp-398h] BYREF
  double v613; // [esp+320h] [ebp-390h]
  _DWORD right[2]; // [esp+328h] [ebp-388h] BYREF
  double v615; // [esp+330h] [ebp-380h]
  _DWORD source[2]; // [esp+338h] [ebp-378h] BYREF
  double v617; // [esp+340h] [ebp-370h]
  _DWORD v618[4]; // [esp+348h] [ebp-368h] BYREF
  _DWORD v619[4]; // [esp+358h] [ebp-358h] BYREF
  _DWORD v620[4]; // [esp+368h] [ebp-348h] BYREF
  _DWORD v621[4]; // [esp+378h] [ebp-338h] BYREF
  _DWORD value[4]; // [esp+388h] [ebp-328h] BYREF
  unsigned int raw_slot_1[4]; // [esp+398h] [ebp-318h] BYREF
  _DWORD v624[4]; // [esp+3A8h] [ebp-308h] BYREF
  _DWORD v625[4]; // [esp+3B8h] [ebp-2F8h] BYREF
  _DWORD left[4]; // [esp+3C8h] [ebp-2E8h] BYREF
  _DWORD v627[2]; // [esp+3D8h] [ebp-2D8h] BYREF
  void *v628; // [esp+3E0h] [ebp-2D0h]
  int *v629; // [esp+3E8h] [ebp-2C8h] BYREF
  void *v630; // [esp+3ECh] [ebp-2C4h] BYREF
  void *object; // [esp+3F0h] [ebp-2C0h] BYREF
  void *out; // [esp+3F4h] [ebp-2BCh] BYREF
  void *second; // [esp+3F8h] [ebp-2B8h] BYREF
  void *string; // [esp+3FCh] [ebp-2B4h] BYREF
  _DWORD v635[4]; // [esp+400h] [ebp-2B0h] BYREF
  _DWORD v636[4]; // [esp+410h] [ebp-2A0h] BYREF
  _DWORD v637[4]; // [esp+420h] [ebp-290h] BYREF
  _DWORD v638[4]; // [esp+430h] [ebp-280h] BYREF
  _DWORD v639[4]; // [esp+440h] [ebp-270h] BYREF
  _DWORD v640[4]; // [esp+450h] [ebp-260h] BYREF
  _DWORD v641[4]; // [esp+460h] [ebp-250h] BYREF
  _DWORD v642[4]; // [esp+470h] [ebp-240h] BYREF
  _DWORD v643[4]; // [esp+480h] [ebp-230h] BYREF
  _DWORD v644[4]; // [esp+490h] [ebp-220h] BYREF
  _DWORD v645[4]; // [esp+4A0h] [ebp-210h] BYREF
  _DWORD v646[4]; // [esp+4B0h] [ebp-200h] BYREF
  int i; // [esp+4C0h] [ebp-1F0h]
  _DWORD v648[4]; // [esp+4C4h] [ebp-1ECh] BYREF
  _DWORD v649[4]; // [esp+4D4h] [ebp-1DCh] BYREF
  _DWORD v650[4]; // [esp+4E4h] [ebp-1CCh] BYREF
  _DWORD v651[4]; // [esp+4F4h] [ebp-1BCh] BYREF
  _DWORD v652[4]; // [esp+504h] [ebp-1ACh] BYREF
  _DWORD v653[4]; // [esp+514h] [ebp-19Ch] BYREF
  _DWORD v654[4]; // [esp+524h] [ebp-18Ch] BYREF
  _DWORD v655[4]; // [esp+534h] [ebp-17Ch] BYREF
  _DWORD v656[4]; // [esp+544h] [ebp-16Ch] BYREF
  _DWORD v657[4]; // [esp+554h] [ebp-15Ch] BYREF
  _DWORD v658[4]; // [esp+564h] [ebp-14Ch] BYREF
  _DWORD v659[4]; // [esp+574h] [ebp-13Ch] BYREF
  _DWORD v660[4]; // [esp+584h] [ebp-12Ch] BYREF
  _DWORD v661[4]; // [esp+594h] [ebp-11Ch] BYREF
  _DWORD v662[4]; // [esp+5A4h] [ebp-10Ch] BYREF
  _DWORD v663[4]; // [esp+5B4h] [ebp-FCh] BYREF
  _DWORD v664[4]; // [esp+5C4h] [ebp-ECh] BYREF
  int v665; // [esp+5D4h] [ebp-DCh]
  int v666; // [esp+5D8h] [ebp-D8h]
  _DWORD v667[4]; // [esp+5DCh] [ebp-D4h] BYREF
  _DWORD v668[4]; // [esp+5ECh] [ebp-C4h] BYREF
  _DWORD v669[4]; // [esp+5FCh] [ebp-B4h] BYREF
  _DWORD v670[4]; // [esp+60Ch] [ebp-A4h] BYREF
  _DWORD v671[4]; // [esp+61Ch] [ebp-94h] BYREF
  _DWORD v672[4]; // [esp+62Ch] [ebp-84h] BYREF
  _DWORD v673[4]; // [esp+63Ch] [ebp-74h] BYREF
  _DWORD v674[4]; // [esp+64Ch] [ebp-64h] BYREF
  _DWORD v675[4]; // [esp+65Ch] [ebp-54h] BYREF
  _DWORD v676[4]; // [esp+66Ch] [ebp-44h] BYREF
  _DWORD v677[4]; // [esp+67Ch] [ebp-34h] BYREF
  _DWORD v678[4]; // [esp+68Ch] [ebp-24h] BYREF
  void *descriptor[5]; // [esp+69Ch] [ebp-14h] BYREF

  descriptor[2] = &_vbaExceptHandler;
  descriptor[1] = NtCurrentTeb()->NtTib.ExceptionList;
  v570 = v1;
  v569 = v3;
  v568 = v2;
  descriptor[3] = &v568;
  descriptor[4] = dword_4079D8;
  descriptor[0] = nullptr;
  v4 = *(_DWORD *)raw_slot_0;
  v678[0] = 0;
  v677[0] = 0;
  v676[0] = 0;
  v675[0] = 0;
  v674[0] = 0;
  v673[0] = 0;
  v672[0] = 0;
  v671[0] = 0;
  v670[0] = 0;
  v669[0] = 0;
  v668[0] = 0;
  v667[0] = 0;
  v665 = 0;
  v664[0] = 0;
  v663[0] = 0;
  v662[0] = 0;
  v661[0] = 0;
  v660[0] = 0;
  v659[0] = 0;
  v658[0] = 0;
  v657[0] = 0;
  v656[0] = 0;
  v655[0] = 0;
  v654[0] = 0;
  v653[0] = 0;
  v652[0] = 0;
  v651[0] = 0;
  v650[0] = 0;
  v649[0] = 0;
  v648[0] = 0;
  v646[0] = 0;
  v645[0] = 0;
  v644[0] = 0;
  v643[0] = 0;
  v642[0] = 0;
  v641[0] = 0;
  v640[0] = 0;
  v639[0] = 0;
  v638[0] = 0;
  v637[0] = 0;
  v636[0] = 0;
  v635[0] = 0;
  string = nullptr;
  second = nullptr;
  out = nullptr;
  object = nullptr;
  v630 = nullptr;
  v629 = nullptr;
  v627[0] = 0;
  left[0] = 0;
  v625[0] = 0;
  v624[0] = 0;
  raw_slot_1[0] = 0;
  value[0] = 0;
  v621[0] = 0;
  v620[0] = 0;
  v619[0] = 0;
  v618[0] = 0;
  source[0] = 0;
  right[0] = 0;
  v612[0] = 0;
  v610[0] = 0;
  v608[0] = 0;
  v606[0] = 0;
  v604[0] = 0;
  v597 = nullptr;
  v5 = (void *)(*(unsigned int (__stdcall **)(void *))(v4 + 820))((void *)raw_slot_0);
  v6 = __vbaObjSet(&out, v5);
  v7 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v6 + 64))(
         v6,
         4u,
         (unsigned int)&object);
  __asm { fnclex }
  if ( v7 < 0 )
    __vbaHresultCheckObj(v7, v6, dword_452168, 64);
  v8 = object;
  v9 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)object + 160))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v9 < 0 )
    __vbaHresultCheckObj(v9, v8, dword_4532DC, 160);
  v617 = __vbaR8Str(string);
  source[0] = 5;
  __vbaVarMove(&unk_11879BC, source);
  __vbaFreeStr(&string);
  __vbaFreeObjList(2, &out, &object);
  v10 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v11 = (int *)__vbaObjSet(&out, v10);
  v12 = *v11;
  v602 = v11;
  v13 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v12 + 64))(v11, 5u, (unsigned int)&object);
  __asm { fnclex }
  if ( v13 < 0 )
    __vbaHresultCheckObj(v13, v602, dword_452168, 64);
  v14 = *(_DWORD *)object;
  v601 = object;
  v15 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v14 + 160))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v15 < 0 )
    __vbaHresultCheckObj(v15, v601, dword_4532DC, 160);
  v617 = __vbaR8Str(string);
  source[0] = 5;
  __vbaVarMove(&unk_11879CC, source);
  __vbaFreeStr(&string);
  __vbaFreeObjList(2, &out, &object);
  v16 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v17 = (int *)__vbaObjSet(&out, v16);
  v18 = *v17;
  v602 = v17;
  v19 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v18 + 64))(v17, 6u, (unsigned int)&object);
  __asm { fnclex }
  if ( v19 < 0 )
    __vbaHresultCheckObj(v19, v602, dword_452168, 64);
  v20 = *(_DWORD *)object;
  v601 = object;
  v21 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v20 + 160))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v21 < 0 )
    __vbaHresultCheckObj(v21, v601, dword_4532DC, 160);
  v617 = __vbaR8Str(string);
  source[0] = 5;
  __vbaVarMove(&unk_11874F0, source);
  __vbaFreeStr(&string);
  __vbaFreeObjList(2, &out, &object);
  v22 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v23 = (int *)__vbaObjSet(&out, v22);
  v24 = *v23;
  v602 = v23;
  v25 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v24 + 64))(v23, 0xBu, (unsigned int)&object);
  __asm { fnclex }
  if ( v25 < 0 )
    __vbaHresultCheckObj(v25, v602, dword_452168, 64);
  v26 = *(_DWORD *)object;
  v601 = object;
  v27 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v26 + 160))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v27 < 0 )
    __vbaHresultCheckObj(v27, v601, dword_4532DC, 160);
  v617 = __vbaR8Str(string);
  source[0] = 5;
  __vbaVarMove(&unk_1187330, source);
  __vbaFreeStr(&string);
  __vbaFreeObjList(2, &out, &object);
  v28 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
  v29 = (int *)__vbaObjSet(&out, v28);
  v30 = *v29;
  v602 = v29;
  v31 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v30 + 64))(v29, 0, (unsigned int)&object);
  __asm { fnclex }
  if ( v31 < 0 )
    __vbaHresultCheckObj(v31, v602, dword_452168, 64);
  v628 = object;
  object = nullptr;
  v627[0] = 9;
  rtcLeftCharVar(left, v627, 3);
  LODWORD(v617) = 0;
  source[0] = 32770;
  v32 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v33 = (int *)__vbaObjSet(&v630, v32);
  v34 = *v33;
  v601 = v33;
  v35 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v34 + 64))(v33, 6u, (unsigned int)&v629);
  __asm { fnclex }
  if ( v35 < 0 )
    __vbaHresultCheckObj(v35, v601, dword_452168, 64);
  v36 = *v629;
  v600 = v629;
  v37 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v36 + 80))(v629, (unsigned int)&string);
  __asm { fnclex }
  if ( v37 < 0 )
    __vbaHresultCheckObj(v37, v600, dword_4507F0, 80);
  LOWORD(v615) = -(__vbaStrCmp(&off_45857C, string) == 0);
  right[0] = 11;
  v38 = __vbaVarCmpEq(v625, source, left);
  v39 = __vbaVarAnd(v624, right, v38);
  LOWORD(v599) = __vbaBoolVarNull(v39);
  __vbaFreeStr(&string);
  __vbaFreeObjList(3, &out, &v630, &v629);
  __vbaFreeVarList(3, v627, left, right);
  if ( (_WORD)v599 != 0 )
  {
    v40 = dword_11890B4;
    v665 = -1;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v40 = dword_11890B4;
    }
    v41 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v40 + 820))(v40);
    v42 = (int *)__vbaObjSet(&out, v41);
    v43 = *v42;
    v602 = v42;
    v44 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v43 + 64))(v42, 7u, (unsigned int)&object);
    __asm { fnclex }
    if ( v44 < 0 )
      __vbaHresultCheckObj(v44, v602, dword_452168, 64);
    v45 = *(_DWORD *)object;
    v601 = object;
    v46 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v45 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v46 < 0 )
      __vbaHresultCheckObj(v46, v601, dword_4532DC, 160);
    v617 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v669, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    v47 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v47 = dword_11890B4;
    }
    v48 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v47 + 820))(v47);
    v49 = (int *)__vbaObjSet(&out, v48);
    v50 = *v49;
    v602 = v49;
    v51 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v50 + 64))(
            v49,
            0xBu,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v51 < 0 )
      __vbaHresultCheckObj(v51, v602, dword_452168, 64);
    v52 = *(_DWORD *)object;
    v601 = object;
    v53 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v52 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v53 < 0 )
      __vbaHresultCheckObj(v53, v601, dword_4532DC, 160);
    v617 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v638, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    __vbaVarCopy(v658, &unk_11879CC);
    v617 = 99999.99000000001;
    source[0] = 5;
    __vbaVarMove(&unk_11879CC, source);
    v617 = ::base;
    source[0] = 5;
    v54 = __vbaVarMul;
    v55 = __vbaVarMul(v627, &unk_11879BC, source);
    v56 = __vbaR8Var(v55);
    right[0] = 5;
    v612[0] = 5;
    v613 = 0.2;
    v615 = sqrt(v56);
    v537 = __vbaVarMul(left, right, v669);
    v57 = __vbaVarMul(v625, &unk_1187024, v612);
    v58 = __vbaVarDiv(v624, v57, v537);
    __vbaVarMove(raw_slot_1, v58);
    sub_10B0C00((unsigned int)value, (unsigned int)raw_slot_1);
    v611 = ::base;
    v610[0] = 5;
    LODWORD(v609) = 180;
    v608[0] = 2;
    v59 = __vbaVarDiv(v621, v610, value);
    v60 = __vbaVarMul(v620, v608, v59);
    __vbaVarMove(v675, v60);
    __vbaFreeVarList(2, raw_slot_1, value);
    v615 = ::base;
    LODWORD(v617) = 180;
    source[0] = 2;
    right[0] = 5;
    v61 = __vbaVarDiv(v627, source, v675);
    v62 = __vbaVarMul(left, right, v61);
    v63 = __vbaR8Var(v62);
    if ( dword_1187000 != 0 )
      adj_fptan(v568, v569);
    else
      v63 = tan(v63);
    base = v63;
    v64 = __vbaPowerR8(v63, 2.0);
    v612[0] = 5;
    v613 = v64 * ::base;
    __vbaVarMove(v653, v612);
    v617 = ::base;
    source[0] = 5;
    v65 = __vbaVarMul(v627, &unk_11879BC, source);
    v66 = __vbaR8Var(v65);
    LODWORD(v615) = 180;
    right[0] = 2;
    base = sqrt(v66);
    v613 = ::base;
    v612[0] = 5;
    v67 = __vbaVarDiv(left, right, v638);
    v68 = __vbaVarMul(v625, v612, v67);
    v69 = __vbaR8Var(v68);
    if ( dword_1187000 != 0 )
      adj_fptan(v568, v569);
    else
      v69 = tan(v69);
    v610[0] = 5;
    v611 = (base + base) * v69;
    __vbaVarMove(v676, v610);
    v70 = __vbaVarSub(v627, &unk_11879CC, &unk_11879BC);
    __vbaVarMove(v664, v70);
    LODWORD(v617) = 2;
    source[0] = 2;
    LODWORD(v615) = 4;
    right[0] = 2;
    v538 = __vbaVarPow(left, source, v676);
    v71 = __vbaVarMul(v625, v653, right);
    v72 = __vbaVarMul(v624, v664, v71);
    v73 = __vbaVarSub(raw_slot_1, v72, v538);
    v74 = __vbaR8Var(v73);
    v612[0] = 5;
    LODWORD(v611) = 2;
    v610[0] = 2;
    v613 = sqrt(v74);
    v75 = __vbaVarNeg(v627, v676);
    v539 = __vbaVarAdd(value, v612, v75);
    v76 = __vbaVarMul(v621, v653, v610);
    v77 = __vbaVarDiv(v620, v76, v539);
    __vbaVarMove(&unk_11874F0, v77);
    __vbaFreeVar(value);
  }
  else
  {
    v54 = __vbaVarMul;
  }
  LODWORD(v617) = &dword_452244;
  source[0] = 32776;
  if ( __vbaVarTstEq(source, &unk_1187094) != 0 )
  {
    v78 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v79 = (int *)__vbaObjSet(&out, v78);
    v80 = *v79;
    v602 = v79;
    v81 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v80 + 64))(v79, 0, (unsigned int)&object);
    __asm { fnclex }
    if ( v81 < 0 )
      __vbaHresultCheckObj(v81, v602, dword_452168, 64);
    v628 = object;
    object = nullptr;
    v627[0] = 9;
    rtcLeftCharVar(left, v627, 3);
    v617 = __vbaR8ErrVar(left);
    source[0] = 5;
    __vbaVarMove(&unk_1187094, source);
    __vbaFreeObj(&out);
    __vbaFreeVarList(3, v627, left, left);
  }
  LODWORD(v617) = 0;
  source[0] = 32770;
  if ( __vbaVarTstEq(source, &unk_1187094) != 0 )
  {
    LODWORD(v617) = 4;
    source[0] = 2;
    __vbaVarMove(&unk_1187094, source);
  }
  __vbaVarCopy(v651, &unk_1187094);
  v82 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v83 = (int *)__vbaObjSet(&out, v82);
  v84 = *v83;
  v602 = v83;
  v85 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v84 + 64))(
          v83,
          0x12u,
          (unsigned int)&object);
  __asm { fnclex }
  if ( v85 < 0 )
    __vbaHresultCheckObj(v85, v602, dword_452168, 64);
  v86 = *(_DWORD *)object;
  v601 = object;
  v87 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v86 + 80))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v87 < 0 )
    __vbaHresultCheckObj(v87, v601, dword_4507F0, 80);
  v88 = -(__vbaStrCmp((void *)aEx, string) == 0);
  LOWORD(v88) = HIWORD(dword_11874A0) & v88;
  v600 = (void *)(unk_1188410 & v88);
  __vbaFreeStr(&string);
  __vbaFreeObjList(2, &out, &object);
  if ( (_WORD)v600 != 0 )
  {
    v89 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v90 = (int *)__vbaObjSet(&out, v89);
    v91 = *v90;
    v602 = v90;
    v92 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v91 + 64))(
            v90,
            0x10u,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v92 < 0 )
      __vbaHresultCheckObj(v92, v602, dword_452168, 64);
    v93 = *(_DWORD *)object;
    v601 = object;
    v94 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v93 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v94 < 0 )
      __vbaHresultCheckObj(v94, v601, dword_4532DC, 160);
    v617 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v649, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    v95 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v96 = (int *)__vbaObjSet(&out, v95);
    v97 = *v96;
    v602 = v96;
    v98 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v97 + 64))(
            v96,
            0x11u,
            (unsigned int)&object);
    __asm { fnclex }
    if ( v98 < 0 )
      __vbaHresultCheckObj(v98, v602, dword_452168, 64);
    v99 = *(_DWORD *)object;
    v601 = object;
    v100 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v99 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v100 < 0 )
      __vbaHresultCheckObj(v100, v601, dword_4532DC, 160);
    v617 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v644, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    v101 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v102 = (int *)__vbaObjSet(&out, v101);
    v103 = *v102;
    v602 = v102;
    v104 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v103 + 64))(
             v102,
             0x12u,
             (unsigned int)&object);
    __asm { fnclex }
    if ( v104 < 0 )
      __vbaHresultCheckObj(v104, v602, dword_452168, 64);
    v105 = *(_DWORD *)object;
    v601 = object;
    v106 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v105 + 160))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v106 < 0 )
      __vbaHresultCheckObj(v106, v601, dword_4532DC, 160);
    v617 = __vbaR8Str(string);
    source[0] = 5;
    __vbaVarMove(v670, source);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &out, &object);
    LODWORD(v617) = 1600;
    source[0] = 32770;
    if ( __vbaVarTstGt(source, v670) != 0 )
    {
      v107 = 2000;
    }
    else
    {
      v617 = 1.25;
      source[0] = 5;
      v108 = v54(v627, v670, source);
      v107 = __vbaI4Var(v108);
    }
    dword_11872D8 = v107;
    if ( v107 < 100 )
    {
      v107 = 100;
      dword_11872D8 = 100;
    }
    LODWORD(v617) = v107;
    source[0] = 3;
    v109 = __vbaVarDiv(v627, source, v670);
    __vbaVarMove(v646, v109);
    __vbaRedim(0x880u, 0x10u, &dword_1188368, 0xCu, 1u, dword_11872D8, 0);
    __vbaRedim(0x880u, 0x10u, &dword_118836C, 0xCu, 1u, dword_11872D8, 0);
    v110 = __vbaVarDiv(v627, v649, v644);
    v111 = __vbaR8Var(v110);
    source[0] = 5;
    v617 = __FYL2X__(sqrt(v111), 0.6931471805599453094);
    v112 = __vbaVarDiv(left, v670, source);
    __vbaVarMove(v668, v112);
    LODWORD(v617) = 2;
    source[0] = 2;
    v113 = __vbaVarDiv(v627, &unk_1187094, source);
    v114 = v54(left, v649, v113);
    v584 = 16 * *((_DWORD *)dword_1188368 + 5);
    __vbaVarMove((void *)(*((_DWORD *)dword_1188368 + 3) - v584), v114);
    v617 = ::base;
    source[0] = 5;
    v115 = __vbaVarDiv(v627, source, (void *)(*((_DWORD *)dword_1188368 + 3) - 16 * *((_DWORD *)dword_1188368 + 5)));
    v116 = __vbaR8Var(v115);
    right[0] = 5;
    v615 = sqrt(v116);
    __vbaVarMove(v636, right);
    __vbaVarCopy(v678, v636);
    LODWORD(v617) = 0;
    source[0] = 2;
    __vbaVarMove(v639, source);
    v666 = 1;
    v596 = dword_11872D8;
    while ( v666 <= v596 )
    {
      LODWORD(v617) = v666;
      source[0] = 3;
      v117 = v54(v627, v646, source);
      __vbaVarMove(v657, v117);
      v118 = v54(v627, v657, v668);
      v119 = __vbaR8Var(v118);
      source[0] = 5;
      v120 = v119 * 1.442695040888963407;
      v121 = rint(v120);
      v617 = __FSCALE__(__F2XM1__(v120 - v121) + 1.0, v121);
      v122 = v54(left, source, v636);
      __vbaVarMove(v673, v122);
      LODWORD(v617) = 2;
      source[0] = 2;
      LODWORD(v615) = 2;
      right[0] = 2;
      v540 = __vbaVarPow(v627, source, v646);
      v123 = __vbaVarSub(left, v678, v673);
      v124 = __vbaVarPow(v625, right, v123);
      v125 = __vbaVarAdd(v624, v124, v540);
      v126 = __vbaR8Var(v125);
      v612[0] = 5;
      v613 = sqrt(v126);
      v127 = __vbaVarAdd(raw_slot_1, v612, v639);
      v128 = __vbaVarSub(value, v646, v127);
      __vbaVarMove(v635, v128);
      __vbaFreeVarList(2, v624, raw_slot_1);
      v613 = ::base;
      v612[0] = 5;
      LODWORD(v617) = 2;
      source[0] = 2;
      LODWORD(v615) = 2;
      right[0] = 2;
      v525 = __vbaVarPow(v627, source, v673);
      v129 = __vbaVarPow(left, right, v635);
      v130 = __vbaVarAdd(v625, v129, v525);
      v131 = v54(v624, v130, v612);
      __vbaVarMove((void *)(*((_DWORD *)dword_1188368 + 3) + 16 * (v666 - *((_DWORD *)dword_1188368 + 5))), v131);
      __vbaFreeVar(v625);
      v132 = __vbaVarSub(v627, v639, v635);
      v133 = __vbaVarAdd(left, v132, v646);
      __vbaVarMove((void *)(*((_DWORD *)dword_118836C + 3) + 16 * (v666 - *((_DWORD *)dword_118836C + 5))), v133);
      __vbaFreeVar(left);
      __vbaVarCopy(v678, v673);
      __vbaVarCopy(v639, v635);
      ++v666;
    }
  }
  v134 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v135 = (int *)__vbaObjSet(&out, v134);
  v136 = *v135;
  v602 = v135;
  v137 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v136 + 64))(
           v135,
           6u,
           (unsigned int)&object);
  __asm { fnclex }
  if ( v137 < 0 )
    __vbaHresultCheckObj(v137, v602, dword_452168, 64);
  v138 = *(_DWORD *)object;
  v601 = object;
  v139 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v138 + 80))(object, (unsigned int)&string);
  __asm { fnclex }
  if ( v139 < 0 )
    __vbaHresultCheckObj(v139, v601, dword_4507F0, 80);
  v140 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
  v141 = (int *)__vbaObjSet(&v630, v140);
  v142 = *v141;
  v600 = v141;
  v143 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v142 + 64))(v141, 6u, (unsigned int)&v629);
  __asm { fnclex }
  if ( v143 < 0 )
    __vbaHresultCheckObj(v143, v600, dword_452168, 64);
  v144 = *v629;
  v599 = v629;
  v145 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v144 + 80))(v629, (unsigned int)&second);
  __asm { fnclex }
  if ( v145 < 0 )
    __vbaHresultCheckObj(v145, v599, dword_4507F0, 80);
  v583 = -(__vbaStrCmp(&off_4586F8, second) == 0);
  v146 = __vbaStrCmp((void *)aEx, string);
  v147 = v146;
  LOWORD(v146) = v583;
  v598 = ~dword_11874A0 & (v147 == 0 ? -1 : v146);
  __vbaFreeStrList(2, &string, &second);
  __vbaFreeObjList(4, &out, &object, &v630, &v629);
  if ( (_WORD)v598 == 0 )
  {
    v617 = 0.5;
    source[0] = 32773;
    if ( __vbaVarTstGt(source, &unk_1187750) != 0
      || ((LODWORD(v617) = 1600, source[0] = 32770, __vbaVarTstGt(source, &unk_11874F0) == 0)
        ? (v617 = 1.25, source[0] = 5, v149 = v54(v627, &unk_11874F0, source), v148 = __vbaI4Var(v149))
        : (v148 = 2000),
          dword_11872D0 = v148,
          v148 < 100) )
    {
      dword_11872D0 = 100;
    }
    v150 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
    v151 = (int *)__vbaObjSet(&out, v150);
    v152 = *v151;
    v602 = v151;
    v153 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v152 + 64))(
             v151,
             6u,
             (unsigned int)&object);
    __asm { fnclex }
    if ( v153 < 0 )
      __vbaHresultCheckObj(v153, v602, dword_452168, 64);
    v154 = *(_DWORD *)object;
    v601 = object;
    v155 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v154 + 80))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v155 < 0 )
      __vbaHresultCheckObj(v155, v601, dword_4507F0, 80);
    v156 = __vbaStrCmp(&off_45857C, string);
    v612[0] = 11;
    LOWORD(v613) = -(v156 == 0);
    v157 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
    v158 = (int *)__vbaObjSet(&v630, v157);
    v159 = *v158;
    v600 = v158;
    v160 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v159 + 64))(
             v158,
             7u,
             (unsigned int)&v629);
    __asm { fnclex }
    if ( v160 < 0 )
      __vbaHresultCheckObj(v160, v600, dword_452168, 64);
    v161 = *v629;
    v599 = v629;
    v162 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v161 + 160))(v629, (unsigned int)&second);
    __asm { fnclex }
    if ( v162 < 0 )
      __vbaHresultCheckObj(v162, v599, dword_4532DC, 160);
    v617 = __vbaR8Str(second);
    source[0] = 5;
    LODWORD(v615) = 4;
    right[0] = 32770;
    v163 = v54(v627, source, &unk_11874F0);
    v164 = __vbaVarDiv(left, &unk_1187024, v163);
    v165 = __vbaVarCmpGt(v625, right, v164);
    v166 = __vbaVarAnd(v624, v165, v612);
    LOWORD(v167) = __vbaBoolVarNull(v166);
    v598 = v167;
    __vbaFreeStrList(2, &string, &second);
    __vbaFreeObjList(4, &out, &object, &v630, &v629);
    __vbaFreeVar(v612);
    if ( (_WORD)v598 != 0 )
    {
      LODWORD(v617) = 2;
      source[0] = 2;
      LODWORD(v615) = 2000;
      right[0] = 32770;
      v168 = v54(v627, &unk_11874F0, source);
      if ( __vbaVarTstGt(right, v168) != 0 )
      {
        dword_11872D0 = 2000;
      }
      else
      {
        LODWORD(v617) = 2;
        source[0] = 2;
        v169 = v54(v627, &unk_11874F0, source);
        dword_11872D0 = __vbaI4Var(v169);
      }
    }
    LODWORD(v617) = dword_11872D0;
    source[0] = 3;
    v170 = __vbaVarDiv(v627, source, &unk_11874F0);
    __vbaVarMove(v646, v170);
    __vbaRedim(0x880u, 0x10u, &dword_1188358, 0xCu, 1u, dword_11872D0, 0);
    __vbaRedim(0x880u, 0x10u, &dword_1188360, 0xCu, 1u, dword_11872D0, 0);
    __vbaRedim(0x880u, 0x10u, &dword_118835C, 0xCu, 1u, dword_11872D0, 0);
    __vbaRedim(0x880u, 0x10u, &dword_1188364, 0xCu, 1u, dword_11872D0, 0);
    __vbaRedim(0x880u, 0x10u, descriptor, 0xCu, 1u, dword_11872D0, 0);
    v171 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
    v172 = (int *)__vbaObjSet(&out, v171);
    v173 = *v172;
    v602 = v172;
    v174 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v173 + 64))(
             v172,
             6u,
             (unsigned int)&object);
    __asm { fnclex }
    if ( v174 < 0 )
      __vbaHresultCheckObj(v174, v602, dword_452168, 64);
    v175 = *(_DWORD *)object;
    v601 = object;
    v176 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v175 + 80))(object, (unsigned int)&string);
    __asm { fnclex }
    if ( v176 < 0 )
      __vbaHresultCheckObj(v176, v601, dword_4507F0, 80);
    v177 = string;
    string = nullptr;
    __vbaStrMove(&v597, v177);
    __vbaFreeObjList(2, &out, &object);
    if ( __vbaStrCmp(&off_4586E0, v597) == 0 )
    {
      LODWORD(v617) = 99999;
      source[0] = 32771;
      if ( __vbaVarTstEq(source, &unk_1187330) != 0 )
      {
        v178 = __vbaVarDiv(v627, &unk_11879BC, &unk_11879CC);
        v179 = __vbaR8Var(v178);
        source[0] = 5;
        v617 = __FYL2X__(v179, 0.6931471805599453094);
        v180 = __vbaVarDiv(left, &unk_11874F0, source);
        __vbaVarMove(v668, v180);
        v617 = ::base;
        source[0] = 5;
        v181 = __vbaVarDiv(v627, source, &unk_11879BC);
        v182 = __vbaR8Var(v181);
        right[0] = 5;
        v615 = sqrt(v182);
        v582 = 16 * *((_DWORD *)descriptor[0] + 5);
        __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) - v582), right);
        v666 = 1;
        v595 = dword_11872D0;
        while ( v666 <= v595 )
        {
          LODWORD(v617) = v666;
          source[0] = 3;
          v183 = v54(v627, v646, source);
          __vbaVarMove(v657, v183);
          v184 = v54(v627, v657, v668);
          v185 = __vbaR8Var(v184);
          v615 = ::base;
          source[0] = 5;
          right[0] = 5;
          v186 = v185 * 1.442695040888963407;
          v187 = rint(v186);
          v617 = __FSCALE__(__F2XM1__(v186 - v187) + 1.0, v187);
          v188 = v54(left, source, &unk_11879BC);
          v189 = __vbaVarDiv(v625, right, v188);
          v190 = __vbaR8Var(v189);
          v612[0] = 5;
          v613 = sqrt(v190);
          __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v612);
          ++v666;
        }
      }
      else
      {
        LODWORD(v617) = 0;
        source[0] = 32770;
        if ( __vbaVarTstNe(source, &unk_1187330) != 0 )
        {
          LODWORD(v617) = 1;
          LODWORD(v615) = 1;
          source[0] = 2;
          right[0] = 2;
          v581 = (void *)(raw_slot_0 + 1728);
          v526 = __vbaVarDiv(v627, &unk_11879BC, &unk_11879CC);
          v191 = __vbaVarDiv(left, &unk_1187330, source);
          v192 = __vbaVarPow(v625, v191, v526);
          v193 = __vbaVarSub(v624, right, v192);
          v194 = __vbaVarDiv(raw_slot_1, v193, &unk_11874F0);
          __vbaVarMove(v581, v194);
          v617 = ::base;
          source[0] = 5;
          v195 = __vbaVarDiv(v627, source, &unk_11879BC);
          v196 = __vbaR8Var(v195);
          right[0] = 5;
          v615 = sqrt(v196);
          v580 = 16 * *((_DWORD *)descriptor[0] + 5);
          __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) - v580), right);
          v666 = 1;
          v594 = dword_11872D0;
          while ( v666 <= v594 )
          {
            LODWORD(v617) = v666;
            source[0] = 3;
            v197 = v54(v627, v646, source);
            __vbaVarMove(v657, v197);
            LODWORD(v617) = 1;
            source[0] = 2;
            LODWORD(v615) = 2;
            right[0] = 2;
            v541 = (void *)(*((_DWORD *)descriptor[0] + 3) - 16 * *((_DWORD *)descriptor[0] + 5));
            v198 = __vbaVarDiv(v627, v581, v657);
            v527 = __vbaVarAdd(left, source, v198);
            v199 = __vbaVarDiv(v625, right, &unk_1187330);
            v200 = __vbaVarPow(v624, v199, v527);
            v201 = v54(raw_slot_1, v200, v541);
            __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v201);
            __vbaFreeVar(left);
            ++v666;
          }
        }
      }
      goto LABEL_141;
    }
    if ( __vbaStrCmp((void *)aEx, v597) != 0 && __vbaStrCmp(&off_4586F8, v597) != 0 )
    {
      if ( __vbaStrCmp(&off_458704, v597) == 0 )
      {
        v202 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
        v203 = (int *)__vbaObjSet(&out, v202);
        v204 = *v203;
        v602 = v203;
        v205 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v204 + 64))(
                 v203,
                 3u,
                 (unsigned int)&object);
        __asm { fnclex }
        if ( v205 < 0 )
          __vbaHresultCheckObj(v205, v602, dword_452168, 64);
        v206 = *(_DWORD *)object;
        v601 = object;
        v207 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v206 + 160))(object, (unsigned int)&string);
        __asm { fnclex }
        if ( v207 < 0 )
          __vbaHresultCheckObj(v207, v601, dword_4532DC, 160);
        v600 = (void *)-(__vbaR8Str(string) > 90.0);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &out, &object);
        if ( (_WORD)v600 != 0 )
        {
          LODWORD(v617) = 16;
          source[0] = 2;
          __vbaVarMove(v676, source);
          LODWORD(v617) = 2;
          source[0] = 2;
          LODWORD(v615) = 4;
          right[0] = 2;
          v208 = __vbaVarPow(v627, source, v676);
          v209 = __vbaVarSub(left, right, v208);
          v210 = __vbaR8Var(v209);
          v612[0] = 5;
          LODWORD(v611) = 2;
          v610[0] = 2;
          v613 = sqrt(v210);
          v211 = __vbaVarAdd(v625, v612, v676);
          v212 = __vbaVarDiv(v624, v610, v211);
          v213 = __vbaR8Var(v212);
          v608[0] = 5;
          v609 = __FYL2X__(v213, 0.6931471805599453094);
          __vbaVarMove(v677, v608);
          __vbaFreeVar(v625);
          v214 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
          v215 = (int *)__vbaObjSet(&out, v214);
          v216 = *v215;
          v602 = v215;
          v217 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v216 + 64))(
                   v215,
                   3u,
                   (unsigned int)&object);
          __asm { fnclex }
          if ( v217 < 0 )
            __vbaHresultCheckObj(v217, v602, dword_452168, 64);
          v218 = *(_DWORD *)object;
          v601 = object;
          v219 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v218 + 160))(object, (unsigned int)&string);
          __asm { fnclex }
          if ( v219 < 0 )
            __vbaHresultCheckObj(v219, v601, dword_4532DC, 160);
          v220 = __vbaR8Str(string) - 90.0;
          source[0] = 5;
          if ( dword_1187000 != 0 )
            v221 = adj_fdiv_m64(v220, 90.0);
          else
            v221 = v220 / 90.0;
          v617 = 1.0 - v221;
          __vbaVarMove(v637, source);
          __vbaFreeStr(&string);
          __vbaFreeObjList(2, &out, &object);
          v617 = 1.833;
          source[0] = 5;
          __vbaVarMove(v650, source);
          v542 = __vbaVarNeg(v625, v677);
          v222 = __vbaVarPow(v624, v650, v637);
          v223 = v54(raw_slot_1, v222, v542);
          v224 = __vbaR8Var(v223) * 1.442695040888963407;
          v225 = rint(v224);
          base = __FSCALE__(__F2XM1__(v224 - v225) + 1.0, v225);
          v226 = __vbaVarPow(v627, v650, v637);
          v227 = v54(left, v226, v677);
          v228 = __vbaR8Var(v227) * 1.442695040888963407;
          v229 = rint(v228);
          source[0] = 5;
          v617 = __FSCALE__(__F2XM1__(v228 - v229) + 1.0, v229) + base;
          v230 = __vbaVarDiv(value, v676, source);
        }
        else
        {
          LODWORD(v617) = 1;
          source[0] = 2;
          v230 = source;
        }
        __vbaVarMove(v642, v230);
        v231 = v54(v627, v642, &unk_1187094);
        __vbaVarMove(v651, v231);
        v615 = ::base;
        right[0] = 5;
        LODWORD(v617) = 2;
        source[0] = 2;
        v232 = __vbaVarPow(v627, source, &unk_118867C);
        v233 = v54(left, v232, right);
        __vbaVarMove(&unk_11879CC, v233);
        v592 = dword_11872D0;
        v666 = 0;
        *(_DWORD *)(raw_slot_0 + 1064) = 1;
        while ( v666 <= v592 )
        {
          LODWORD(v617) = v666;
          source[0] = 3;
          v234 = v54(v627, v646, source);
          __vbaVarMove(v637, v234);
          LODWORD(v617) = 1;
          source[0] = 2;
          v235 = __vbaVarSub(v627, source, &unk_118868C);
          v591 = __vbaI4Var(v235);
          for ( i = *(_DWORD *)(raw_slot_0 + 1064); i <= v591; ++i )
          {
            if ( __vbaVarTstGe(
                   v637,
                   (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (i - *((_DWORD *)dword_1188644 + 5) + 1))) != 0 )
            {
              v579 = i - *((_DWORD *)dword_1188648 + 5);
              v578 = *((_DWORD *)dword_1188648 + 3);
              v577 = i - *((_DWORD *)dword_1188644 + 5);
              v576 = *((_DWORD *)dword_1188644 + 3);
              v543 = (void *)(*((_DWORD *)dword_1188648 + 3) + 16 * (i - *((_DWORD *)dword_1188648 + 5)));
              v528 = __vbaVarSub(
                       v627,
                       (void *)(*((_DWORD *)dword_1188644 + 3) + 16 * (i - *((_DWORD *)dword_1188644 + 5))),
                       v637);
              v236 = __vbaVarSub(left, (void *)(v578 + 16 * v579), (void *)(v578 + 16 * (v579 + 1)));
              v529 = v54(v625, v236, v528);
              v237 = __vbaVarSub(v624, (void *)(v576 + 16 * v577), (void *)(v576 + 16 * (v577 + 1)));
              v238 = __vbaVarDiv(raw_slot_1, v237, v529);
              v239 = __vbaVarAdd(value, v238, v543);
              __vbaVarMove(
                (void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))),
                v239);
              __vbaFreeVar(value);
              *(_DWORD *)(raw_slot_0 + 1064) = i;
              break;
            }
          }
          ++v666;
        }
        v617 = ::base;
        source[0] = 5;
        v240 = __vbaVarDiv(v627, source, &unk_11879CC);
        v241 = __vbaR8Var(v240);
        right[0] = 5;
        v615 = sqrt(v241);
        __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5) - 1)), right);
        goto LABEL_141;
      }
      if ( __vbaStrCmp(&off_45857C, v597) == 0 )
      {
        v617 = ::base;
        source[0] = 5;
        v243 = __vbaVarDiv(v627, source, &unk_11879BC);
        v244 = __vbaR8Var(v243);
        right[0] = 5;
        v615 = sqrt(v244);
        __vbaVarMove(v678, right);
        v617 = ::base;
        source[0] = 5;
        v245 = __vbaVarDiv(v627, source, &unk_11879CC);
        v246 = __vbaR8Var(v245);
        right[0] = 5;
        v615 = sqrt(v246);
        __vbaVarMove(v673, right);
        v247 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
        v248 = (int *)__vbaObjSet(&out, v247);
        v249 = *v248;
        v602 = v248;
        v250 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v249 + 64))(
                 v248,
                 0xBu,
                 (unsigned int)&object);
        __asm { fnclex }
        if ( v250 < 0 )
          __vbaHresultCheckObj(v250, v602, dword_452168, 64);
        v251 = *(_DWORD *)object;
        v601 = object;
        v252 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v251 + 160))(object, (unsigned int)&string);
        __asm { fnclex }
        if ( v252 < 0 )
          __vbaHresultCheckObj(v252, v601, dword_4532DC, 160);
        v253 = __vbaR8Str(string);
        if ( dword_1187000 != 0 )
          v254 = adj_fdiv_m64(v253, 180.0);
        else
          v254 = v253 / 180.0;
        source[0] = 5;
        v617 = v254 * ::base;
        __vbaVarMove(v638, source);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &out, &object);
        v617 = ::base;
        source[0] = 5;
        v255 = v54(left, &unk_11879BC, source);
        v256 = sqrt(__vbaR8Var(v255));
        right[0] = 5;
        v615 = v256 + v256;
        v257 = __vbaR8Var(v638);
        if ( dword_1187000 != 0 )
          adj_fptan(v568, v569);
        else
          v257 = tan(v257);
        v609 = ::base;
        v612[0] = 5;
        v608[0] = 5;
        LODWORD(v611) = 2;
        v610[0] = 2;
        v613 = v257;
        v544 = __vbaVarSub(v627, &unk_11879BC, &unk_11879CC);
        v258 = v54(v625, &unk_11874F0, right);
        v259 = v54(v624, v612, v258);
        v545 = __vbaVarSub(raw_slot_1, v259, v544);
        v260 = __vbaVarPow(value, v610, &unk_11874F0);
        v261 = v54(v621, v260, v608);
        v262 = __vbaVarDiv(v620, v261, v545);
        v263 = sqrt(__vbaR8Var(v262));
        v606[0] = 5;
        if ( dword_1187000 != 0 )
          v264 = adj_fpatan(v263, 1.0);
        else
          v264 = atan2(v263, 1.0);
        v607 = v264;
        __vbaVarMove(v675, v606);
        v265 = __vbaR8Var(v638);
        if ( dword_1187000 != 0 )
          adj_fptan(v568, v569);
        else
          v265 = tan(v265);
        v530 = 2.0;
        source[0] = 5;
        v617 = v265;
        v266 = __vbaR8Var(v675);
        if ( dword_1187000 != 0 )
          adj_fptan(0, 0x40000000);
        else
          v266 = tan(v266);
        v615 = __vbaPowerR8(v266, v530);
        right[0] = 5;
        v546 = v54(v627, source, v678);
        v267 = v54(left, right, &unk_11874F0);
        v268 = __vbaVarAdd(v625, v267, v546);
        v269 = __vbaVarDiv(v624, v673, v268);
        v270 = __vbaR8Var(v269);
        if ( dword_1187000 != 0 )
          v271 = adj_fpatan(v270, 1.0);
        else
          v271 = atan2(v270, 1.0);
        v612[0] = 5;
        v613 = v271;
        __vbaVarMove(v672, v612);
        __vbaFreeVar(v625);
        LODWORD(v617) = 0;
        source[0] = 32770;
        if ( __vbaVarTstNe(source, v672) != 0 )
        {
          v272 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
          v273 = (int *)__vbaObjSet(&out, v272);
          v274 = *v273;
          v602 = v273;
          v275 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v274 + 64))(
                   v273,
                   0,
                   (unsigned int)&object);
          __asm { fnclex }
          if ( v275 < 0 )
            __vbaHresultCheckObj(v275, v602, dword_452168, 64);
          v628 = object;
          object = nullptr;
          v627[0] = 9;
          rtcLeftCharVar(left, v627, 3);
          LODWORD(v617) = 0;
          source[0] = 32770;
          v615 = 0.99;
          right[0] = 32773;
          v547 = __vbaVarCmpEq(v625, source, left);
          v276 = __vbaVarDiv(v624, v675, v672);
          v277 = __vbaVarCmpLt(raw_slot_1, right, v276);
          v278 = __vbaVarAnd(value, v277, v547);
          LOWORD(v601) = __vbaBoolVarNull(v278);
          __vbaFreeObj(&out);
          __vbaFreeVarList(2, v627, left);
          if ( (_WORD)v601 != 0 )
          {
            __vbaVarCopy(v671, &unk_11874F0);
            v617 = 99999.99000000001;
            source[0] = 5;
            __vbaVarMove(v670, source);
            v617 = 0.99;
            source[0] = 5;
            v279 = v54(v627, v675, source);
            __vbaVarMove((void *)(raw_slot_0 + 1744), v279);
            do
            {
              LODWORD(v617) = 2;
              source[0] = 2;
              v280 = __vbaVarAdd(v627, v670, v671);
              v281 = __vbaVarDiv(left, source, v280);
              __vbaVarMove(&unk_11874F0, v281);
              __vbaFreeVar(v627);
              v531 = 2.0;
              LODWORD(v617) = 2;
              source[0] = 2;
              v282 = __vbaR8Var(v675);
              if ( dword_1187000 != 0 )
                adj_fptan(0, 0x40000000);
              else
                v282 = tan(v282);
              v615 = __vbaPowerR8(v282, v531);
              right[0] = 5;
              LODWORD(v613) = 2;
              v612[0] = 2;
              v283 = __vbaR8Var(v638);
              if ( dword_1187000 != 0 )
                adj_fptan(v568, v569);
              else
                v283 = tan(v283);
              v610[0] = 5;
              v611 = v283;
              v284 = __vbaVarPow(v627, source, &unk_11874F0);
              v548 = v54(left, right, v284);
              v285 = v54(v625, &unk_11874F0, v612);
              v286 = v54(v624, v610, v285);
              v287 = __vbaVarAdd(raw_slot_1, v286, v678);
              v288 = v54(value, v287, v678);
              v289 = __vbaVarAdd(v621, v288, v548);
              v290 = __vbaR8Var(v289);
              v608[0] = 5;
              v609 = sqrt(v290);
              __vbaVarMove(v673, v608);
              __vbaFreeVarList(2, raw_slot_1, v621);
              v291 = __vbaR8Var(v638);
              if ( dword_1187000 != 0 )
                adj_fptan(v568, v569);
              else
                v291 = tan(v291);
              v532 = 2.0;
              source[0] = 5;
              v617 = v291;
              v292 = __vbaR8Var(v675);
              if ( dword_1187000 != 0 )
                adj_fptan(0, 0x40000000);
              else
                v292 = tan(v292);
              v615 = __vbaPowerR8(v292, v532);
              right[0] = 5;
              v549 = v54(v627, source, v678);
              v293 = v54(left, right, &unk_11874F0);
              v294 = __vbaVarAdd(v625, v293, v549);
              v295 = __vbaVarDiv(v624, v673, v294);
              v296 = __vbaR8Var(v295);
              if ( dword_1187000 != 0 )
                v297 = adj_fpatan(v296, 1.0);
              else
                v297 = atan2(v296, 1.0);
              v612[0] = 5;
              v613 = v297;
              __vbaVarMove((void *)(raw_slot_0 + 1728), v612);
              __vbaFreeVar(v625);
              v298 = __vbaVarTstLt((void *)(raw_slot_0 + 1744), (void *)(raw_slot_0 + 1728));
              v299 = v671;
              if ( v298 == 0 )
                v299 = v670;
              __vbaVarCopy(v299, &unk_11874F0);
              v617 = __vbaPowerR8(10.0, -5.0);
              source[0] = 32773;
              v300 = __vbaVarSub(v627, v670, v671);
              v301 = __vbaVarAbs(left, v300);
            }
            while ( __vbaVarTstLt(source, v301) == 0 );
          }
        }
        v617 = ::base;
        source[0] = 5;
        v302 = __vbaVarDiv(v627, source, &unk_11879BC);
        v303 = __vbaR8Var(v302);
        right[0] = 5;
        v615 = sqrt(v303);
        v575 = 16 * *((_DWORD *)descriptor[0] + 5);
        __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) - v575), right);
        v666 = 1;
        v590 = dword_11872D0;
        while ( v666 <= v590 )
        {
          LODWORD(v617) = v666;
          source[0] = 3;
          v304 = v54(v627, v646, source);
          __vbaVarMove(v657, v304);
          v533 = 2.0;
          LODWORD(v617) = 2;
          source[0] = 2;
          v305 = __vbaR8Var(v675);
          if ( dword_1187000 != 0 )
            adj_fptan(0, 0x40000000);
          else
            v305 = tan(v305);
          v615 = __vbaPowerR8(v305, v533);
          right[0] = 5;
          LODWORD(v613) = 2;
          v612[0] = 2;
          v306 = __vbaR8Var(v638);
          if ( dword_1187000 != 0 )
            adj_fptan(v568, v569);
          else
            v306 = tan(v306);
          v610[0] = 5;
          v611 = v306;
          v307 = __vbaVarPow(v627, source, v657);
          v550 = v54(left, right, v307);
          v308 = v54(v625, v657, v612);
          v309 = v54(v624, v610, v308);
          v310 = __vbaVarAdd(raw_slot_1, v309, v678);
          v311 = v54(value, v310, v678);
          v312 = __vbaVarAdd(v621, v311, v550);
          v609 = sqrt(__vbaR8Var(v312));
          v608[0] = 5;
          __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v608);
          __vbaFreeVarList(2, raw_slot_1, v621);
          ++v666;
        }
        LODWORD(v617) = 0;
        source[0] = 2;
        __vbaVarMove(v642, source);
        if ( (_WORD)v665 != 0 )
          __vbaVarCopy(&unk_11879CC, v658);
        goto LABEL_269;
      }
      if ( __vbaStrCmp(&off_458394, v597) != 0 )
      {
        if ( __vbaStrCmp(&off_4583A0, v597) != 0 )
        {
          if ( __vbaStrCmp(&off_4583AC, v597) != 0 )
            goto LABEL_269;
          v412 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
          v413 = (int *)__vbaObjSet(&out, v412);
          v414 = *v413;
          v602 = v413;
          v415 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v414 + 64))(
                   v413,
                   7u,
                   (unsigned int)&object);
          __asm { fnclex }
          if ( v415 < 0 )
            __vbaHresultCheckObj(v415, v602, dword_452168, 64);
          v416 = *(_DWORD *)object;
          v601 = object;
          v417 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v416 + 160))(object, (unsigned int)&string);
          __asm { fnclex }
          if ( v417 < 0 )
            __vbaHresultCheckObj(v417, v601, dword_4532DC, 160);
          v617 = __vbaR8Str(string);
          source[0] = 5;
          __vbaVarMove(&unk_1187320, source);
          __vbaFreeStr(&string);
          __vbaFreeObjList(2, &out, &object);
          v617 = ::base;
          source[0] = 5;
          v418 = __vbaVarDiv(v627, source, &unk_11879BC);
          v419 = __vbaR8Var(v418);
          right[0] = 5;
          v615 = sqrt(v419);
          __vbaVarMove(v678, right);
          v617 = ::base + ::base;
          source[0] = 5;
          v420 = v54(v627, &unk_1187320, source);
          v421 = __vbaVarDiv(left, v420, &unk_1187024);
          __vbaVarMove(v648, v421);
          v615 = ::base;
          right[0] = 5;
          LODWORD(v617) = 2;
          source[0] = 2;
          v422 = __vbaVarPow(v627, source, v648);
          v423 = v54(left, v422, right);
          __vbaVarMove(v674, v423);
          LODWORD(v617) = 2;
          source[0] = 2;
          LODWORD(v615) = 2;
          right[0] = 2;
          v560 = __vbaVarPow(v627, source, v648);
          v424 = __vbaVarPow(left, right, v678);
          v425 = __vbaVarSub(v625, v424, v560);
          v426 = __vbaR8Var(v425);
          v612[0] = 5;
          v613 = sqrt(v426);
          v427 = __vbaVarAdd(v624, v612, v648);
          v428 = __vbaVarDiv(raw_slot_1, v678, v427);
          v429 = __vbaR8Var(v428);
          v610[0] = 5;
          LODWORD(v609) = 2;
          v608[0] = 2;
          LODWORD(v607) = 2;
          v606[0] = 2;
          v611 = __FYL2X__(v429, 0.6931471805599453094);
          v561 = __vbaVarPow(v621, v608, v648);
          v430 = __vbaVarPow(v620, v606, v678);
          v431 = __vbaVarSub(v619, v430, v561);
          v432 = __vbaR8Var(v431);
          v604[0] = 5;
          v605 = sqrt(v432);
          v433 = v54(value, v610, v648);
          v434 = __vbaVarSub(v618, v604, v433);
          __vbaVarMove((void *)(raw_slot_0 + 1728), v434);
          __vbaFreeVar(v624);
          v666 = 1;
          v587 = dword_11872D0;
          while ( v666 <= v587 )
          {
            LODWORD(v617) = v666;
            source[0] = 3;
            v435 = v54(v627, v646, source);
            __vbaVarMove(v657, v435);
            __vbaVarCopy(v649, &unk_11879BC);
            __vbaVarCopy(v644, v674);
            do
            {
              LODWORD(v617) = 2;
              source[0] = 2;
              v436 = __vbaVarAdd(v627, v644, v649);
              v437 = __vbaVarDiv(left, source, v436);
              __vbaVarMove(v652, v437);
              __vbaFreeVar(v627);
              v617 = ::base;
              source[0] = 5;
              v438 = __vbaVarDiv(v627, source, v652);
              v439 = __vbaR8Var(v438);
              right[0] = 5;
              v615 = sqrt(v439);
              __vbaVarMove(v673, right);
              LODWORD(v617) = 2;
              source[0] = 2;
              LODWORD(v615) = 2;
              right[0] = 2;
              v562 = __vbaVarPow(v627, source, v648);
              v440 = __vbaVarPow(left, right, v673);
              v441 = __vbaVarSub(v625, v440, v562);
              v442 = __vbaR8Var(v441);
              v612[0] = 5;
              v613 = sqrt(v442);
              v443 = __vbaVarAdd(v624, v612, v648);
              v444 = __vbaVarDiv(raw_slot_1, v673, v443);
              v445 = __vbaR8Var(v444);
              v610[0] = 5;
              LODWORD(v609) = 2;
              v608[0] = 2;
              LODWORD(v607) = 2;
              v606[0] = 2;
              v611 = __FYL2X__(v445, 0.6931471805599453094);
              v563 = __vbaVarPow(v621, v608, v648);
              v446 = __vbaVarPow(v620, v606, v673);
              v447 = __vbaVarSub(v619, v446, v563);
              v448 = __vbaR8Var(v447);
              v604[0] = 5;
              v605 = sqrt(v448);
              v449 = v54(value, v610, v648);
              v450 = __vbaVarSub(v618, v604, v449);
              __vbaVarMove((void *)(raw_slot_0 + 1744), v450);
              __vbaFreeVar(v624);
              v451 = __vbaVarSub(v627, (void *)(raw_slot_0 + 1744), (void *)(raw_slot_0 + 1728));
              v617 = __vbaR8ErrVar(v451);
              source[0] = 32773;
              v452 = __vbaVarTstLt(v657, source);
              v453 = v649;
              if ( v452 == 0 )
                v453 = v644;
              __vbaVarCopy(v453, v652);
              v617 = __vbaPowerR8(10.0, -5.0);
              source[0] = 32773;
              v454 = __vbaVarSub(v627, v644, v649);
              v455 = __vbaVarAbs(left, v454);
            }
            while ( __vbaVarTstLt(source, v455) == 0 );
            v617 = ::base;
            source[0] = 5;
            v456 = __vbaVarDiv(v627, source, v652);
            v457 = __vbaR8Var(v456);
            right[0] = 5;
            v615 = sqrt(v457);
            __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), right);
            ++v666;
          }
        }
        else
        {
          v358 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
          v359 = (int *)__vbaObjSet(&out, v358);
          v360 = *v359;
          v602 = v359;
          v361 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v360 + 64))(
                   v359,
                   7u,
                   (unsigned int)&object);
          __asm { fnclex }
          if ( v361 < 0 )
            __vbaHresultCheckObj(v361, v602, dword_452168, 64);
          v362 = *(_DWORD *)object;
          v601 = object;
          v363 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v362 + 160))(object, (unsigned int)&string);
          __asm { fnclex }
          if ( v363 < 0 )
            __vbaHresultCheckObj(v363, v601, dword_4532DC, 160);
          v617 = __vbaR8Str(string);
          source[0] = 5;
          __vbaVarMove(v662, source);
          __vbaFreeStr(&string);
          __vbaFreeObjList(2, &out, &object);
          v364 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
          v365 = (int *)__vbaObjSet(&out, v364);
          v366 = *v365;
          v602 = v365;
          v367 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v366 + 64))(
                   v365,
                   0xBu,
                   (unsigned int)&object);
          __asm { fnclex }
          if ( v367 < 0 )
            __vbaHresultCheckObj(v367, v602, dword_452168, 64);
          v368 = *(_DWORD *)object;
          v601 = object;
          v369 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v368 + 160))(object, (unsigned int)&string);
          __asm { fnclex }
          if ( v369 < 0 )
            __vbaHresultCheckObj(v369, v601, dword_4532DC, 160);
          v617 = __vbaR8Str(string);
          source[0] = 5;
          __vbaVarMove(v655, source);
          __vbaFreeStr(&string);
          __vbaFreeObjList(2, &out, &object);
          v617 = ::base * 4.0;
          source[0] = 5;
          v370 = v54(v627, v662, source);
          v371 = __vbaVarDiv(left, &unk_1187024, v370);
          __vbaVarMove(&unk_11874A8, v371);
          LODWORD(v617) = 4;
          source[0] = 2;
          v372 = __vbaVarDiv(v627, &unk_11874A8, source);
          v373 = v54(left, v655, v372);
          __vbaVarMove(v636, v373);
          v617 = ::base;
          source[0] = 5;
          v374 = __vbaVarDiv(v627, source, &unk_11879BC);
          v375 = __vbaR8Var(v374);
          right[0] = 5;
          v615 = sqrt(v375);
          __vbaVarMove(v678, right);
          LODWORD(v617) = 2;
          source[0] = 2;
          LODWORD(v615) = 2;
          right[0] = 2;
          v557 = __vbaVarPow(v627, source, v636);
          v376 = __vbaVarPow(left, right, v678);
          v377 = __vbaVarSub(v625, v376, v557);
          v378 = __vbaR8Var(v377);
          v612[0] = 5;
          v613 = sqrt(v378);
          v379 = __vbaVarSub(v624, v612, v636);
          __vbaVarMove(v643, v379);
          LODWORD(v617) = 1;
          source[0] = 2;
          v380 = v54(v627, &unk_11874A8, v643);
          v381 = __vbaVarDiv(left, v380, source);
          v382 = __vbaR8Var(v381);
          right[0] = 5;
          v615 = __FYL2X__(v382, 0.6931471805599453094);
          v383 = __vbaVarDiv(v625, &unk_11874A8, right);
          __vbaVarMove(v661, v383);
          v666 = 1;
          v588 = dword_11872D0;
          while ( v666 <= v588 )
          {
            LODWORD(v617) = v666;
            source[0] = 3;
            v384 = v54(v627, v646, source);
            __vbaVarMove(v657, v384);
            __vbaVarCopy(v667, v657);
            __vbaVarCopy(v663, v661);
            do
            {
              LODWORD(v617) = 2;
              source[0] = 2;
              v385 = __vbaVarAdd(v627, v663, v667);
              v386 = __vbaVarDiv(left, source, v385);
              __vbaVarMove(v656, v386);
              __vbaFreeVar(v627);
              v387 = v54(left, v656, &unk_11874A8);
              v388 = __vbaR8Var(v387);
              source[0] = 5;
              v389 = v388 * 1.442695040888963407;
              v390 = rint(v389);
              v617 = __FSCALE__(__F2XM1__(v389 - v390) + 1.0, v390);
              v558 = __vbaVarAdd(v627, v656, v643);
              v391 = v54(v625, source, v643);
              v392 = __vbaVarSub(v624, v391, v558);
              v393 = __vbaVarSub(raw_slot_1, v657, v392);
              __vbaVarMove(v640, v393);
              __vbaFreeVar(v627);
              LODWORD(v617) = 0;
              source[0] = 32770;
              v394 = __vbaVarTstLt(source, v640);
              v395 = v667;
              if ( v394 == 0 )
                v395 = v663;
              __vbaVarCopy(v395, v656);
              v617 = __vbaPowerR8(10.0, -6.0);
              source[0] = 32773;
              v396 = __vbaVarAbs(v627, v640);
            }
            while ( __vbaVarTstLt(source, v396) == 0 );
            LODWORD(v617) = 2;
            source[0] = 2;
            v397 = v54(v625, v656, &unk_11874A8);
            v398 = __vbaR8Var(v397);
            right[0] = 5;
            LODWORD(v613) = 2;
            v612[0] = 2;
            v399 = v398 * 1.442695040888963407;
            LODWORD(v611) = 2;
            v610[0] = 2;
            v400 = rint(v399);
            v615 = __FSCALE__(__F2XM1__(v399 - v400) + 1.0, v400);
            v401 = v54(value, &unk_11874A8, v610);
            v402 = v54(v621, v656, v401);
            v403 = __vbaR8Var(v402);
            v608[0] = 5;
            v404 = v403 * 1.442695040888963407;
            v405 = rint(v404);
            v609 = __FSCALE__(__F2XM1__(v404 - v405) + 1.0, v405);
            v406 = v54(v627, v636, source);
            v407 = v54(left, v643, v406);
            v559 = v54(v624, right, v407);
            v408 = __vbaVarPow(raw_slot_1, v612, v643);
            v409 = v54(v620, v608, v408);
            v410 = __vbaVarSub(v619, v409, v559);
            v411 = __vbaR8Var(v410);
            v606[0] = 5;
            v607 = sqrt(v411);
            __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v606);
            ++v666;
          }
        }
LABEL_141:
        if ( (_WORD)dword_11874A0 != 0 )
        {
          LODWORD(v617) = 1;
          source[0] = 2;
          v242 = source;
LABEL_268:
          __vbaVarMove(v642, v242);
LABEL_269:
          v572 = 16 * *((_DWORD *)dword_1188358 + 5);
          __vbaVarCopy((void *)(*((_DWORD *)dword_1188358 + 3) - v572), &unk_11879BC);
          v666 = 1;
          v586 = dword_11872D0;
          while ( v666 <= v586 )
          {
            v615 = ::base;
            right[0] = 5;
            LODWORD(v617) = 2;
            source[0] = 2;
            v502 = __vbaVarPow(
                     v627,
                     source,
                     (void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))));
            v503 = v54(left, v502, right);
            __vbaVarMove((void *)(*((_DWORD *)dword_1188358 + 3) + 16 * (v666 - *((_DWORD *)dword_1188358 + 5))), v503);
            __vbaVarCopy((void *)(*((_DWORD *)dword_118835C + 3) + 16 * (v666 - *((_DWORD *)dword_118835C + 5))), v646);
            ++v666;
          }
          LODWORD(v617) = 2;
          source[0] = 2;
          v504 = __vbaVarDiv(v627, v651, source);
          v505 = v54(left, &unk_11879BC, v504);
          v571 = 16 * *((_DWORD *)dword_1188360 + 5);
          __vbaVarMove((void *)(*((_DWORD *)dword_1188360 + 3) - v571), v505);
          v617 = ::base;
          source[0] = 5;
          v506 = __vbaVarDiv(
                   v627,
                   source,
                   (void *)(*((_DWORD *)dword_1188360 + 3) - 16 * *((_DWORD *)dword_1188360 + 5)));
          v507 = __vbaR8Var(v506);
          right[0] = 5;
          v615 = sqrt(v507);
          __vbaVarMove(v678, right);
          LODWORD(v617) = 0;
          source[0] = 2;
          __vbaVarMove(v639, source);
          v666 = 1;
          v585 = dword_11872D0;
          while ( v666 <= v585 )
          {
            LODWORD(v617) = 2;
            source[0] = 2;
            v508 = __vbaVarDiv(v627, v651, source);
            v509 = __vbaR8Var(v508);
            right[0] = 5;
            v615 = sqrt(v509);
            v510 = v54(
                     left,
                     (void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))),
                     right);
            __vbaVarMove(v673, v510);
            LODWORD(v617) = 2;
            source[0] = 2;
            LODWORD(v615) = 2;
            right[0] = 2;
            v567 = __vbaVarPow(v627, source, v646);
            v511 = __vbaVarSub(left, v678, v673);
            v512 = __vbaVarPow(v625, right, v511);
            v513 = __vbaVarAdd(v624, v512, v567);
            v514 = __vbaR8Var(v513);
            v612[0] = 5;
            v613 = sqrt(v514);
            v515 = __vbaVarAdd(raw_slot_1, v612, v639);
            v516 = __vbaVarSub(value, v646, v515);
            __vbaVarMove(v635, v516);
            __vbaFreeVarList(2, v624, raw_slot_1);
            v613 = ::base;
            v612[0] = 5;
            LODWORD(v617) = 2;
            source[0] = 2;
            LODWORD(v615) = 2;
            right[0] = 2;
            v536 = __vbaVarPow(v627, source, v673);
            v517 = v54(left, v635, v642);
            v518 = __vbaVarPow(v625, right, v517);
            v519 = __vbaVarAdd(v624, v518, v536);
            v520 = v54(raw_slot_1, v519, v612);
            __vbaVarMove((void *)(*((_DWORD *)dword_1188360 + 3) + 16 * (v666 - *((_DWORD *)dword_1188360 + 5))), v520);
            __vbaFreeVar(v624);
            v521 = __vbaVarSub(v627, v639, v635);
            v522 = v54(left, v521, v642);
            v523 = __vbaVarAdd(v625, v522, v646);
            __vbaVarMove((void *)(*((_DWORD *)dword_1188364 + 3) + 16 * (v666 - *((_DWORD *)dword_1188364 + 5))), v523);
            __vbaFreeVar(v625);
            __vbaVarCopy(v678, v673);
            __vbaVarCopy(v639, v635);
            ++v666;
          }
          goto LABEL_275;
        }
LABEL_218:
        LODWORD(v617) = 0;
        source[0] = 2;
        v242 = source;
        goto LABEL_268;
      }
      v313 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
      v314 = (int *)__vbaObjSet(&out, v313);
      v315 = *v314;
      v602 = v314;
      v316 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v315 + 64))(
               v314,
               0xBu,
               (unsigned int)&object);
      __asm { fnclex }
      if ( v316 < 0 )
        __vbaHresultCheckObj(v316, v602, dword_452168, 64);
      v317 = *(_DWORD *)object;
      v601 = object;
      v318 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v317 + 160))(object, (unsigned int)&string);
      __asm { fnclex }
      if ( v318 < 0 )
        __vbaHresultCheckObj(v318, v601, dword_4532DC, 160);
      v617 = __vbaR8Str(string);
      source[0] = 5;
      __vbaVarMove(v659, source);
      __vbaFreeStr(&string);
      __vbaFreeObjList(2, &out, &object);
      v617 = ::base;
      source[0] = 5;
      v319 = __vbaVarDiv(v627, source, &unk_11879BC);
      v320 = __vbaR8Var(v319);
      right[0] = 5;
      v615 = sqrt(v320);
      __vbaVarMove(v678, right);
      v617 = ::base;
      source[0] = 5;
      v321 = __vbaVarDiv(v627, source, &unk_11879CC);
      v322 = __vbaR8Var(v321);
      right[0] = 5;
      v615 = sqrt(v322);
      __vbaVarMove(v673, right);
      LODWORD(v617) = 2;
      source[0] = 2;
      LODWORD(v615) = 2;
      right[0] = 2;
      v323 = __vbaVarSub(v627, v678, v673);
      v551 = __vbaVarPow(left, source, v323);
      v324 = __vbaVarPow(v625, right, &unk_11874F0);
      v325 = __vbaVarAdd(v624, v324, v551);
      v326 = sqrt(__vbaR8Var(v325));
      v612[0] = 5;
      if ( dword_1187000 != 0 )
        v327 = adj_fdiv_m64(v326, 2.0);
      else
        v327 = v326 / 2.0;
      v613 = v327;
      __vbaVarMove(v657, v612);
      __vbaFreeVar(v624);
      LODWORD(v617) = 2;
      source[0] = 2;
      LODWORD(v615) = 2;
      right[0] = 2;
      v552 = __vbaVarPow(v627, source, v659);
      v328 = __vbaVarPow(left, right, v657);
      v329 = __vbaVarSub(v625, v328, v552);
      v330 = __vbaR8Var(v329);
      v612[0] = 5;
      v613 = sqrt(v330);
      __vbaVarMove(v654, v612);
      LODWORD(v617) = 2;
      source[0] = 2;
      v553 = __vbaVarSub(v627, v678, v673);
      v331 = v54(left, v657, source);
      v332 = __vbaVarDiv(v625, v331, v553);
      v333 = v54(v624, v654, v332);
      __vbaVarMove(v645, v333);
      LODWORD(v617) = 2;
      source[0] = 2;
      v334 = v54(v627, v657, source);
      v335 = __vbaVarDiv(left, v334, &unk_11874F0);
      v336 = v54(v625, v654, v335);
      __vbaVarMove(v641, v336);
      LODWORD(v617) = 2;
      source[0] = 2;
      v581 = (void *)(raw_slot_0 + 1728);
      v337 = __vbaVarDiv(v627, source, &unk_11874F0);
      v338 = __vbaVarSub(left, v645, v337);
      __vbaVarMove(v581, v338);
      v574 = (void *)(raw_slot_0 + 1936);
      LODWORD(v617) = 2;
      source[0] = 2;
      v339 = __vbaVarAdd(v627, v673, v678);
      v340 = __vbaVarDiv(left, source, v339);
      v341 = __vbaVarAdd(v625, v641, v340);
      __vbaVarMove(v574, v341);
      __vbaFreeVarList(2, v627, v625);
      v342 = __vbaVarSub(v627, v678, v673);
      v343 = __vbaVarTstGt(v342, &unk_11874F0);
      LODWORD(v615) = 2;
      right[0] = 2;
      LODWORD(v617) = 2;
      source[0] = 2;
      if ( v343 != 0 )
      {
        v344 = __vbaVarPow(v627, source, v657);
        v554 = v54(left, v344, right);
        v534 = __vbaVarSub(v625, v678, v673);
        v345 = __vbaVarDiv(v624, v534, v554);
      }
      else
      {
        v346 = __vbaVarPow(v627, source, v657);
        v555 = v54(left, v346, right);
        v345 = __vbaVarDiv(v625, &unk_11874F0, v555);
      }
      __vbaVarMove(v660, v345);
      LODWORD(v617) = 2;
      source[0] = 2;
      v347 = v54(v627, v660, source);
      v348 = __vbaVarDiv(left, v347, v659);
      __vbaVarMove(&unk_118784C, v348);
      v666 = 1;
      v589 = dword_11872D0;
      while ( v666 <= v589 )
      {
        LODWORD(v617) = v666;
        source[0] = 3;
        v349 = v54(v627, v646, source);
        __vbaVarMove(v657, v349);
        v350 = __vbaVarSub(v627, v581, v657);
        if ( __vbaVarTstGt(v659, v350) != 0 )
        {
          __vbaVarCopy((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v574);
        }
        else
        {
          LODWORD(v617) = 2;
          source[0] = 2;
          LODWORD(v615) = 2;
          right[0] = 2;
          v556 = __vbaVarPow(v627, source, v659);
          v351 = __vbaVarSub(left, v581, v657);
          v352 = __vbaVarPow(v625, right, v351);
          v353 = __vbaVarSub(v624, v352, v556);
          v354 = __vbaR8Var(v353);
          v612[0] = 5;
          v613 = sqrt(v354);
          v355 = __vbaVarSub(raw_slot_1, v612, v574);
          __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v355);
        }
        ++v666;
      }
      if ( (_WORD)dword_11874A0 == 0 )
        goto LABEL_218;
      LODWORD(v617) = 1;
      source[0] = 32770;
      v356 = __vbaVarTstLt(source, &unk_118784C);
      LODWORD(v617) = 1;
      source[0] = 2;
      if ( v356 != 0 )
      {
        v242 = source;
        goto LABEL_268;
      }
      v357 = __vbaVarDiv(v627, &unk_118784C, source);
    }
    else
    {
      v458 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 840))((void *)raw_slot_0);
      v459 = (int *)__vbaObjSet(&out, v458);
      v460 = *v459;
      v602 = v459;
      v461 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v460 + 64))(
               v459,
               6u,
               (unsigned int)&object);
      __asm { fnclex }
      if ( v461 < 0 )
        __vbaHresultCheckObj(v461, v602, dword_452168, 64);
      v462 = *(_DWORD *)object;
      v601 = object;
      v463 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v462 + 80))(object, (unsigned int)&string);
      __asm { fnclex }
      if ( v463 < 0 )
        __vbaHresultCheckObj(v463, v601, dword_4507F0, 80);
      v600 = (void *)-(__vbaStrCmp((void *)aEx, string) == 0);
      __vbaFreeStr(&string);
      __vbaFreeObjList(2, &out, &object);
      if ( (_WORD)v600 != 0 )
      {
        LODWORD(v617) = 1;
        source[0] = 2;
        __vbaVarMove(v655, source);
      }
      else
      {
        v464 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 820))((void *)raw_slot_0);
        v465 = (int *)__vbaObjSet(&out, v464);
        v466 = *v465;
        v602 = v465;
        v467 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v466 + 64))(
                 v465,
                 0xBu,
                 (unsigned int)&object);
        __asm { fnclex }
        if ( v467 < 0 )
          __vbaHresultCheckObj(v467, v602, dword_452168, 64);
        v468 = *(_DWORD *)object;
        v601 = object;
        v469 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v468 + 160))(object, (unsigned int)&string);
        __asm { fnclex }
        if ( v469 < 0 )
          __vbaHresultCheckObj(v469, v601, dword_4532DC, 160);
        v617 = __vbaR8Str(string);
        source[0] = 5;
        __vbaVarMove(v655, source);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &out, &object);
      }
      LODWORD(v617) = 1;
      source[0] = 2;
      v470 = __vbaVarAdd(v627, v655, source);
      __vbaVarMove(v653, v470);
      LODWORD(v617) = 4;
      source[0] = 2;
      v471 = v54(v627, &unk_11879CC, source);
      v472 = __vbaVarDiv(left, &unk_11879BC, v471);
      v473 = __vbaR8Var(v472);
      right[0] = 5;
      v615 = -sqrt(v473);
      __vbaVarMove(v676, right);
      LODWORD(v617) = 1;
      source[0] = 2;
      v474 = __vbaVarSub(v627, v655, source);
      __vbaVarMove(v664, v474);
      LODWORD(v617) = 2;
      source[0] = 2;
      LODWORD(v615) = 4;
      right[0] = 2;
      v564 = __vbaVarPow(left, source, v676);
      v475 = v54(v625, v653, right);
      v476 = v54(v624, v664, v475);
      v477 = __vbaVarSub(raw_slot_1, v476, v564);
      v478 = __vbaR8Var(v477);
      v612[0] = 5;
      v613 = sqrt(v478);
      LODWORD(v611) = 2;
      v610[0] = 2;
      v479 = __vbaVarNeg(v627, v676);
      v565 = __vbaVarAdd(value, v612, v479);
      v480 = v54(v621, v653, v610);
      v481 = __vbaVarDiv(v620, v480, v565);
      v482 = __vbaR8Var(v481);
      v608[0] = 5;
      v609 = __FYL2X__(v482, 0.6931471805599453094);
      __vbaVarMove(v677, v608);
      __vbaFreeVar(value);
      v483 = __vbaVarDiv(v627, &unk_11874F0, v677);
      __vbaVarMove(v668, v483);
      v617 = ::base;
      source[0] = 5;
      v484 = __vbaVarDiv(v627, source, &unk_11879BC);
      v485 = __vbaR8Var(v484);
      right[0] = 5;
      v615 = sqrt(v485);
      v573 = 16 * *((_DWORD *)descriptor[0] + 5);
      __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) - v573), right);
      v666 = 1;
      v593 = dword_11872D0;
      while ( v666 <= v593 )
      {
        LODWORD(v617) = v666;
        source[0] = 3;
        v486 = v54(v627, v646, source);
        __vbaVarMove(v657, v486);
        LODWORD(v617) = 2;
        source[0] = 2;
        LODWORD(v615) = 1;
        right[0] = 2;
        v487 = v54(v625, v657, v668);
        v488 = __vbaR8Var(v487);
        v612[0] = 5;
        LODWORD(v611) = 1;
        v610[0] = 2;
        v489 = v488 * 1.442695040888963407;
        v490 = rint(v489);
        v613 = __FSCALE__(__F2XM1__(v489 - v490) + 1.0, v490);
        v491 = __vbaVarNeg(value, v668);
        v492 = v54(v621, v657, v491);
        v493 = __vbaR8Var(v492);
        v608[0] = 5;
        v494 = v493 * 1.442695040888963407;
        v495 = rint(v494);
        v609 = __FSCALE__(__F2XM1__(v494 - v495) + 1.0, v495);
        v566 = __vbaVarDiv(v627, source, (void *)(*((_DWORD *)descriptor[0] + 3) - 16 * *((_DWORD *)descriptor[0] + 5)));
        v496 = __vbaVarAdd(left, v655, right);
        v535 = v54(v624, v612, v496);
        v497 = __vbaVarSub(raw_slot_1, v655, v610);
        v498 = v54(v620, v608, v497);
        v499 = __vbaVarAdd(v619, v498, v535);
        v500 = v54(v618, v499, v566);
        __vbaVarMove((void *)(*((_DWORD *)descriptor[0] + 3) + 16 * (v666 - *((_DWORD *)descriptor[0] + 5))), v500);
        __vbaFreeVarList(2, left, v619);
        ++v666;
      }
      LODWORD(v617) = 1;
      source[0] = 32770;
      v501 = __vbaVarTstLt(source, v655);
      LODWORD(v617) = 1;
      source[0] = 2;
      if ( v501 != 0 )
      {
        v242 = source;
        goto LABEL_268;
      }
      v357 = __vbaVarDiv(v627, v655, source);
    }
    v242 = v357;
    goto LABEL_268;
  }
LABEL_275:
  __vbaFreeStr(&v597);
  __vbaAryDestruct(0, descriptor);
  __vbaFreeVar(v678);
  __vbaFreeVar(v677);
  __vbaFreeVar(v676);
  __vbaFreeVar(v675);
  __vbaFreeVar(v674);
  __vbaFreeVar(v673);
  __vbaFreeVar(v672);
  __vbaFreeVar(v671);
  __vbaFreeVar(v670);
  __vbaFreeVar(v669);
  __vbaFreeVar(v668);
  __vbaFreeVar(v667);
  __vbaFreeVar(v664);
  __vbaFreeVar(v663);
  __vbaFreeVar(v662);
  __vbaFreeVar(v661);
  __vbaFreeVar(v660);
  __vbaFreeVar(v659);
  __vbaFreeVar(v658);
  __vbaFreeVar(v657);
  __vbaFreeVar(v656);
  __vbaFreeVar(v655);
  __vbaFreeVar(v654);
  __vbaFreeVar(v653);
  __vbaFreeVar(v652);
  __vbaFreeVar(v651);
  __vbaFreeVar(v650);
  __vbaFreeVar(v649);
  __vbaFreeVar(v648);
  __vbaFreeVar(v646);
  __vbaFreeVar(v645);
  __vbaFreeVar(v644);
  __vbaFreeVar(v643);
  __vbaFreeVar(v642);
  __vbaFreeVar(v641);
  __vbaFreeVar(v640);
  __vbaFreeVar(v639);
  __vbaFreeVar(v638);
  __vbaFreeVar(v637);
  __vbaFreeVar(v636);
  __vbaFreeVar(v635);
  return result;
}

