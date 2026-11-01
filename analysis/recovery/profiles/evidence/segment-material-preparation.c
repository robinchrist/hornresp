unsigned int __stdcall sub_C05FB0(unsigned int raw_slot_0, unsigned int raw_slot_1)
{
  int v2; // ebx
  int v3; // edi
  int v4; // esi
  void *v5; // eax
  void *v6; // eax
  void *v7; // eax
  void *(__stdcall *v8)(void *, void *, void *); // ebx
  int v9; // edx
  void *v10; // eax
  void *v11; // eax
  void *v12; // eax
  void *v13; // eax
  void *v14; // eax
  void *v15; // eax
  void *v16; // eax
  double v17; // st7
  double v18; // st7
  double v19; // st7
  void *v20; // eax
  void *v21; // eax
  double v22; // st7
  double v23; // st7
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
  double v38; // st7
  double v39; // st7
  double v40; // st7
  void *v41; // eax
  void *v42; // eax
  double v43; // st7
  double v44; // st7
  double v45; // st7
  void *v46; // eax
  void *v47; // eax
  void *v48; // eax
  void *v49; // eax
  void *v50; // eax
  void *v51; // eax
  void *v52; // eax
  void *v53; // eax
  void *v54; // eax
  void *v55; // eax
  void *v56; // eax
  void *v57; // eax
  void *v58; // eax
  void *v59; // eax
  void *v60; // eax
  void *v61; // eax
  void *v62; // eax
  void *v63; // eax
  void *v64; // eax
  double v65; // st7
  void *v66; // eax
  void *v67; // eax
  double v68; // st7
  void *v69; // eax
  void *v70; // eax
  double v71; // st7
  void *v72; // eax
  void *v73; // eax
  double v74; // st7
  void *v75; // eax
  void *v76; // eax
  double v77; // st7
  void *v78; // eax
  void *v79; // eax
  void *v80; // eax
  void *v81; // eax
  void *v82; // eax
  void *v83; // eax
  void *v84; // eax
  void *v85; // eax
  void *v86; // eax
  void *v87; // eax
  void *v88; // eax
  void *v89; // eax
  void *v90; // eax
  void *v91; // eax
  double v92; // st7
  void *v93; // eax
  void *v94; // eax
  double v95; // st7
  void *v96; // eax
  double v97; // st7
  void *v98; // eax
  void *v99; // eax
  double v100; // st7
  void *v101; // eax
  void *v102; // eax
  double v103; // st7
  void *v104; // eax
  void *v105; // eax
  void *v106; // eax
  void *v107; // eax
  int v108; // eax
  bool v109; // zf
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
  void *v129; // eax
  void *v130; // eax
  void *v131; // eax
  void *v132; // eax
  void *v133; // eax
  void *v134; // eax
  void *v135; // eax
  void *v136; // eax
  void *v137; // eax
  void *v138; // eax
  void *v139; // eax
  void *v140; // eax
  void *v141; // eax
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
  void *v160; // eax
  void *v161; // eax
  void *v162; // eax
  void *v163; // eax
  void *v164; // eax
  void *v165; // eax
  void *v166; // eax
  void *v167; // eax
  void *v168; // eax
  void *v169; // eax
  void *v170; // eax
  void *v171; // eax
  void *v172; // eax
  void *v173; // eax
  void *v174; // eax
  void *v175; // eax
  void *v176; // eax
  void *v177; // eax
  void *v178; // eax
  void *v179; // eax
  void *v180; // eax
  void *v181; // eax
  void *v182; // eax
  void *v183; // eax
  void *v184; // eax
  void *v185; // eax
  void *v186; // eax
  void *v187; // eax
  void *v188; // eax
  void *v189; // eax
  void *v190; // eax
  void *v191; // eax
  double v192; // st7
  void *v193; // eax
  void *v194; // eax
  double v195; // st7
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
  void *v214; // eax
  void *v215; // eax
  void *v216; // eax
  void *v217; // eax
  void *v218; // eax
  void *v219; // eax
  void *v220; // eax
  void *v221; // eax
  void *v222; // eax
  void *v223; // eax
  void *v224; // eax
  void *v225; // eax
  void *v226; // eax
  double v227; // st7
  void *v228; // eax
  void *v229; // eax
  void *v230; // eax
  void *v231; // eax
  double v232; // st7
  int v233; // edx
  void *v234; // eax
  void *v235; // eax
  void *v236; // eax
  void *v237; // eax
  void *v238; // eax
  double v239; // st7
  void *v240; // eax
  double v241; // st7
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
  void *v265; // edx
  unsigned int *v266; // ecx
  int v267; // eax
  void *v268; // eax
  void *v269; // eax
  void *v270; // eax
  void *v271; // eax
  void *v272; // eax
  void *v273; // eax
  void *v274; // eax
  void *v275; // eax
  void *v276; // eax
  void *v277; // eax
  void *v278; // eax
  void *v279; // eax
  void *v280; // eax
  void *v281; // eax
  void *v282; // eax
  void *v283; // eax
  void *v284; // eax
  void *v285; // eax
  void *v286; // eax
  void *v287; // eax
  void *v288; // eax
  void *v289; // eax
  void *v290; // eax
  void *v291; // eax
  void *v292; // eax
  void *v293; // eax
  void *v294; // eax
  void *v295; // eax
  void *v296; // eax
  void *v297; // eax
  void *v298; // eax
  void *v299; // eax
  void *v300; // eax
  void *v301; // eax
  void *v302; // eax
  void *v303; // eax
  void *v304; // eax
  void *v305; // eax
  void *v306; // eax
  void *v307; // eax
  void *v308; // eax
  void *v309; // eax
  void *v310; // eax
  void *v311; // eax
  void *v312; // eax
  double v313; // st7
  void *v314; // eax
  void *v315; // eax
  void *v316; // eax
  void *v317; // eax
  double v318; // st7
  void *v319; // eax
  void *v320; // eax
  void *v321; // eax
  void *v322; // eax
  void *v323; // eax
  void *v324; // eax
  void *v325; // eax
  void *v326; // eax
  void *v327; // eax
  void *v328; // eax
  double v329; // st7
  void *v330; // eax
  void *v331; // eax
  void *v332; // edx
  void *v333; // eax
  void *v334; // eax
  void *v335; // eax
  void *v336; // eax
  void *v337; // eax
  void *v338; // eax
  void *v339; // eax
  void *v340; // eax
  void *v341; // eax
  double v342; // st7
  void *v343; // eax
  void *v344; // eax
  void *v345; // eax
  void *v346; // eax
  void *v347; // eax
  double v348; // st7
  void *v349; // eax
  void *v350; // eax
  void *v351; // eax
  void *v352; // eax
  void *v353; // eax
  void *v354; // eax
  void *v355; // eax
  void *v356; // eax
  void *v357; // eax
  void *v358; // eax
  void *v359; // eax
  void *v360; // eax
  void *v361; // eax
  void *v362; // eax
  void *v363; // eax
  void *v364; // eax
  void *v365; // eax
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
  void *v376; // eax
  void *v377; // eax
  double v378; // st7
  unsigned int result; // eax
  void *v380; // [esp-4h] [ebp-A7Ch]
  void *v381; // [esp-4h] [ebp-A7Ch]
  void *v382; // [esp+0h] [ebp-A78h]
  void *v383; // [esp+0h] [ebp-A78h]
  void *v384; // [esp+0h] [ebp-A78h]
  void *v385; // [esp+0h] [ebp-A78h]
  void *v386; // [esp+0h] [ebp-A78h]
  void *v387; // [esp+0h] [ebp-A78h]
  void *v388; // [esp+0h] [ebp-A78h]
  void *v389; // [esp+0h] [ebp-A78h]
  void *v390; // [esp+0h] [ebp-A78h]
  void *v391; // [esp+0h] [ebp-A78h]
  void *v392; // [esp+0h] [ebp-A78h]
  void *v393; // [esp+0h] [ebp-A78h]
  void *v394; // [esp+0h] [ebp-A78h]
  void *v395; // [esp+0h] [ebp-A78h]
  void *v396; // [esp+0h] [ebp-A78h]
  void *v397; // [esp+0h] [ebp-A78h]
  void *v398; // [esp+0h] [ebp-A78h]
  void *v399; // [esp+0h] [ebp-A78h]
  void *v400; // [esp+0h] [ebp-A78h]
  void *v401; // [esp+0h] [ebp-A78h]
  void *v402; // [esp+0h] [ebp-A78h]
  void *v403; // [esp+4h] [ebp-A74h]
  void *v404; // [esp+4h] [ebp-A74h]
  void *v405; // [esp+4h] [ebp-A74h]
  void *v406; // [esp+4h] [ebp-A74h]
  void *v407; // [esp+4h] [ebp-A74h]
  void *v408; // [esp+4h] [ebp-A74h]
  void *v409; // [esp+4h] [ebp-A74h]
  void *v410; // [esp+4h] [ebp-A74h]
  void *v411; // [esp+4h] [ebp-A74h]
  void *v412; // [esp+4h] [ebp-A74h]
  void *v413; // [esp+4h] [ebp-A74h]
  void *v414; // [esp+4h] [ebp-A74h]
  void *v415; // [esp+4h] [ebp-A74h]
  void *v416; // [esp+4h] [ebp-A74h]
  void *v417; // [esp+4h] [ebp-A74h]
  void *v418; // [esp+4h] [ebp-A74h]
  void *v419; // [esp+4h] [ebp-A74h]
  void *v420; // [esp+4h] [ebp-A74h]
  void *v421; // [esp+4h] [ebp-A74h]
  void *v422; // [esp+4h] [ebp-A74h]
  void *v423; // [esp+4h] [ebp-A74h]
  void *v424; // [esp+4h] [ebp-A74h]
  void *v425; // [esp+4h] [ebp-A74h]
  void *v426; // [esp+4h] [ebp-A74h]
  void *v427; // [esp+4h] [ebp-A74h]
  void *v428; // [esp+4h] [ebp-A74h]
  void *v429; // [esp+4h] [ebp-A74h]
  void *v430; // [esp+4h] [ebp-A74h]
  void *v431; // [esp+4h] [ebp-A74h]
  void *v432; // [esp+4h] [ebp-A74h]
  void *v433; // [esp+4h] [ebp-A74h]
  void *v434; // [esp+4h] [ebp-A74h]
  void *v435; // [esp+4h] [ebp-A74h]
  void *v436; // [esp+4h] [ebp-A74h]
  void *v437; // [esp+4h] [ebp-A74h]
  void *v438; // [esp+4h] [ebp-A74h]
  void *v439; // [esp+4h] [ebp-A74h]
  void *v440; // [esp+4h] [ebp-A74h]
  void *v441; // [esp+4h] [ebp-A74h]
  void *v442; // [esp+4h] [ebp-A74h]
  void *v443; // [esp+4h] [ebp-A74h]
  void *v444; // [esp+4h] [ebp-A74h]
  void *v445; // [esp+4h] [ebp-A74h]
  void *v446; // [esp+4h] [ebp-A74h]
  void *v447; // [esp+4h] [ebp-A74h]
  void *v448; // [esp+4h] [ebp-A74h]
  void *v449; // [esp+4h] [ebp-A74h]
  void *v450; // [esp+4h] [ebp-A74h]
  void *v451; // [esp+4h] [ebp-A74h]
  void *v452; // [esp+4h] [ebp-A74h]
  void *v453; // [esp+4h] [ebp-A74h]
  void *v454; // [esp+4h] [ebp-A74h]
  void *v455; // [esp+4h] [ebp-A74h]
  void *v456; // [esp+4h] [ebp-A74h]
  void *v457; // [esp+4h] [ebp-A74h]
  void *v458; // [esp+4h] [ebp-A74h]
  void *v459; // [esp+4h] [ebp-A74h]
  void *v460; // [esp+4h] [ebp-A74h]
  void *v461; // [esp+4h] [ebp-A74h]
  void *v462; // [esp+4h] [ebp-A74h]
  void *v463; // [esp+4h] [ebp-A74h]
  void *v464; // [esp+4h] [ebp-A74h]
  void *v465; // [esp+4h] [ebp-A74h]
  void *v466; // [esp+4h] [ebp-A74h]
  void *v467; // [esp+4h] [ebp-A74h]
  void *v468; // [esp+4h] [ebp-A74h]
  void *v469; // [esp+4h] [ebp-A74h]
  void *v470; // [esp+4h] [ebp-A74h]
  _DWORD v471[3]; // [esp+8h] [ebp-A70h] BYREF
  int v472; // [esp+14h] [ebp-A64h]
  void *v473; // [esp+18h] [ebp-A60h]
  int v474; // [esp+1Ch] [ebp-A5Ch]
  void *second; // [esp+20h] [ebp-A58h]
  int v476; // [esp+24h] [ebp-A54h]
  int v477; // [esp+28h] [ebp-A50h]
  int v478; // [esp+2Ch] [ebp-A4Ch]
  long double v479; // [esp+3Ch] [ebp-A3Ch]
  unsigned int raw_slot_5[2]; // [esp+54h] [ebp-A24h] BYREF
  unsigned int v481; // [esp+5Ch] [ebp-A1Ch]
  unsigned int raw_slot_4[2]; // [esp+64h] [ebp-A14h] BYREF
  long double v483; // [esp+6Ch] [ebp-A0Ch]
  _DWORD p3[2]; // [esp+74h] [ebp-A04h] BYREF
  double v485; // [esp+7Ch] [ebp-9FCh]
  _DWORD p2[2]; // [esp+84h] [ebp-9F4h] BYREF
  double v487; // [esp+8Ch] [ebp-9ECh]
  _DWORD left[2]; // [esp+94h] [ebp-9E4h] BYREF
  double v489; // [esp+9Ch] [ebp-9DCh]
  _DWORD v490[4]; // [esp+A4h] [ebp-9D4h] BYREF
  _DWORD v491[4]; // [esp+B4h] [ebp-9C4h] BYREF
  _DWORD v492[4]; // [esp+C4h] [ebp-9B4h] BYREF
  _DWORD v493[4]; // [esp+D4h] [ebp-9A4h] BYREF
  _DWORD v494[4]; // [esp+E4h] [ebp-994h] BYREF
  _DWORD v495[4]; // [esp+F4h] [ebp-984h] BYREF
  _DWORD v496[4]; // [esp+104h] [ebp-974h] BYREF
  unsigned int v497[4]; // [esp+114h] [ebp-964h] BYREF
  unsigned int v498[4]; // [esp+124h] [ebp-954h] BYREF
  _DWORD value[4]; // [esp+134h] [ebp-944h] BYREF
  int out[2]; // [esp+144h] [ebp-934h] BYREF
  int v501; // [esp+14Ch] [ebp-92Ch]
  _DWORD v502[4]; // [esp+154h] [ebp-924h] BYREF
  _DWORD v503[4]; // [esp+164h] [ebp-914h] BYREF
  _DWORD v504[4]; // [esp+174h] [ebp-904h] BYREF
  unsigned int v505[4]; // [esp+184h] [ebp-8F4h] BYREF
  _DWORD v506[4]; // [esp+194h] [ebp-8E4h] BYREF
  _DWORD v507[4]; // [esp+1A4h] [ebp-8D4h] BYREF
  _DWORD v508[4]; // [esp+1B4h] [ebp-8C4h] BYREF
  _DWORD v509[4]; // [esp+1C4h] [ebp-8B4h] BYREF
  _DWORD v510[4]; // [esp+1D4h] [ebp-8A4h] BYREF
  _DWORD v511[4]; // [esp+1E4h] [ebp-894h] BYREF
  _DWORD v512[4]; // [esp+1F4h] [ebp-884h] BYREF
  unsigned int v513[4]; // [esp+204h] [ebp-874h] BYREF
  _DWORD source[4]; // [esp+214h] [ebp-864h] BYREF
  unsigned int raw_slot_18[4]; // [esp+224h] [ebp-854h] BYREF
  unsigned int raw_slot_7[4]; // [esp+234h] [ebp-844h] BYREF
  unsigned int raw_slot_13[4]; // [esp+244h] [ebp-834h] BYREF
  _DWORD v518[4]; // [esp+254h] [ebp-824h] BYREF
  unsigned int v519[4]; // [esp+264h] [ebp-814h] BYREF
  unsigned int v520[4]; // [esp+274h] [ebp-804h] BYREF
  _DWORD v521[4]; // [esp+284h] [ebp-7F4h] BYREF
  _DWORD p6[4]; // [esp+294h] [ebp-7E4h] BYREF
  unsigned int v523[4]; // [esp+2A4h] [ebp-7D4h] BYREF
  unsigned int v524[4]; // [esp+2B4h] [ebp-7C4h] BYREF
  unsigned int raw_slot_9[4]; // [esp+2C4h] [ebp-7B4h] BYREF
  _DWORD v526[4]; // [esp+2D4h] [ebp-7A4h] BYREF
  _DWORD v527[4]; // [esp+2E4h] [ebp-794h] BYREF
  unsigned int raw_slot_19[4]; // [esp+2F4h] [ebp-784h] BYREF
  unsigned int raw_slot_22[4]; // [esp+304h] [ebp-774h] BYREF
  _DWORD v530[4]; // [esp+314h] [ebp-764h] BYREF
  unsigned int raw_slot_15[4]; // [esp+324h] [ebp-754h] BYREF
  _DWORD v532[4]; // [esp+334h] [ebp-744h] BYREF
  _DWORD v533[4]; // [esp+344h] [ebp-734h] BYREF
  _DWORD v534[4]; // [esp+354h] [ebp-724h] BYREF
  _DWORD right[4]; // [esp+364h] [ebp-714h] BYREF
  unsigned int raw_slot_2[4]; // [esp+374h] [ebp-704h] BYREF
  _DWORD p7[4]; // [esp+384h] [ebp-6F4h] BYREF
  _DWORD p10[4]; // [esp+394h] [ebp-6E4h] BYREF
  _DWORD v539[4]; // [esp+3A4h] [ebp-6D4h] BYREF
  _DWORD v540[4]; // [esp+3B4h] [ebp-6C4h] BYREF
  unsigned int raw_slot_11[4]; // [esp+3C4h] [ebp-6B4h] BYREF
  unsigned int v542[4]; // [esp+3D4h] [ebp-6A4h] BYREF
  _DWORD v543[4]; // [esp+3E4h] [ebp-694h] BYREF
  _DWORD v544[4]; // [esp+3F4h] [ebp-684h] BYREF
  _DWORD v545[4]; // [esp+404h] [ebp-674h] BYREF
  _DWORD v546[4]; // [esp+414h] [ebp-664h] BYREF
  _DWORD v547[4]; // [esp+424h] [ebp-654h] BYREF
  _DWORD v548[4]; // [esp+434h] [ebp-644h] BYREF
  unsigned int raw_slot_23[4]; // [esp+444h] [ebp-634h] BYREF
  _DWORD v550[4]; // [esp+454h] [ebp-624h] BYREF
  unsigned int v551[4]; // [esp+464h] [ebp-614h] BYREF
  _DWORD v552[4]; // [esp+474h] [ebp-604h] BYREF
  _DWORD v553[4]; // [esp+484h] [ebp-5F4h] BYREF
  _DWORD v554[4]; // [esp+494h] [ebp-5E4h] BYREF
  _DWORD v555[4]; // [esp+4A4h] [ebp-5D4h] BYREF
  _DWORD v556[4]; // [esp+4B4h] [ebp-5C4h] BYREF
  _DWORD p11[4]; // [esp+4C4h] [ebp-5B4h] BYREF
  _DWORD v558[4]; // [esp+4D4h] [ebp-5A4h] BYREF
  _DWORD v559[4]; // [esp+4E4h] [ebp-594h] BYREF
  _DWORD v560[4]; // [esp+4F4h] [ebp-584h] BYREF
  _DWORD v561[4]; // [esp+504h] [ebp-574h] BYREF
  _DWORD v562[4]; // [esp+514h] [ebp-564h] BYREF
  _DWORD v563[4]; // [esp+524h] [ebp-554h] BYREF
  _DWORD v564[4]; // [esp+534h] [ebp-544h] BYREF
  _DWORD v565[4]; // [esp+544h] [ebp-534h] BYREF
  _DWORD v566[4]; // [esp+554h] [ebp-524h] BYREF
  _DWORD v567[4]; // [esp+564h] [ebp-514h] BYREF
  _DWORD v568[4]; // [esp+574h] [ebp-504h] BYREF
  _DWORD v569[4]; // [esp+584h] [ebp-4F4h] BYREF
  unsigned int v570[4]; // [esp+594h] [ebp-4E4h] BYREF
  unsigned int raw_slot_12[4]; // [esp+5A4h] [ebp-4D4h] BYREF
  unsigned int v572[4]; // [esp+5B4h] [ebp-4C4h] BYREF
  _DWORD v573[4]; // [esp+5C4h] [ebp-4B4h] BYREF
  _DWORD v574[4]; // [esp+5D4h] [ebp-4A4h] BYREF
  unsigned int v575[4]; // [esp+5E4h] [ebp-494h] BYREF
  _DWORD v576[4]; // [esp+5F4h] [ebp-484h] BYREF
  _DWORD v577[4]; // [esp+604h] [ebp-474h] BYREF
  unsigned int raw_slot_6[4]; // [esp+614h] [ebp-464h] BYREF
  unsigned int raw_slot_8[4]; // [esp+624h] [ebp-454h] BYREF
  _DWORD v580[4]; // [esp+634h] [ebp-444h] BYREF
  _DWORD v581[4]; // [esp+644h] [ebp-434h] BYREF
  _DWORD v582[4]; // [esp+654h] [ebp-424h] BYREF
  _DWORD v583[4]; // [esp+664h] [ebp-414h] BYREF
  _DWORD v584[4]; // [esp+674h] [ebp-404h] BYREF
  unsigned int raw_slot_3[4]; // [esp+684h] [ebp-3F4h] BYREF
  _DWORD v586[4]; // [esp+694h] [ebp-3E4h] BYREF
  _DWORD v587[4]; // [esp+6A4h] [ebp-3D4h] BYREF
  unsigned int raw_slot_14[4]; // [esp+6B4h] [ebp-3C4h] BYREF
  _DWORD v589[4]; // [esp+6C4h] [ebp-3B4h] BYREF
  _DWORD v590[4]; // [esp+6D4h] [ebp-3A4h] BYREF
  _DWORD v591[4]; // [esp+6E4h] [ebp-394h] BYREF
  int v592; // [esp+6F4h] [ebp-384h]
  unsigned int v593[4]; // [esp+6F8h] [ebp-380h] BYREF
  _DWORD v594[4]; // [esp+708h] [ebp-370h] BYREF
  _DWORD v595[4]; // [esp+718h] [ebp-360h] BYREF
  _DWORD v596[4]; // [esp+728h] [ebp-350h] BYREF
  unsigned int raw_slot_16[4]; // [esp+738h] [ebp-340h] BYREF
  _DWORD v598[4]; // [esp+748h] [ebp-330h] BYREF
  unsigned int raw_slot_10[4]; // [esp+758h] [ebp-320h] BYREF
  _DWORD v600[4]; // [esp+768h] [ebp-310h] BYREF
  _DWORD v601[4]; // [esp+778h] [ebp-300h] BYREF
  _DWORD v602[4]; // [esp+788h] [ebp-2F0h] BYREF
  _DWORD v603[4]; // [esp+798h] [ebp-2E0h] BYREF
  _DWORD v604[4]; // [esp+7A8h] [ebp-2D0h] BYREF
  unsigned int v605[4]; // [esp+7B8h] [ebp-2C0h] BYREF
  _DWORD v606[4]; // [esp+7C8h] [ebp-2B0h] BYREF
  _DWORD v607[4]; // [esp+7D8h] [ebp-2A0h] BYREF
  _DWORD p4[4]; // [esp+7E8h] [ebp-290h] BYREF
  _DWORD v609[4]; // [esp+7F8h] [ebp-280h] BYREF
  _DWORD v610[4]; // [esp+808h] [ebp-270h] BYREF
  _DWORD v611[4]; // [esp+818h] [ebp-260h] BYREF
  _DWORD v612[4]; // [esp+828h] [ebp-250h] BYREF
  _DWORD v613[4]; // [esp+838h] [ebp-240h] BYREF
  _DWORD v614[4]; // [esp+848h] [ebp-230h] BYREF
  _DWORD v615[4]; // [esp+858h] [ebp-220h] BYREF
  _DWORD v616[4]; // [esp+868h] [ebp-210h] BYREF
  unsigned int raw_slot_17[4]; // [esp+878h] [ebp-200h] BYREF
  unsigned int raw_slot_20[4]; // [esp+888h] [ebp-1F0h] BYREF
  _DWORD v619[4]; // [esp+898h] [ebp-1E0h] BYREF
  _DWORD v620[4]; // [esp+8A8h] [ebp-1D0h] BYREF
  _DWORD v621[4]; // [esp+8B8h] [ebp-1C0h] BYREF
  _DWORD v622[4]; // [esp+8C8h] [ebp-1B0h] BYREF
  _DWORD v623[4]; // [esp+8D8h] [ebp-1A0h] BYREF
  _DWORD v624[4]; // [esp+8E8h] [ebp-190h] BYREF
  _DWORD p5[4]; // [esp+8F8h] [ebp-180h] BYREF
  _DWORD p8[4]; // [esp+908h] [ebp-170h] BYREF
  unsigned int v627[4]; // [esp+918h] [ebp-160h] BYREF
  _DWORD v628[4]; // [esp+928h] [ebp-150h] BYREF
  _DWORD v629[4]; // [esp+938h] [ebp-140h] BYREF
  _DWORD v630[4]; // [esp+948h] [ebp-130h] BYREF
  _DWORD v631[4]; // [esp+958h] [ebp-120h] BYREF
  _DWORD v632[4]; // [esp+968h] [ebp-110h] BYREF
  unsigned int raw_slot_21[4]; // [esp+978h] [ebp-100h] BYREF
  _DWORD v634[4]; // [esp+988h] [ebp-F0h] BYREF
  unsigned int v635[4]; // [esp+998h] [ebp-E0h] BYREF
  _DWORD v636[4]; // [esp+9A8h] [ebp-D0h] BYREF
  _DWORD v637[4]; // [esp+9B8h] [ebp-C0h] BYREF
  _DWORD v638[4]; // [esp+9C8h] [ebp-B0h] BYREF
  _DWORD v639[4]; // [esp+9D8h] [ebp-A0h] BYREF
  _DWORD v640[4]; // [esp+9E8h] [ebp-90h] BYREF
  _DWORD v641[4]; // [esp+9F8h] [ebp-80h] BYREF
  _DWORD v642[4]; // [esp+A08h] [ebp-70h] BYREF
  _DWORD p9[4]; // [esp+A18h] [ebp-60h] BYREF
  _DWORD v644[4]; // [esp+A28h] [ebp-50h] BYREF
  unsigned int v645[4]; // [esp+A38h] [ebp-40h] BYREF
  _DWORD v646[4]; // [esp+A48h] [ebp-30h] BYREF
  _DWORD v647[8]; // [esp+A58h] [ebp-20h] BYREF

  v647[5] = &_vbaExceptHandler;
  v647[4] = NtCurrentTeb()->NtTib.ExceptionList;
  v471[2] = v2;
  v471[1] = v4;
  v471[0] = v3;
  v647[6] = v471;
  v647[7] = dword_40C508;
  v647[0] = 0;
  v646[0] = 0;
  v645[0] = 0;
  v644[0] = 0;
  p9[0] = 0;
  v642[0] = 0;
  v641[0] = 0;
  v640[0] = 0;
  v639[0] = 0;
  v638[0] = 0;
  v637[0] = 0;
  v636[0] = 0;
  v635[0] = 0;
  v634[0] = 0;
  raw_slot_21[0] = 0;
  v632[0] = 0;
  v631[0] = 0;
  v630[0] = 0;
  v629[0] = 0;
  v628[0] = 0;
  v627[0] = 0;
  p8[0] = 0;
  p5[0] = 0;
  v624[0] = 0;
  v623[0] = 0;
  v622[0] = 0;
  v621[0] = 0;
  v620[0] = 0;
  v619[0] = 0;
  raw_slot_20[0] = 0;
  raw_slot_17[0] = 0;
  v616[0] = 0;
  v615[0] = 0;
  v614[0] = 0;
  v613[0] = 0;
  v612[0] = 0;
  v611[0] = 0;
  v610[0] = 0;
  v609[0] = 0;
  p4[0] = 0;
  v607[0] = 0;
  v606[0] = 0;
  v605[0] = 0;
  v604[0] = 0;
  v603[0] = 0;
  v602[0] = 0;
  v601[0] = 0;
  v600[0] = 0;
  raw_slot_10[0] = 0;
  v598[0] = 0;
  raw_slot_16[0] = 0;
  v596[0] = 0;
  v595[0] = 0;
  v594[0] = 0;
  v593[0] = 0;
  v591[0] = 0;
  v590[0] = 0;
  v589[0] = 0;
  raw_slot_14[0] = 0;
  v587[0] = 0;
  v586[0] = 0;
  raw_slot_3[0] = 0;
  v584[0] = 0;
  v583[0] = 0;
  v582[0] = 0;
  v581[0] = 0;
  v580[0] = 0;
  raw_slot_8[0] = 0;
  raw_slot_6[0] = 0;
  v577[0] = 0;
  v576[0] = 0;
  v575[0] = 0;
  v574[0] = 0;
  v573[0] = 0;
  v572[0] = 0;
  raw_slot_12[0] = 0;
  v570[0] = 0;
  v569[0] = 0;
  v568[0] = 0;
  v567[0] = 0;
  v566[0] = 0;
  v565[0] = 0;
  v564[0] = 0;
  v563[0] = 0;
  v562[0] = 0;
  v561[0] = 0;
  v560[0] = 0;
  v559[0] = 0;
  v558[0] = 0;
  p11[0] = 0;
  v556[0] = 0;
  v555[0] = 0;
  v554[0] = 0;
  v553[0] = 0;
  v552[0] = 0;
  v551[0] = 0;
  v550[0] = 0;
  raw_slot_23[0] = 0;
  v548[0] = 0;
  v547[0] = 0;
  v546[0] = 0;
  v545[0] = 0;
  v544[0] = 0;
  v543[0] = 0;
  v542[0] = 0;
  raw_slot_11[0] = 0;
  v540[0] = 0;
  v539[0] = 0;
  p10[0] = 0;
  p7[0] = 0;
  raw_slot_2[0] = 0;
  right[0] = 0;
  v534[0] = 0;
  v533[0] = 0;
  v532[0] = 0;
  raw_slot_15[0] = 0;
  v530[0] = 0;
  raw_slot_22[0] = 0;
  raw_slot_19[0] = 0;
  v527[0] = 0;
  v526[0] = 0;
  raw_slot_9[0] = 0;
  v524[0] = 0;
  v523[0] = 0;
  p6[0] = 0;
  v521[0] = 0;
  v520[0] = 0;
  v519[0] = 0;
  v518[0] = 0;
  raw_slot_13[0] = 0;
  raw_slot_7[0] = 0;
  raw_slot_18[0] = 0;
  source[0] = 0;
  v513[0] = 0;
  v512[0] = 0;
  v511[0] = 0;
  v510[0] = 0;
  v509[0] = 0;
  v508[0] = 0;
  v507[0] = 0;
  v506[0] = 0;
  v505[0] = 0;
  v504[0] = 0;
  v503[0] = 0;
  v502[0] = 0;
  out[0] = 0;
  value[0] = 0;
  v498[0] = 0;
  v497[0] = 0;
  v496[0] = 0;
  v495[0] = 0;
  v494[0] = 0;
  v493[0] = 0;
  v492[0] = 0;
  v491[0] = 0;
  v490[0] = 0;
  left[0] = 0;
  p2[0] = 0;
  p3[0] = 0;
  raw_slot_4[0] = 0;
  raw_slot_5[0] = 0;
  v5 = __vbaVarMul(out, (void *)(raw_slot_0 + 76), (void *)(raw_slot_0 + 1856));
  __vbaVarMove(v573, v5);
  v489 = base + base;
  left[0] = 5;
  v6 = __vbaVarMul(out, &unk_1187320, left);
  __vbaVarMove(&unk_1187ADC, v6);
  v7 = __vbaVarDiv(out, &unk_1187024, &unk_1187ADC);
  __vbaVarMove(&unk_11874A8, v7);
  if ( *(_WORD *)dword_11888B0 != 0 )
  {
    v8 = __vbaVarAdd;
    v592 = 1;
    while ( v592 <= 7 )
    {
      v9 = *(_DWORD *)(raw_slot_0 + 1984);
      v478 = 16 * v592;
      LODWORD(v489) = 0;
      left[0] = 32770;
      if ( __vbaVarTstEq(left, (void *)(16 * v592 + v9)) != 0 )
      {
        v10 = __vbaVarMul(out, &unk_1187024, &unk_1187044);
        __vbaVarMove((void *)(dword_1187C30 + v478), v10);
        LODWORD(v489) = 0;
        left[0] = 2;
        __vbaVarMove((void *)(dword_1187C4C + v478), left);
        __vbaVarCopy((void *)(dword_11874C8 + v478), &unk_11874A8);
        LODWORD(v489) = 0;
        left[0] = 2;
        __vbaVarMove((void *)(dword_11874E4 + v478), left);
        ++v592;
      }
      else
      {
        v489 = 3.1;
        left[0] = 5;
        v11 = __vbaVarMul(out, &unk_1187054, left);
        v12 = __vbaVarDiv(value, (void *)(v478 + *(_DWORD *)(raw_slot_0 + 1984)), v11);
        __vbaVarMove(right, v12);
        v13 = __vbaVarNeg(out, &unk_1187ADC);
        v14 = __vbaVarMul(value, right, v13);
        __vbaVarMove(source, v14);
        LODWORD(v489) = 1;
        left[0] = 2;
        v15 = __vbaVarMul(out, source, source);
        v16 = __vbaVarAdd(value, v15, left);
        v17 = __vbaR8Var(v16);
        p2[0] = 5;
        v18 = sqrt(v17) + 1.0;
        if ( dword_1187000 != 0 )
          v19 = adj_fdiv_m64(v18, 2.0);
        else
          v19 = v18 / 2.0;
        v487 = sqrt(v19);
        __vbaVarMove(v631, p2);
        __vbaFreeVar(value);
        LODWORD(v489) = 1;
        left[0] = 2;
        v20 = __vbaVarMul(out, source, source);
        v21 = __vbaVarAdd(value, v20, left);
        v22 = sqrt(__vbaR8Var(v21)) - 1.0;
        if ( dword_1187000 != 0 )
          v23 = adj_fdiv_m64(v22, 2.0);
        else
          v23 = v22 / 2.0;
        v479 = sqrt(v23);
        v24 = __vbaR8Var(source);
        v477 = __vbaR8Sgn(v24);
        p2[0] = 5;
        v487 = (double)v477 * v479;
        __vbaVarMove(v503, p2);
        __vbaFreeVar(value);
        LODWORD(v487) = 1;
        p2[0] = 2;
        v489 = 0.403;
        left[0] = 5;
        v382 = __vbaVarMul(out, v631, left);
        v380 = __vbaVarMul(value, v631, v631);
        v25 = __vbaVarMul(v498, v503, v503);
        v26 = __vbaVarAdd(v497, v25, v380);
        v27 = __vbaVarDiv(v496, v26, v382);
        v28 = __vbaVarAdd(v495, v27, p2);
        __vbaVarMove(v623, v28);
        __vbaFreeVar(v497);
        v489 = -0.403;
        left[0] = 5;
        v403 = __vbaVarMul(out, v503, left);
        v383 = __vbaVarMul(value, v631, v631);
        v29 = __vbaVarMul(v498, v503, v503);
        v30 = __vbaVarAdd(v497, v29, v383);
        v31 = __vbaVarDiv(v496, v30, v403);
        __vbaVarMove(v642, v31);
        __vbaFreeVar(v497);
        v489 = 2.1;
        left[0] = 5;
        v32 = __vbaVarMul(out, &unk_1187054, left);
        v33 = __vbaVarDiv(value, (void *)(v478 + *(_DWORD *)(raw_slot_0 + 1984)), v32);
        __vbaVarMove(v568, v33);
        v34 = __vbaVarNeg(out, &unk_1187ADC);
        v35 = __vbaVarMul(value, v568, v34);
        __vbaVarMove(source, v35);
        LODWORD(v489) = 1;
        left[0] = 2;
        v36 = __vbaVarMul(out, source, source);
        v37 = __vbaVarAdd(value, v36, left);
        v38 = __vbaR8Var(v37);
        p2[0] = 5;
        v39 = sqrt(v38) + 1.0;
        if ( dword_1187000 != 0 )
          v40 = adj_fdiv_m64(v39, 2.0);
        else
          v40 = v39 / 2.0;
        v487 = sqrt(v40);
        __vbaVarMove(v631, p2);
        __vbaFreeVar(value);
        LODWORD(v489) = 1;
        left[0] = 2;
        v41 = __vbaVarMul(out, source, source);
        v42 = __vbaVarAdd(value, v41, left);
        v43 = sqrt(__vbaR8Var(v42)) - 1.0;
        if ( dword_1187000 != 0 )
          v44 = adj_fdiv_m64(v43, 2.0);
        else
          v44 = v43 / 2.0;
        v479 = sqrt(v44);
        v45 = __vbaR8Var(source);
        v476 = __vbaR8Sgn(v45);
        p2[0] = 5;
        v487 = (double)v476 * v479;
        __vbaVarMove(v503, p2);
        __vbaFreeVar(value);
        LODWORD(v489) = 1;
        left[0] = 2;
        v381 = __vbaVarMul(out, v631, v631);
        v46 = __vbaVarMul(value, v503, v503);
        v47 = __vbaVarAdd(v498, v46, v381);
        v48 = __vbaVarDiv(v497, v47, v631);
        v49 = __vbaVarSub(v496, v48, left);
        __vbaVarMove(v615, v49);
        __vbaFreeVar(v498);
        v384 = __vbaVarMul(out, v631, v631);
        v50 = __vbaVarMul(value, v503, v503);
        v51 = __vbaVarAdd(v498, v50, v384);
        v52 = __vbaVarDiv(v497, v51, v503);
        __vbaVarMove(v632, v52);
        __vbaFreeVar(v498);
        v404 = __vbaVarMul(out, v615, v623);
        v53 = __vbaVarMul(value, v632, v642);
        v54 = __vbaVarSub(v498, v53, v404);
        __vbaVarMove(v606, v54);
        v405 = __vbaVarMul(out, v615, v642);
        v55 = __vbaVarMul(value, v632, v623);
        v56 = __vbaVarAdd(v498, v55, v405);
        __vbaVarMove(v624, v56);
        v385 = __vbaVarMul(out, v606, v606);
        v57 = __vbaVarMul(value, v624, v624);
        v58 = __vbaVarAdd(v498, v57, v385);
        v59 = __vbaVarDiv(v497, v58, v606);
        __vbaVarMove(v595, v59);
        __vbaFreeVar(v498);
        v406 = __vbaVarNeg(out, v624);
        v386 = __vbaVarMul(value, v606, v606);
        v60 = __vbaVarMul(v498, v624, v624);
        v61 = __vbaVarAdd(v497, v60, v386);
        v62 = __vbaVarDiv(v496, v61, v406);
        __vbaVarMove(v616, v62);
        __vbaFreeVar(v497);
        v407 = __vbaVarMul(value, v595, v595);
        v63 = __vbaVarMul(v498, v616, v616);
        v64 = __vbaVarAdd(v497, v63, v407);
        v65 = __vbaR8Var(v64);
        LODWORD(v487) = 2;
        p2[0] = 2;
        left[0] = 5;
        v489 = sqrt(v65);
        v66 = __vbaVarAdd(v496, v595, left);
        v67 = __vbaVarDiv(v495, p2, v66);
        v68 = __vbaR8Var(v67);
        p3[0] = 5;
        v485 = sqrt(v68);
        v69 = __vbaVarMul(out, &unk_1187024, &unk_1187044);
        v70 = __vbaVarMul(v494, p3, v69);
        __vbaVarMove((void *)(dword_1187C30 + v478), v70);
        __vbaFreeVarList(2, v497, v496);
        v71 = __vbaR8Var(v616);
        LOWORD(v489) = __vbaR8Sgn(v71);
        left[0] = 2;
        v408 = __vbaVarMul(v497, v595, v595);
        v72 = __vbaVarMul(v496, v616, v616);
        v73 = __vbaVarAdd(v495, v72, v408);
        v74 = __vbaR8Var(v73);
        LODWORD(v485) = 2;
        p3[0] = 2;
        p2[0] = 5;
        v487 = sqrt(v74);
        v75 = __vbaVarSub(v494, v595, p2);
        v76 = __vbaVarDiv(v493, p3, v75);
        v77 = __vbaR8Var(v76);
        raw_slot_4[0] = 5;
        v483 = sqrt(v77);
        v78 = __vbaVarNeg(out, &unk_1187044);
        v79 = __vbaVarMul(value, &unk_1187024, v78);
        v80 = __vbaVarMul(v498, left, v79);
        v81 = __vbaVarMul(v492, raw_slot_4, v80);
        __vbaVarMove((void *)(dword_1187C4C + v478), v81);
        __vbaFreeVar(v495);
        v409 = __vbaVarMul(out, v615, v623);
        v82 = __vbaVarMul(value, v632, v642);
        v410 = __vbaVarAdd(v498, v82, v409);
        v387 = __vbaVarMul(v497, v615, v615);
        v83 = __vbaVarMul(v496, v632, v632);
        v84 = __vbaVarAdd(v495, v83, v387);
        v85 = __vbaVarDiv(v494, v84, v410);
        __vbaVarMove(v606, v85);
        __vbaFreeVarList(2, v498, v495);
        v411 = __vbaVarMul(out, v615, v642);
        v86 = __vbaVarMul(value, v632, v623);
        v412 = __vbaVarSub(v498, v86, v411);
        v388 = __vbaVarMul(v497, v615, v615);
        v87 = __vbaVarMul(v496, v632, v632);
        v88 = __vbaVarAdd(v495, v87, v388);
        v89 = __vbaVarDiv(v494, v88, v412);
        __vbaVarMove(v624, v89);
        __vbaFreeVar(v495);
        v413 = __vbaVarMul(out, v606, v606);
        v90 = __vbaVarMul(value, v624, v624);
        v91 = __vbaVarAdd(v498, v90, v413);
        v92 = __vbaR8Var(v91);
        LODWORD(v487) = 2;
        p2[0] = 2;
        left[0] = 5;
        v489 = sqrt(v92);
        v93 = __vbaVarAdd(v497, v606, left);
        v94 = __vbaVarDiv(v496, p2, v93);
        v95 = __vbaR8Var(v94);
        p3[0] = 5;
        v485 = sqrt(v95);
        v96 = __vbaVarMul(v495, p3, &unk_11874A8);
        __vbaVarMove((void *)(dword_11874C8 + v478), v96);
        __vbaFreeVarList(2, v498, v497);
        v97 = __vbaR8Var(v624);
        LOWORD(v489) = __vbaR8Sgn(v97);
        left[0] = 2;
        v414 = __vbaVarMul(v498, v606, v606);
        v98 = __vbaVarMul(v497, v624, v624);
        v99 = __vbaVarAdd(v496, v98, v414);
        v100 = __vbaR8Var(v99);
        LODWORD(v485) = 2;
        p3[0] = 2;
        p2[0] = 5;
        v487 = sqrt(v100);
        v101 = __vbaVarSub(v495, v606, p2);
        v102 = __vbaVarDiv(v494, p3, v101);
        v103 = __vbaR8Var(v102);
        raw_slot_4[0] = 5;
        v483 = sqrt(v103);
        v104 = __vbaVarNeg(out, &unk_11874A8);
        v105 = __vbaVarMul(value, left, v104);
        v106 = __vbaVarMul(v493, raw_slot_4, v105);
        __vbaVarMove((void *)(v478 + dword_11874E4), v106);
        __vbaFreeVar(v496);
        ++v592;
      }
    }
  }
  else
  {
    v8 = __vbaVarAdd;
  }
  v489 = __vbaPowerR8(10.0, -4.0);
  left[0] = 5;
  v107 = __vbaVarMul(out, left, (void *)(raw_slot_0 + 2808));
  __vbaVarMove(v567, v107);
  v489 = __vbaPowerR8(10.0, 99.0);
  left[0] = 5;
  __vbaVarMove(&unk_118783C, left);
  v489 = __vbaPowerR8(10.0, 99.0);
  left[0] = 5;
  __vbaVarMove(&unk_1187BC0, left);
  v501 = 1;
  out[0] = 2;
  raw_slot_5[0] = 16392;
  v481 = raw_slot_0 + 872;
  LODWORD(v483) = raw_slot_0 + 1388;
  raw_slot_4[0] = 16389;
  p3[0] = 16389;
  p2[0] = 16389;
  LODWORD(v485) = raw_slot_0 + 1268;
  LODWORD(v489) = raw_slot_0 + 816;
  LODWORD(v487) = raw_slot_0 + 1260;
  left[0] = 16387;
  sub_1165F30(
    raw_slot_0 + 1712,
    (unsigned int)left,
    (unsigned int)p2,
    (unsigned int)p3,
    (unsigned int)raw_slot_4,
    (unsigned int)raw_slot_5,
    (unsigned int)out);
  __vbaFreeVar(out);
  __vbaVarCopy(v622, &unk_118783C);
  __vbaVarCopy(v639, &unk_1187BC0);
  LODWORD(v489) = 0;
  left[0] = 32770;
  if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1712)) != 0 )
  {
    second = *(void **)(raw_slot_0 + 896);
    if ( __vbaStrCmp((void *)aCo, second) != 0 )
    {
      if ( __vbaStrCmp((void *)aEx, second) != 0 )
      {
        if ( __vbaStrCmp((void *)aPa, second) == 0 )
        {
          LODWORD(v485) = raw_slot_0 + 1412;
          LODWORD(v489) = raw_slot_0 + 1308;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1316;
          sub_10F58D0((unsigned int)left, (unsigned int)p2, (unsigned int)p3);
        }
        __vbaVarCopy(v521, &unk_118783C);
      }
      else
      {
        LODWORD(v485) = raw_slot_0 + 1412;
        LODWORD(v489) = raw_slot_0 + 1308;
        p3[0] = 16389;
        p2[0] = 16389;
        left[0] = 16389;
        LODWORD(v487) = raw_slot_0 + 1316;
        sub_10C6E10((unsigned int)left, (unsigned int)p2, (unsigned int)p3);
        __vbaVarCopy(v521, &unk_118783C);
      }
    }
    else
    {
      LODWORD(v485) = raw_slot_0 + 1412;
      LODWORD(v489) = raw_slot_0 + 1308;
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v487) = raw_slot_0 + 1316;
      sub_10C6A50((unsigned int)left, (unsigned int)p2, (unsigned int)p3);
      __vbaVarCopy(v521, &unk_118783C);
    }
  }
  else
  {
    v108 = *(_DWORD *)(raw_slot_0 + 3072);
    v474 = *(_DWORD *)raw_slot_1;
    __vbaVarCopy(&unk_118783C, (void *)(*(_DWORD *)(v108 + 12) + 16 * (v474 - *(_DWORD *)(v108 + 20))));
    __vbaVarCopy(
      &unk_1187BC0,
      (void *)(*(_DWORD *)(*(_DWORD *)(raw_slot_0 + 3084) + 12)
             + 16 * (v474 - *(_DWORD *)(*(_DWORD *)(raw_slot_0 + 3084) + 20))));
    if ( *(_WORD *)dword_11888B0 == 0 && *(_WORD *)(raw_slot_0 + 184) != 0 || *(_WORD *)(raw_slot_0 + 172) != 0 )
      sub_10D78C0(raw_slot_0 + 548, raw_slot_0 + 1696);
    __vbaVarCopy(v521, &unk_118783C);
    v501 = 4;
    out[0] = 2;
    raw_slot_5[0] = 16392;
    v481 = raw_slot_0 + 896;
    LODWORD(v483) = raw_slot_0 + 1412;
    raw_slot_4[0] = 16389;
    p3[0] = 16389;
    p2[0] = 16389;
    LODWORD(v485) = raw_slot_0 + 1316;
    LODWORD(v489) = raw_slot_0 + 816;
    LODWORD(v487) = raw_slot_0 + 1308;
    left[0] = 16387;
    sub_1165810(
      raw_slot_0 + 1712,
      (unsigned int)left,
      (unsigned int)p2,
      (unsigned int)p3,
      (unsigned int)raw_slot_4,
      (unsigned int)raw_slot_5,
      (unsigned int)out);
    __vbaFreeVar(out);
  }
  __vbaVarCopy(v533, &unk_118783C);
  __vbaVarCopy(v555, &unk_1187BC0);
  v489 = __vbaPowerR8(10.0, 99.0);
  left[0] = 5;
  __vbaVarMove(&unk_118783C, left);
  v489 = __vbaPowerR8(10.0, 99.0);
  left[0] = 5;
  __vbaVarMove(&unk_1187BC0, left);
  v109 = *(_WORD *)(dword_11888B0 + 10) == 0;
  LODWORD(v489) = aCo;
  if ( v109 )
  {
    left[0] = 32776;
    if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
    {
      LODWORD(v485) = raw_slot_0 + 1548;
      LODWORD(v489) = raw_slot_0 + 1460;
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v487) = raw_slot_0 + 1452;
      sub_10BFCD0((unsigned int)left, (unsigned int)p2, (unsigned int)p3);
    }
    else
    {
      LODWORD(v489) = aCy;
      left[0] = 32776;
      if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
      {
        p2[0] = 16389;
        left[0] = 16389;
        LODWORD(v489) = raw_slot_0 + 1460;
        LODWORD(v487) = raw_slot_0 + 1548;
        sub_10C01F0((unsigned int)left, (unsigned int)p2);
      }
      else
      {
        LODWORD(v489) = aEx;
        left[0] = 32776;
        if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
        {
          LODWORD(v485) = raw_slot_0 + 1548;
          LODWORD(v489) = raw_slot_0 + 1460;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1452;
          sub_10C0550((unsigned int)left, (unsigned int)p2, (unsigned int)p3);
        }
        else
        {
          LODWORD(v489) = aPa;
          left[0] = 32776;
          if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
          {
            p3[0] = 16389;
            p2[0] = 16389;
            left[0] = 16389;
            LODWORD(v485) = raw_slot_0 + 1548;
            LODWORD(v487) = raw_slot_0 + 1452;
            LODWORD(v489) = raw_slot_0 + 1460;
            sub_10F55E0((unsigned int)left, (unsigned int)p2, (unsigned int)p3);
          }
        }
      }
    }
  }
  else
  {
    left[0] = 32776;
    p2[0] = 32776;
    LODWORD(v487) = aCy;
    v415 = __vbaVarCmpEq(out, left, (void *)(raw_slot_0 + 1024));
    v110 = __vbaVarCmpEq(value, p2, (void *)(raw_slot_0 + 1024));
    v111 = __vbaVarOr(v498, v110, v415);
    if ( __vbaBoolVarNull(v111) != 0 )
    {
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v485) = raw_slot_0 + 1548;
      LODWORD(v487) = raw_slot_0 + 1452;
      LODWORD(v489) = raw_slot_0 + 1460;
      v501 = 5;
      out[0] = 2;
      sub_1114A80(left, p2, p3, out);
      __vbaFreeVar(out);
    }
    else
    {
      LODWORD(v489) = aEx;
      left[0] = 32776;
      if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
      {
        v501 = 5;
        out[0] = 2;
        LODWORD(v485) = raw_slot_0 + 1548;
        LODWORD(v489) = raw_slot_0 + 1460;
        p3[0] = 16389;
        p2[0] = 16389;
        left[0] = 16389;
        LODWORD(v487) = raw_slot_0 + 1452;
        sub_1114F20(left, p2, p3, out);
        __vbaFreeVar(out);
      }
      else
      {
        LODWORD(v489) = aPa;
        left[0] = 32776;
        if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
        {
          v501 = 5;
          out[0] = 2;
          LODWORD(v485) = raw_slot_0 + 1548;
          LODWORD(v489) = raw_slot_0 + 1460;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1452;
          sub_11153C0(left, p2, p3, out);
          __vbaFreeVar(out);
        }
      }
    }
  }
  __vbaVarCopy(v511, &unk_118783C);
  __vbaVarCopy(v527, &unk_1187BC0);
  if ( *(_WORD *)(dword_11888B0 + 14) != 0 )
  {
    LODWORD(v489) = aCo;
    left[0] = 32776;
    if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
    {
      v501 = 7;
      out[0] = 2;
      LODWORD(v485) = raw_slot_0 + 1564;
      LODWORD(v489) = raw_slot_0 + 1484;
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v487) = raw_slot_0 + 1492;
      sub_110F950(left, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, out);
      __vbaFreeVar(out);
    }
    else
    {
      LODWORD(v489) = aCy;
      left[0] = 32776;
      if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
      {
        p2[0] = 16389;
        left[0] = 16389;
        LODWORD(v489) = raw_slot_0 + 1492;
        LODWORD(v487) = raw_slot_0 + 1564;
        v501 = 7;
        out[0] = 2;
        sub_1110EA0(left, p2, p4, p5, p6, p7, p8, p9, p10, p11, out);
        __vbaFreeVar(out);
      }
      else
      {
        LODWORD(v489) = aEx;
        left[0] = 32776;
        if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
        {
          v501 = 7;
          out[0] = 2;
          LODWORD(v485) = raw_slot_0 + 1564;
          LODWORD(v489) = raw_slot_0 + 1484;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1492;
          sub_11116A0(left, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, out);
          __vbaFreeVar(out);
        }
        else
        {
          LODWORD(v489) = aPa;
          left[0] = 32776;
          if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
          {
            p3[0] = 16389;
            p2[0] = 16389;
            left[0] = 16389;
            LODWORD(v485) = raw_slot_0 + 1564;
            LODWORD(v487) = raw_slot_0 + 1492;
            LODWORD(v489) = raw_slot_0 + 1484;
            v501 = 7;
            out[0] = 2;
            sub_1112B30(left, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, out);
            __vbaFreeVar(out);
          }
        }
      }
    }
  }
  else
  {
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(p5, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(p6, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(p8, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(p11, left);
    LODWORD(v489) = aCo;
    left[0] = 32776;
    if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
    {
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v485) = raw_slot_0 + 1564;
      LODWORD(v487) = raw_slot_0 + 1492;
      LODWORD(v489) = raw_slot_0 + 1484;
      sub_10C9C40(
        (unsigned int)left,
        (unsigned int)p2,
        (unsigned int)p3,
        (unsigned int)p4,
        (unsigned int)p7,
        (unsigned int)p9,
        (unsigned int)p10);
    }
    else
    {
      LODWORD(v489) = aCy;
      left[0] = 32776;
      if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
      {
        LODWORD(v487) = raw_slot_0 + 1564;
        LODWORD(v489) = raw_slot_0 + 1492;
        p2[0] = 16389;
        left[0] = 16389;
        sub_10CA1E0(
          (unsigned int)left,
          (unsigned int)p2,
          (unsigned int)p4,
          (unsigned int)p7,
          (unsigned int)p9,
          (unsigned int)p10);
      }
      else
      {
        LODWORD(v489) = aEx;
        left[0] = 32776;
        if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
        {
          LODWORD(v485) = raw_slot_0 + 1564;
          LODWORD(v489) = raw_slot_0 + 1484;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1492;
          sub_10CA3B0(
            (unsigned int)left,
            (unsigned int)p2,
            (unsigned int)p3,
            (unsigned int)p4,
            (unsigned int)p7,
            (unsigned int)p9,
            (unsigned int)p10);
        }
        else
        {
          LODWORD(v489) = aPa;
          left[0] = 32776;
          if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1056)) != 0 )
          {
            LODWORD(v485) = raw_slot_0 + 1564;
            LODWORD(v489) = raw_slot_0 + 1484;
            p3[0] = 16389;
            p2[0] = 16389;
            left[0] = 16389;
            LODWORD(v487) = raw_slot_0 + 1492;
            sub_10F67F0(
              (unsigned int)left,
              (unsigned int)p2,
              (unsigned int)p3,
              (unsigned int)p4,
              (unsigned int)p7,
              (unsigned int)p9,
              (unsigned int)p10);
          }
        }
      }
    }
  }
  raw_slot_4[0] = 16392;
  v501 = 2;
  out[0] = 2;
  LODWORD(v485) = raw_slot_0 + 1396;
  LODWORD(v483) = raw_slot_0 + 880;
  LODWORD(v489) = raw_slot_0 + 1276;
  p3[0] = 16389;
  p2[0] = 16389;
  left[0] = 16389;
  LODWORD(v487) = raw_slot_0 + 1284;
  sub_1164AF0(
    (unsigned int)left,
    (unsigned int)p2,
    (unsigned int)p3,
    (unsigned int)raw_slot_4,
    (unsigned int)v551,
    (unsigned int)v645,
    (unsigned int)raw_slot_6,
    (unsigned int)raw_slot_7,
    (unsigned int)raw_slot_8,
    (unsigned int)raw_slot_9,
    (unsigned int)raw_slot_10,
    (unsigned int)raw_slot_11,
    (unsigned int)out);
  __vbaFreeVar(out);
  v501 = 3;
  out[0] = 2;
  raw_slot_4[0] = 16392;
  LODWORD(v485) = raw_slot_0 + 1404;
  LODWORD(v483) = raw_slot_0 + 888;
  LODWORD(v489) = raw_slot_0 + 1292;
  p3[0] = 16389;
  p2[0] = 16389;
  left[0] = 16389;
  LODWORD(v487) = raw_slot_0 + 1300;
  sub_1164AF0(
    (unsigned int)left,
    (unsigned int)p2,
    (unsigned int)p3,
    (unsigned int)raw_slot_4,
    (unsigned int)v542,
    (unsigned int)v635,
    (unsigned int)v570,
    (unsigned int)v505,
    (unsigned int)raw_slot_12,
    (unsigned int)raw_slot_13,
    (unsigned int)raw_slot_14,
    (unsigned int)raw_slot_15,
    (unsigned int)out);
  __vbaFreeVar(out);
  sub_11644C0(
    (unsigned int)v551,
    (unsigned int)v645,
    (unsigned int)raw_slot_6,
    (unsigned int)raw_slot_7,
    (unsigned int)raw_slot_8,
    (unsigned int)raw_slot_9,
    (unsigned int)raw_slot_10,
    (unsigned int)raw_slot_11,
    (unsigned int)v542,
    (unsigned int)v635,
    (unsigned int)v570,
    (unsigned int)v505,
    (unsigned int)raw_slot_12,
    (unsigned int)raw_slot_13,
    (unsigned int)raw_slot_14,
    (unsigned int)raw_slot_15,
    (unsigned int)raw_slot_16,
    (unsigned int)raw_slot_17,
    (unsigned int)raw_slot_18,
    (unsigned int)raw_slot_19,
    (unsigned int)raw_slot_20,
    (unsigned int)raw_slot_21,
    (unsigned int)raw_slot_22,
    (unsigned int)raw_slot_23);
  if ( *(_WORD *)(dword_11888B0 + 12) != 0 )
  {
    LODWORD(v489) = aCo;
    left[0] = 32776;
    if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
    {
      v501 = 6;
      out[0] = 2;
      LODWORD(v485) = raw_slot_0 + 1556;
      LODWORD(v489) = raw_slot_0 + 1476;
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v487) = raw_slot_0 + 1468;
      sub_110F950(left, p2, p3, raw_slot_3, v609, v504, v523, v610, v627, v524, v539, out);
      __vbaFreeVar(out);
    }
    else
    {
      LODWORD(v489) = aCy;
      left[0] = 32776;
      if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
      {
        p2[0] = 16389;
        left[0] = 16389;
        LODWORD(v489) = raw_slot_0 + 1476;
        LODWORD(v487) = raw_slot_0 + 1556;
        v501 = 6;
        out[0] = 2;
        sub_1110EA0(left, p2, raw_slot_3, v609, v504, v523, v610, v627, v524, v539, out);
        __vbaFreeVar(out);
      }
      else
      {
        LODWORD(v489) = aEx;
        left[0] = 32776;
        if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
        {
          v501 = 6;
          out[0] = 2;
          LODWORD(v485) = raw_slot_0 + 1556;
          LODWORD(v489) = raw_slot_0 + 1476;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1468;
          sub_11116A0(left, p2, p3, raw_slot_3, v609, v504, v523, v610, v627, v524, v539, out);
          __vbaFreeVar(out);
        }
        else
        {
          LODWORD(v489) = aPa;
          left[0] = 32776;
          if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
          {
            p3[0] = 16389;
            p2[0] = 16389;
            left[0] = 16389;
            LODWORD(v485) = raw_slot_0 + 1556;
            LODWORD(v487) = raw_slot_0 + 1468;
            LODWORD(v489) = raw_slot_0 + 1476;
            v501 = 6;
            out[0] = 2;
            sub_1112B30(left, p2, p3, raw_slot_3, v609, v504, v523, v610, v627, v524, v539, out);
            __vbaFreeVar(out);
          }
        }
      }
    }
  }
  else
  {
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v609, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v504, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v610, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v539, left);
    LODWORD(v489) = aCo;
    left[0] = 32776;
    if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
    {
      p3[0] = 16389;
      p2[0] = 16389;
      left[0] = 16389;
      LODWORD(v485) = raw_slot_0 + 1556;
      LODWORD(v487) = raw_slot_0 + 1468;
      LODWORD(v489) = raw_slot_0 + 1476;
      sub_10C9C40(
        (unsigned int)left,
        (unsigned int)p2,
        (unsigned int)p3,
        (unsigned int)raw_slot_3,
        (unsigned int)v523,
        (unsigned int)v627,
        (unsigned int)v524);
    }
    else
    {
      LODWORD(v489) = aCy;
      left[0] = 32776;
      if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
      {
        LODWORD(v487) = raw_slot_0 + 1556;
        LODWORD(v489) = raw_slot_0 + 1476;
        p2[0] = 16389;
        left[0] = 16389;
        sub_10CA1E0(
          (unsigned int)left,
          (unsigned int)p2,
          (unsigned int)raw_slot_3,
          (unsigned int)v523,
          (unsigned int)v627,
          (unsigned int)v524);
      }
      else
      {
        LODWORD(v489) = aEx;
        left[0] = 32776;
        if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
        {
          LODWORD(v485) = raw_slot_0 + 1556;
          LODWORD(v489) = raw_slot_0 + 1476;
          p3[0] = 16389;
          p2[0] = 16389;
          left[0] = 16389;
          LODWORD(v487) = raw_slot_0 + 1468;
          sub_10CA3B0(
            (unsigned int)left,
            (unsigned int)p2,
            (unsigned int)p3,
            (unsigned int)raw_slot_3,
            (unsigned int)v523,
            (unsigned int)v627,
            (unsigned int)v524);
        }
        else
        {
          LODWORD(v489) = aPa;
          left[0] = 32776;
          if ( __vbaVarTstEq(left, (void *)(raw_slot_0 + 1024)) != 0 )
          {
            LODWORD(v485) = raw_slot_0 + 1556;
            LODWORD(v489) = raw_slot_0 + 1476;
            p3[0] = 16389;
            p2[0] = 16389;
            left[0] = 16389;
            LODWORD(v487) = raw_slot_0 + 1468;
            sub_10F67F0(
              (unsigned int)left,
              (unsigned int)p2,
              (unsigned int)p3,
              (unsigned int)raw_slot_3,
              (unsigned int)v523,
              (unsigned int)v627,
              (unsigned int)v524);
          }
        }
      }
    }
  }
  __vbaVarCopy(v641, p10);
  __vbaVarCopy(source, p11);
  __vbaVarCopy(v631, v622);
  __vbaVarCopy(v503, v639);
  sub_11344A0(out, v641, source, v631, v503);
  v112 = __vbaVarSub(value, out, p8);
  __vbaVarMove(v636, v112);
  __vbaFreeVar(out);
  sub_1134720(out, v641, source, v631, v503);
  v113 = __vbaVarSub(value, out, p9);
  __vbaVarMove(v580, v113);
  __vbaFreeVar(out);
  __vbaVarCopy(v641, p6);
  __vbaVarCopy(source, p7);
  __vbaVarCopy(v631, v622);
  __vbaVarCopy(v503, v639);
  sub_11344A0(out, v641, source, v631, v503);
  v114 = __vbaVarSub(value, out, p4);
  __vbaVarMove(v589, v114);
  __vbaFreeVar(out);
  sub_1134720(out, v641, source, v631, v503);
  v115 = __vbaVarSub(value, out, p5);
  __vbaVarMove(v532, v115);
  __vbaFreeVar(out);
  __vbaVarCopy(v641, raw_slot_22);
  __vbaVarCopy(source, raw_slot_23);
  __vbaVarCopy(v631, v533);
  __vbaVarCopy(v503, v555);
  sub_11344A0(out, v641, source, v631, v503);
  v116 = __vbaVarSub(value, out, raw_slot_20);
  __vbaVarMove(v543, v116);
  __vbaFreeVar(out);
  sub_1134720(out, v641, source, v631, v503);
  v117 = __vbaVarSub(value, out, raw_slot_21);
  __vbaVarMove(v637, v117);
  __vbaFreeVar(out);
  __vbaVarCopy(v641, raw_slot_18);
  __vbaVarCopy(source, raw_slot_19);
  __vbaVarCopy(v631, v533);
  __vbaVarCopy(v503, v555);
  sub_11344A0(out, v641, source, v631, v503);
  v118 = __vbaVarSub(value, out, raw_slot_16);
  __vbaVarMove(v646, v118);
  __vbaFreeVar(out);
  sub_1134720(out, v641, source, v631, v503);
  v119 = __vbaVarSub(value, out, raw_slot_17);
  __vbaVarMove(v590, v119);
  __vbaFreeVar(out);
  sub_1134280(out, raw_slot_22, raw_slot_23, v524, v539);
  __vbaVarMove(v641, out);
  sub_1134390(out, raw_slot_22, raw_slot_23, v524, v539);
  __vbaVarMove(source, out);
  sub_1134280(out, v504, v523, v543, v637);
  __vbaVarMove(v631, out);
  sub_1134390(out, v504, v523, v543, v637);
  __vbaVarMove(v503, out);
  v120 = v8(out, v631, v641);
  __vbaVarMove(v600, v120);
  v121 = v8(out, v503, source);
  __vbaVarMove(v544, v121);
  sub_1134280(out, v524, v539, raw_slot_18, raw_slot_19);
  __vbaVarMove(v641, out);
  sub_1134390(out, v524, v539, raw_slot_18, raw_slot_19);
  __vbaVarMove(source, out);
  sub_1134280(out, v504, v523, v646, v590);
  __vbaVarMove(v631, out);
  sub_1134390(out, v504, v523, v646, v590);
  __vbaVarMove(v503, out);
  v122 = v8(out, v631, v641);
  __vbaVarMove(v552, v122);
  v123 = v8(out, v503, source);
  __vbaVarMove(v647, v123);
  sub_1134280(out, p10, p11, v600, v544);
  __vbaVarMove(v641, out);
  sub_1134390(out, p10, p11, v600, v544);
  __vbaVarMove(source, out);
  sub_1134280(out, v636, v580, v552, v647);
  __vbaVarMove(v631, out);
  sub_1134390(out, v636, v580, v552, v647);
  __vbaVarMove(v503, out);
  v124 = v8(out, v631, v641);
  __vbaVarMove(v506, v124);
  v125 = v8(out, v503, source);
  __vbaVarMove(v601, v125);
  sub_1134280(out, p6, p7, v600, v544);
  __vbaVarMove(v641, out);
  sub_1134390(out, p6, p7, v600, v544);
  __vbaVarMove(source, out);
  sub_1134280(out, v589, v532, v552, v647);
  __vbaVarMove(v631, out);
  sub_1134390(out, v589, v532, v552, v647);
  __vbaVarMove(v503, out);
  v126 = v8(out, v631, v641);
  __vbaVarMove(v611, v126);
  v127 = v8(out, v503, source);
  __vbaVarMove(v553, v127);
  sub_1134280(out, raw_slot_22, raw_slot_23, v610, v627);
  __vbaVarMove(v641, out);
  sub_1134390(out, raw_slot_22, raw_slot_23, v610, v627);
  __vbaVarMove(source, out);
  sub_1134280(out, raw_slot_3, v609, v543, v637);
  __vbaVarMove(v631, out);
  sub_1134390(out, raw_slot_3, v609, v543, v637);
  __vbaVarMove(v503, out);
  v128 = v8(out, v631, v641);
  __vbaVarMove(v560, v128);
  v129 = v8(out, v503, source);
  __vbaVarMove(v508, v129);
  sub_1134280(out, raw_slot_18, raw_slot_19, v610, v627);
  __vbaVarMove(v641, out);
  sub_1134390(out, raw_slot_18, raw_slot_19, v610, v627);
  __vbaVarMove(source, out);
  sub_1134280(out, raw_slot_3, v609, v646, v590);
  __vbaVarMove(v631, out);
  sub_1134390(out, raw_slot_3, v609, v646, v590);
  __vbaVarMove(v503, out);
  v130 = v8(out, v631, v641);
  __vbaVarMove(v507, v130);
  v131 = v8(out, v503, source);
  __vbaVarMove(v602, v131);
  sub_1134280(out, p10, p11, v560, v508);
  __vbaVarMove(v641, out);
  sub_1134390(out, p10, p11, v560, v508);
  __vbaVarMove(source, out);
  sub_1134280(out, v636, v580, v507, v602);
  __vbaVarMove(v631, out);
  sub_1134390(out, v636, v580, v507, v602);
  __vbaVarMove(v503, out);
  v132 = v8(out, v631, v641);
  __vbaVarMove(v612, v132);
  v133 = v8(out, v503, source);
  __vbaVarMove(v554, v133);
  sub_1134280(out, p6, p7, v560, v508);
  __vbaVarMove(v641, out);
  sub_1134390(out, p6, p7, v560, v508);
  __vbaVarMove(source, out);
  sub_1134280(out, v589, v532, v507, v602);
  __vbaVarMove(v631, out);
  sub_1134390(out, v589, v532, v507, v602);
  __vbaVarMove(v503, out);
  v134 = v8(out, v631, v641);
  __vbaVarMove(v561, v134);
  v135 = v8(out, v503, source);
  __vbaVarMove(v509, v135);
  sub_1134280(out, p10, p11, raw_slot_22, raw_slot_23);
  __vbaVarMove(v641, out);
  sub_1134390(out, p10, p11, raw_slot_22, raw_slot_23);
  __vbaVarMove(source, out);
  sub_1134280(out, raw_slot_18, raw_slot_19, v636, v580);
  __vbaVarMove(v631, out);
  sub_1134390(out, raw_slot_18, raw_slot_19, v636, v580);
  __vbaVarMove(v503, out);
  v136 = v8(out, v631, v641);
  __vbaVarMove(v518, v136);
  v137 = v8(out, v503, source);
  __vbaVarMove(v613, v137);
  sub_1134280(out, raw_slot_22, raw_slot_23, p6, p7);
  __vbaVarMove(v641, out);
  sub_1134390(out, raw_slot_22, raw_slot_23, p6, p7);
  __vbaVarMove(source, out);
  sub_1134280(out, raw_slot_18, raw_slot_19, v589, v532);
  __vbaVarMove(v631, out);
  sub_1134390(out, raw_slot_18, raw_slot_19, v589, v532);
  __vbaVarMove(v503, out);
  v138 = v8(out, v631, v641);
  __vbaVarMove(v621, v138);
  v139 = v8(out, v503, source);
  __vbaVarMove(v562, v139);
  sub_11344A0(out, v611, v553, v511, v527);
  __vbaVarMove(v641, out);
  sub_1134720(out, v611, v553, v511, v527);
  __vbaVarMove(source, out);
  LODWORD(v489) = 1;
  left[0] = 2;
  v140 = __vbaVarSub(out, v641, v561);
  v141 = __vbaVarSub(value, left, v140);
  __vbaVarMove(v631, v141);
  LODWORD(v489) = 0;
  left[0] = 2;
  v142 = __vbaVarSub(out, source, v509);
  v143 = __vbaVarSub(value, left, v142);
  __vbaVarMove(v503, v143);
  sub_11344A0(out, v506, v601, v511, v527);
  __vbaVarMove(v623, out);
  sub_1134720(out, v506, v601, v511, v527);
  __vbaVarMove(v642, out);
  v144 = __vbaVarSub(out, v612, v623);
  __vbaVarMove(v615, v144);
  v145 = __vbaVarSub(out, v554, v642);
  __vbaVarMove(v632, v145);
  sub_11344A0(out, v631, v503, v615, v632);
  __vbaVarMove(v638, out);
  sub_1134720(out, v631, v503, v615, v632);
  __vbaVarMove(v582, out);
  v146 = __vbaVarNeg(value, v582);
  __vbaVarMove(v497, v146);
  v147 = __vbaVarNeg(out, v638);
  __vbaVarMove(v498, v147);
  sub_1134280(v496, v498, v497, v506, v601);
  __vbaVarMove(v641, v496);
  __vbaFreeVarList(2, v498, v497);
  v148 = __vbaVarNeg(value, v582);
  __vbaVarMove(v497, v148);
  v149 = __vbaVarNeg(out, v638);
  __vbaVarMove(v498, v149);
  sub_1134390(v496, v498, v497, v506, v601);
  __vbaVarMove(source, v496);
  __vbaFreeVarList(2, v498, v497);
  v150 = __vbaVarSub(out, v611, v641);
  __vbaVarMove(v510, v150);
  v151 = __vbaVarSub(out, v553, source);
  __vbaVarMove(v603, v151);
  v489 = __vbaPowerR8(10.0, 5.0);
  left[0] = 5;
  v152 = __vbaVarMul(out, left, v638);
  __vbaVarMove(v581, v152);
  v489 = __vbaPowerR8(10.0, 5.0);
  left[0] = 5;
  v153 = __vbaVarMul(out, left, v582);
  __vbaVarMove(v563, v153);
  v489 = __vbaPowerR8(10.0, 5.0);
  left[0] = 5;
  v154 = __vbaVarMul(out, left, v510);
  __vbaVarMove(v526, v154);
  v489 = __vbaPowerR8(10.0, 5.0);
  left[0] = 5;
  v155 = __vbaVarMul(out, left, v603);
  __vbaVarMove(v512, v155);
  LODWORD(v489) = 2;
  left[0] = 2;
  if ( word_118862E != 0 )
  {
    p3[0] = 2;
    LODWORD(v487) = 2;
    p2[0] = 2;
    LODWORD(v485) = 1;
    v416 = __vbaVarPow(out, left, v567);
    v156 = v8(value, v526, v581);
    v157 = __vbaVarMul(v498, v156, v416);
    v417 = v8(v497, (void *)(raw_slot_0 + 3024), v157);
    v158 = __vbaVarPow(v496, p2, (void *)(raw_slot_0 + 1904));
    v159 = __vbaVarDiv(v495, (void *)(raw_slot_0 + 3040), v158);
    v160 = v8(v494, (void *)(raw_slot_0 + 3040), v159);
    v161 = __vbaVarMul(v493, v160, &unk_1187ADC);
    v162 = __vbaVarDiv(v492, v161, p3);
    v163 = v8(v491, v162, v417);
    __vbaVarMove(v546, v163);
    __vbaFreeVarList(3, value, v494, v497);
    LODWORD(v489) = 2;
    left[0] = 2;
    p3[0] = 2;
    LODWORD(v487) = 2;
    p2[0] = 2;
    LODWORD(v485) = 1;
    v418 = __vbaVarPow(out, left, v567);
    v164 = v8(value, v512, v563);
    v419 = __vbaVarMul(v498, v164, v418);
    v165 = __vbaVarMul(v497, (void *)(raw_slot_0 + 2312), &unk_1187ADC);
    v420 = v8(v496, v165, v419);
    v166 = __vbaVarPow(v495, p2, (void *)(raw_slot_0 + 3040));
    v167 = __vbaVarDiv(v494, (void *)(raw_slot_0 + 1904), v166);
    v168 = v8(v493, v167, (void *)(raw_slot_0 + 1904));
    v169 = __vbaVarMul(v492, v168, &unk_1187ADC);
    v170 = __vbaVarDiv(v491, v169, p3);
    v171 = __vbaVarSub(v490, v170, v420);
    __vbaVarMove(v640, v171);
    __vbaFreeVarList(3, value, v493, v496);
  }
  else
  {
    v421 = __vbaVarPow(out, left, v567);
    v172 = v8(value, v526, v581);
    v173 = __vbaVarMul(v498, v172, v421);
    v174 = v8(v497, (void *)(raw_slot_0 + 2760), v173);
    __vbaVarMove(v546, v174);
    __vbaFreeVar(value);
    LODWORD(v489) = 2;
    left[0] = 2;
    p2[0] = 2;
    LODWORD(v487) = 1;
    v422 = __vbaVarPow(out, left, v567);
    v175 = v8(value, v512, v563);
    v423 = __vbaVarMul(v498, v175, v422);
    v176 = __vbaVarMul(v497, (void *)(raw_slot_0 + 2312), &unk_1187ADC);
    v424 = v8(v496, v176, v423);
    v177 = __vbaVarMul(v495, (void *)(raw_slot_0 + 1904), &unk_1187ADC);
    v178 = __vbaVarDiv(v494, v177, p2);
    v179 = __vbaVarSub(v493, v178, v424);
    __vbaVarMove(v640, v179);
    __vbaFreeVarList(2, value, v496);
  }
  LODWORD(v489) = 2;
  left[0] = 2;
  v180 = __vbaVarPow(out, left, v573);
  v425 = __vbaVarMul(value, v546, v180);
  v389 = __vbaVarMul(v498, v546, v546);
  v181 = __vbaVarMul(v497, v640, v640);
  v182 = v8(v496, v181, v389);
  v183 = __vbaVarDiv(v495, v182, v425);
  __vbaVarMove(v565, v183);
  __vbaFreeVar(v496);
  LODWORD(v489) = 2;
  left[0] = 2;
  v426 = __vbaVarPow(out, left, v573);
  v184 = __vbaVarNeg(value, v640);
  v427 = __vbaVarMul(v498, v184, v426);
  v390 = __vbaVarMul(v497, v546, v546);
  v185 = __vbaVarMul(v496, v640, v640);
  v186 = v8(v495, v185, v390);
  v187 = __vbaVarDiv(v494, v186, v427);
  __vbaVarMove(v547, v187);
  __vbaFreeVar(v495);
  if ( word_118862C != 0 )
  {
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v641, left);
    LODWORD(v489) = -1;
    left[0] = 2;
    v188 = __vbaVarMul(out, (void *)(raw_slot_0 + 2976), &unk_1187ADC);
    v189 = __vbaVarDiv(value, v188, left);
    __vbaVarMove(source, v189);
    LODWORD(v489) = 1;
    left[0] = 2;
    v190 = __vbaVarDiv(out, (void *)(raw_slot_0 + 3008), left);
    __vbaVarMove(v631, v190);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v503, left);
    LODWORD(v489) = 1;
    left[0] = 2;
    __vbaVarMove(v623, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v642, left);
    LODWORD(v489) = 2;
    left[0] = 2;
    v191 = __vbaVarDiv(out, left, &unk_1187ADC);
    v192 = __vbaR8Var(v191);
    p2[0] = 5;
    v487 = sqrt(v192);
    v193 = __vbaVarMul(value, (void *)(raw_slot_0 + 2992), p2);
    __vbaVarMove(v615, v193);
    LODWORD(v489) = 2;
    left[0] = 2;
    v194 = __vbaVarDiv(out, left, &unk_1187ADC);
    v195 = __vbaR8Var(v194);
    p2[0] = 5;
    v487 = sqrt(v195);
    v196 = __vbaVarMul(value, (void *)(raw_slot_0 + 2992), p2);
    __vbaVarMove(v632, v196);
    v428 = __vbaVarMul(out, v615, v623);
    v197 = __vbaVarMul(value, v632, v642);
    v429 = v8(v498, v197, v428);
    v391 = __vbaVarMul(v497, v615, v615);
    v198 = __vbaVarMul(v496, v632, v632);
    v199 = v8(v495, v198, v391);
    v200 = __vbaVarDiv(v494, v199, v429);
    __vbaVarMove(v606, v200);
    __vbaFreeVarList(2, v498, v495);
    v430 = __vbaVarMul(out, v615, v642);
    v201 = __vbaVarMul(value, v632, v623);
    v431 = __vbaVarSub(v498, v201, v430);
    v392 = __vbaVarMul(v497, v615, v615);
    v202 = __vbaVarMul(v496, v632, v632);
    v203 = v8(v495, v202, v392);
    v204 = __vbaVarDiv(v494, v203, v431);
    __vbaVarMove(v624, v204);
    __vbaFreeVar(v495);
    v205 = v8(out, v631, v641);
    v206 = v8(value, v606, v205);
    __vbaVarMove(v595, v206);
    __vbaFreeVar(out);
    v207 = v8(out, v503, source);
    v208 = v8(value, v624, v207);
    __vbaVarMove(v616, v208);
    __vbaFreeVar(out);
    LODWORD(v489) = 1;
    left[0] = 2;
    __vbaVarMove(v641, left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(source, left);
    __vbaVarCopy(v631, v595);
    __vbaVarCopy(v503, v616);
    v432 = __vbaVarMul(out, v631, v641);
    v209 = __vbaVarMul(value, v503, source);
    v433 = v8(v498, v209, v432);
    v393 = __vbaVarMul(v497, v631, v631);
    v210 = __vbaVarMul(v496, v503, v503);
    v211 = v8(v495, v210, v393);
    v212 = __vbaVarDiv(v494, v211, v433);
    __vbaVarMove(v556, v212);
    __vbaFreeVarList(2, v498, v495);
    v434 = __vbaVarMul(out, v631, source);
    v213 = __vbaVarMul(value, v503, v641);
    v435 = __vbaVarSub(v498, v213, v434);
    v394 = __vbaVarMul(v497, v631, v631);
    v214 = __vbaVarMul(v496, v503, v503);
    v215 = v8(v495, v214, v394);
    v216 = __vbaVarDiv(v494, v215, v435);
    __vbaVarMove(v502, v216);
    __vbaFreeVar(v495);
    v217 = v8(out, v556, (void *)(raw_slot_0 + 2944));
    v218 = v8(value, v565, v217);
    __vbaVarMove(v593, v218);
    __vbaFreeVar(out);
    v219 = __vbaVarMul(out, (void *)(raw_slot_0 + 2960), &unk_1187ADC);
    v220 = v8(value, v502, v219);
    v221 = v8(v498, v547, v220);
    __vbaVarMove(raw_slot_2, v221);
    __vbaFreeVar(value);
  }
  else
  {
    v222 = v8(out, v565, (void *)(raw_slot_0 + 2680));
    __vbaVarMove(v593, v222);
    v223 = __vbaVarMul(out, (void *)(raw_slot_0 + 2264), &unk_1187ADC);
    v224 = v8(value, v547, v223);
    __vbaVarMove(raw_slot_2, v224);
  }
  LODWORD(v489) = 2;
  left[0] = 2;
  LODWORD(v487) = 2;
  p2[0] = 2;
  v436 = __vbaVarPow(out, left, v593);
  v225 = __vbaVarPow(value, p2, raw_slot_2);
  v226 = v8(v498, v225, v436);
  v227 = __vbaR8Var(v226);
  p3[0] = 5;
  v485 = sqrt(v227);
  __vbaVarMove(&unk_1187C00, p3);
  __vbaFreeVar(v498);
  sub_10EE450((unsigned int)out, (unsigned int)v593, (unsigned int)raw_slot_2);
  v489 = base;
  left[0] = 5;
  LODWORD(v487) = 180;
  p2[0] = 2;
  v228 = __vbaVarDiv(value, left, out);
  v229 = __vbaVarMul(v498, p2, v228);
  __vbaVarMove(&unk_1187C10, v229);
  __vbaFreeVar(out);
  LODWORD(v489) = 2;
  left[0] = 2;
  LODWORD(v487) = 2;
  p2[0] = 2;
  v437 = __vbaVarPow(out, left, v565);
  v230 = __vbaVarPow(value, p2, v547);
  v231 = v8(v498, v230, v437);
  v232 = __vbaR8Var(v231);
  p3[0] = 5;
  v473 = (void *)(raw_slot_0 + 1008);
  v485 = sqrt(v232);
  __vbaVarMove((void *)(raw_slot_0 + 1008), p3);
  __vbaFreeVar(v498);
  if ( *(_WORD *)(raw_slot_0 + 480) != 0 )
  {
    word_1187290 = 0;
    v233 = *(_DWORD *)(raw_slot_0 + 320);
    LODWORD(v489) = *(_DWORD *)(raw_slot_0 + 312);
    left[0] = 3;
    p2[0] = 3;
    LODWORD(v487) = v233;
    v234 = __vbaVarMul(out, left, (void *)(raw_slot_0 + 2616));
    v235 = __vbaVarMul(value, p2, v234);
    v236 = __vbaVarMul(v498, (void *)(raw_slot_0 + 2360), v235);
    v237 = __vbaVarMul(v497, (void *)(raw_slot_0 + 2328), v236);
    __vbaVarMove(v574, v237);
    v238 = __vbaVarDiv(out, v593, v574);
    v239 = __vbaR8Var(v238);
    left[0] = 5;
    v489 = sqrt(v239);
    __vbaVarMove(v591, left);
    v240 = __vbaVarDiv(out, v546, v565);
    v241 = __vbaR8Var(v240);
    left[0] = 5;
    v489 = sqrt(v241);
    v242 = __vbaVarMul(value, left, v591);
    __vbaVarMove(&unk_1187AA8, v242);
    left[0] = 5;
    v489 = sqrt(2.0);
    v243 = __vbaVarMul(out, &unk_1187AA8, left);
    v244 = __vbaVarDiv(value, &unk_1187ADC, v243);
    __vbaVarMove(&unk_1187274, v244);
    v489 = __vbaPowerR8(10.0, -3.0);
    left[0] = 5;
    v245 = __vbaVarMul(out, left, (void *)(raw_slot_0 + 2912));
    v487 = __vbaR8ErrVar(v245);
    p2[0] = 32773;
    p3[0] = 32773;
    v485 = 99.90000000000001;
    v438 = __vbaVarCmpGt(value, p2, &unk_1187274);
    v246 = __vbaVarCmpLt(v498, p3, (void *)(raw_slot_0 + 2912));
    v247 = __vbaVarAnd(v497, v246, v438);
    if ( __vbaBoolVarNull(v247) != 0 )
    {
      word_1187290 = -1;
      v489 = __vbaPowerR8(10.0, -3.0);
      left[0] = 5;
      v248 = __vbaVarMul(out, left, (void *)(raw_slot_0 + 2912));
      __vbaVarMove(&unk_1187274, v248);
      left[0] = 5;
      v489 = sqrt(2.0);
      v249 = __vbaVarMul(out, &unk_1187ADC, &unk_1187274);
      v250 = __vbaVarDiv(value, left, v249);
      __vbaVarMove(&unk_1187AA8, v250);
    }
    v251 = __vbaVarMul(out, v567, &unk_1187AA8);
    __vbaVarMove(v604, v251);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v548, left);
    v252 = __vbaVarMul(out, v573, &unk_1187AA8);
    __vbaVarMove(v594, v252);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(v614, left);
    __vbaVarCopy(v641, v565);
    __vbaVarCopy(source, v547);
    v439 = __vbaVarMul(out, v641, v594);
    v253 = __vbaVarMul(value, source, v614);
    v440 = v8(v498, v253, v439);
    v395 = __vbaVarMul(v497, v641, v641);
    v254 = __vbaVarMul(v496, source, source);
    v255 = v8(v495, v254, v395);
    v256 = __vbaVarDiv(v494, v255, v440);
    __vbaVarMove(v566, v256);
    __vbaFreeVarList(2, v498, v495);
    v441 = __vbaVarMul(out, v641, v614);
    v257 = __vbaVarMul(value, source, v594);
    v442 = __vbaVarSub(v498, v257, v441);
    v396 = __vbaVarMul(v497, v641, v641);
    v258 = __vbaVarMul(v496, source, source);
    v259 = v8(v495, v258, v396);
    v260 = __vbaVarDiv(v494, v259, v442);
    __vbaVarMove(v583, v260);
    __vbaFreeVar(v495);
    v261 = v8(out, v593, (void *)(raw_slot_0 + 2696));
    __vbaVarMove(v641, v261);
    __vbaVarCopy(source, raw_slot_2);
    v443 = __vbaVarMul(out, v641, v566);
    v262 = __vbaVarMul(value, source, v583);
    v263 = __vbaVarSub(v498, v262, v443);
    __vbaVarMove(v572, v263);
    v444 = __vbaVarMul(out, v641, v583);
    v264 = __vbaVarMul(value, source, v566);
    v265 = v8(v498, v264, v444);
    v266 = v519;
  }
  else
  {
    v267 = *(_DWORD *)(raw_slot_0 + 176);
    if ( v267 <= 1 )
    {
      __vbaVarCopy(v572, (void *)(raw_slot_0 + 1920));
      LODWORD(v489) = 0;
      left[0] = 2;
      __vbaVarMove(v519, left);
      __vbaVarCopy(v641, (void *)(raw_slot_0 + 1920));
      LODWORD(v489) = 0;
      left[0] = 2;
      __vbaVarMove(source, left);
      v451 = (void *)(raw_slot_0 + 2696);
      if ( word_118862C != 0 )
      {
        v285 = v8(out, (void *)(raw_slot_0 + 2944), v451);
        v286 = v8(value, v556, v285);
        v287 = v8(v498, v565, v286);
        __vbaVarMove(v631, v287);
        __vbaFreeVarList(2, out, value);
        v288 = __vbaVarMul(out, (void *)(raw_slot_0 + 2960), &unk_1187ADC);
        v289 = v8(value, v502, v288);
        v290 = v8(v498, v547, v289);
        __vbaVarMove(v503, v290);
        __vbaFreeVar(value);
      }
      else
      {
        v291 = v8(out, (void *)(raw_slot_0 + 2680), v451);
        v292 = v8(value, v565, v291);
        __vbaVarMove(v631, v292);
        __vbaFreeVar(out);
        v293 = __vbaVarMul(out, (void *)(raw_slot_0 + 2264), &unk_1187ADC);
        v294 = v8(value, v547, v293);
        __vbaVarMove(v503, v294);
      }
      v452 = __vbaVarMul(out, v631, v641);
      v295 = __vbaVarMul(value, v503, source);
      v453 = v8(v498, v295, v452);
      v399 = __vbaVarMul(v497, v631, v631);
      v296 = __vbaVarMul(v496, v503, v503);
      v297 = v8(v495, v296, v399);
      v298 = __vbaVarDiv(v494, v297, v453);
      __vbaVarMove(v566, v298);
      __vbaFreeVarList(2, v498, v495);
      v454 = __vbaVarMul(out, v631, source);
      v299 = __vbaVarMul(value, v503, v641);
      v455 = __vbaVarSub(v498, v299, v454);
      v400 = __vbaVarMul(v497, v631, v631);
      v300 = __vbaVarMul(v496, v503, v503);
      v301 = v8(v495, v300, v400);
      v302 = __vbaVarDiv(v494, v301, v455);
      __vbaVarMove(v583, v302);
      __vbaFreeVar(v495);
      __vbaVarCopy(v641, v566);
      __vbaVarCopy(source, v583);
      __vbaVarCopy(v631, v565);
      __vbaVarCopy(v503, v547);
      v456 = __vbaVarMul(out, v631, v641);
      v303 = __vbaVarMul(value, v503, source);
      v304 = __vbaVarSub(v498, v303, v456);
      __vbaVarMove(v594, v304);
      v457 = __vbaVarMul(out, v631, source);
      v305 = __vbaVarMul(value, v503, v641);
      v306 = v8(v498, v305, v457);
      __vbaVarMove(v614, v306);
      v307 = __vbaVarMul(out, v594, v567);
      v308 = __vbaVarDiv(value, v573, v307);
      __vbaVarMove(v604, v308);
      v309 = __vbaVarMul(out, v614, v567);
      v310 = __vbaVarDiv(value, v573, v309);
      __vbaVarMove(v548, v310);
      LODWORD(v489) = 2;
      left[0] = 2;
      LODWORD(v487) = 2;
      p2[0] = 2;
      v458 = __vbaVarPow(out, left, v604);
      v311 = __vbaVarPow(value, p2, v548);
      v312 = v8(v498, v311, v458);
      v313 = __vbaR8Var(v312);
      p3[0] = 5;
      v485 = sqrt(v313);
      v314 = __vbaVarDiv(v497, v567, p3);
      __vbaVarMove(&unk_1187AA8, v314);
      __vbaFreeVar(v498);
      left[0] = 5;
      v489 = sqrt(2.0);
      v315 = __vbaVarMul(out, &unk_1187AA8, left);
      v265 = __vbaVarDiv(value, &unk_1187ADC, v315);
      v266 = (unsigned int *)&unk_1187274;
    }
    else
    {
      if ( v267 == 2 )
        __vbaVarCopy(&unk_1187AA8, (void *)(raw_slot_0 + 1920));
      if ( *(_DWORD *)(raw_slot_0 + 176) == 3 )
      {
        v268 = __vbaVarDiv(out, &unk_1187ADC, (void *)(raw_slot_0 + 1920));
        __vbaVarMove(&unk_1187AA8, v268);
      }
      left[0] = 5;
      v489 = sqrt(2.0);
      v269 = __vbaVarMul(out, &unk_1187AA8, left);
      v270 = __vbaVarDiv(value, &unk_1187ADC, v269);
      __vbaVarMove(&unk_1187274, v270);
      v271 = __vbaVarMul(out, v567, &unk_1187AA8);
      __vbaVarMove(v604, v271);
      LODWORD(v489) = 0;
      left[0] = 2;
      __vbaVarMove(v548, left);
      v272 = __vbaVarMul(out, v573, &unk_1187AA8);
      __vbaVarMove(v594, v272);
      LODWORD(v489) = 0;
      left[0] = 2;
      __vbaVarMove(v614, left);
      __vbaVarCopy(v641, v565);
      __vbaVarCopy(source, v547);
      v445 = __vbaVarMul(out, v641, v594);
      v273 = __vbaVarMul(value, source, v614);
      v446 = v8(v498, v273, v445);
      v397 = __vbaVarMul(v497, v641, v641);
      v274 = __vbaVarMul(v496, source, source);
      v275 = v8(v495, v274, v397);
      v276 = __vbaVarDiv(v494, v275, v446);
      __vbaVarMove(v566, v276);
      __vbaFreeVarList(2, v498, v495);
      v447 = __vbaVarMul(out, v641, v614);
      v277 = __vbaVarMul(value, source, v594);
      v448 = __vbaVarSub(v498, v277, v447);
      v398 = __vbaVarMul(v497, v641, v641);
      v278 = __vbaVarMul(v496, source, source);
      v279 = v8(v495, v278, v398);
      v280 = __vbaVarDiv(v494, v279, v448);
      __vbaVarMove(v583, v280);
      __vbaFreeVar(v495);
      v281 = v8(out, v593, (void *)(raw_slot_0 + 2696));
      __vbaVarMove(v641, v281);
      __vbaVarCopy(source, raw_slot_2);
      v449 = __vbaVarMul(out, v641, v566);
      v282 = __vbaVarMul(value, source, v583);
      v283 = __vbaVarSub(v498, v282, v449);
      __vbaVarMove(v572, v283);
      v450 = __vbaVarMul(out, v641, v583);
      v284 = __vbaVarMul(value, source, v566);
      v265 = v8(v498, v284, v450);
      v266 = v519;
    }
  }
  __vbaVarMove(v266, v265);
  LODWORD(v489) = 2;
  left[0] = 2;
  LODWORD(v487) = 2;
  p2[0] = 2;
  v459 = __vbaVarPow(out, left, v566);
  v316 = __vbaVarPow(value, p2, v583);
  v317 = v8(v498, v316, v459);
  v318 = __vbaR8Var(v317);
  p3[0] = 5;
  v485 = sqrt(v318);
  __vbaVarMove(v591, p3);
  __vbaFreeVar(v498);
  LODWORD(v489) = 2;
  left[0] = 2;
  LODWORD(v487) = dword_11887B4;
  p2[0] = 3;
  v319 = __vbaVarPow(out, left, v591);
  v320 = __vbaVarMul(value, v593, v319);
  v321 = __vbaVarDiv(v498, p2, v320);
  __vbaVarMove(&unk_1187D18, v321);
  v489 = __vbaPowerR8(10.0, 3.0);
  left[0] = 5;
  v322 = __vbaVarMul(out, left, &unk_1187274);
  __vbaVarMove(&unk_1187274, v322);
  sub_1134280(out, v638, v582, v518, v613);
  v323 = v8(value, v621, out);
  __vbaVarMove(v641, v323);
  __vbaFreeVar(out);
  sub_1134390(out, v638, v582, v518, v613);
  v324 = v8(value, v562, out);
  __vbaVarMove(source, v324);
  __vbaFreeVar(out);
  v489 = __vbaPowerR8(10.0, 6.0);
  left[0] = 5;
  v325 = __vbaVarMul(out, left, v604);
  __vbaVarMove(v604, v325);
  v489 = __vbaPowerR8(10.0, 6.0);
  left[0] = 5;
  v326 = __vbaVarMul(out, left, v548);
  __vbaVarMove(v548, v326);
  sub_1134280(out, v641, source, v604, v548);
  __vbaVarMove(v631, out);
  sub_1134390(out, v641, source, v604, v548);
  __vbaVarMove(v503, out);
  sub_11344A0(out, v631, v503, v533, v555);
  __vbaVarMove(v513, out);
  sub_1134720(out, v631, v503, v533, v555);
  __vbaVarMove(v605, out);
  sub_1134280(out, v513, v605, v533, v555);
  __vbaVarMove(v575, out);
  sub_1134390(out, v513, v605, v533, v555);
  __vbaVarMove(v520, out);
  LODWORD(v489) = 0;
  left[0] = 32770;
  if ( __vbaVarTstNe(left, (void *)(raw_slot_0 + 1712)) != 0 )
  {
    v501 = 4;
    out[0] = 2;
    raw_slot_4[0] = 16392;
    LODWORD(v485) = raw_slot_0 + 1412;
    LODWORD(v483) = raw_slot_0 + 896;
    LODWORD(v489) = raw_slot_0 + 1308;
    p3[0] = 16389;
    p2[0] = 16389;
    left[0] = 16389;
    LODWORD(v487) = raw_slot_0 + 1316;
    sub_11667F0(
      (unsigned int)left,
      (unsigned int)p2,
      (unsigned int)p3,
      (unsigned int)raw_slot_4,
      (unsigned int)v513,
      (unsigned int)v605,
      (unsigned int)v575,
      (unsigned int)v520,
      (unsigned int)out);
    __vbaFreeVar(out);
  }
  LODWORD(v489) = 2;
  left[0] = 2;
  LODWORD(v487) = 2;
  p2[0] = 2;
  raw_slot_4[0] = 5;
  v483 = sqrt(2.0);
  v460 = __vbaVarPow(out, left, v513);
  v327 = __vbaVarPow(value, p2, v605);
  v328 = v8(v498, v327, v460);
  v329 = __vbaR8Var(v328);
  p3[0] = 5;
  v481 = 100;
  raw_slot_5[0] = 2;
  v485 = sqrt(v329);
  v330 = __vbaVarDiv(v497, (void *)(raw_slot_0 + 548), p3);
  v331 = __vbaVarMul(v496, v330, raw_slot_4);
  v332 = __vbaVarDiv(v495, raw_slot_5, v331);
  __vbaVarMove((void *)(raw_slot_0 + 988), v332);
  __vbaFreeVar(v498);
  LODWORD(v489) = 2;
  left[0] = 2;
  LODWORD(v487) = 2;
  p2[0] = 2;
  v485 = __vbaPowerR8(10.0, -7.0);
  p3[0] = 5;
  v461 = __vbaVarPow(out, left, v513);
  v333 = __vbaVarPow(value, p2, v605);
  v334 = v8(v498, v333, v461);
  v335 = __vbaVarMul(v497, v521, v334);
  v336 = __vbaVarMul(v496, p3, v335);
  __vbaVarMove(v545, v336);
  __vbaFreeVar(v498);
  v489 = base * 4.0;
  left[0] = 5;
  LODWORD(v487) = 4;
  p2[0] = 2;
  v337 = __vbaVarMul(out, (void *)(raw_slot_0 + 1696), left);
  v338 = __vbaVarDiv(value, p2, v337);
  __vbaVarMove(v534, v338);
  v339 = __vbaVarMul(out, &unk_1187054, v545);
  v340 = __vbaVarMul(value, &unk_1187034, v339);
  v341 = __vbaVarDiv(v498, v534, v340);
  v342 = __vbaR8Var(v341);
  left[0] = 5;
  v489 = sqrt(v342);
  __vbaVarMove(v630, left);
  LODWORD(v489) = 0;
  left[0] = 32770;
  if ( __vbaVarTstGt(left, v630) != 0 )
  {
    LODWORD(v487) = 20;
    p2[0] = 2;
    v489 = 0.00002;
    left[0] = 5;
    v343 = __vbaVarDiv(out, left, v630);
    __vbaVarMove(value, v343);
    sub_10B25E0((unsigned int)v498, (unsigned int)value);
    v344 = __vbaVarMul(v497, v498, p2);
    __vbaVarMove(&unk_11879A8, v344);
    __vbaFreeVarList(2, value, v498);
  }
  else
  {
    LODWORD(v489) = -990;
    left[0] = 2;
    __vbaVarMove(&unk_11879A8, left);
  }
  LODWORD(v489) = -100;
  left[0] = 32770;
  if ( __vbaVarTstLt(left, &unk_11879A8) != 0 )
  {
    LODWORD(v489) = -990;
    left[0] = 2;
    __vbaVarMove(&unk_11879A8, left);
  }
  v345 = __vbaVarNeg(out, v605);
  __vbaVarMove(value, v345);
  sub_10EE450((unsigned int)v498, (unsigned int)value, (unsigned int)v513);
  sub_10EE450((unsigned int)v497, (unsigned int)v572, (unsigned int)v519);
  v346 = __vbaVarSub(v496, v497, v498);
  __vbaVarMove(&unk_1187740, v346);
  __vbaFreeVarList(3, value, v498, v497);
  v489 = base;
  left[0] = 32773;
  v347 = __vbaVarAbs(out, &unk_1187740);
  if ( __vbaVarTstGt(left, v347) != 0 )
  {
    v348 = __vbaR8Var(&unk_1187740);
    v472 = (__int16)(2 * __vbaR8Sgn(v348));
    left[0] = 5;
    v489 = (double)v472 * base;
    v349 = __vbaVarSub(out, left, &unk_1187740);
    __vbaVarMove(&unk_1187740, v349);
  }
  v489 = base;
  left[0] = 5;
  LODWORD(v487) = 180;
  p2[0] = 2;
  v350 = __vbaVarDiv(out, left, &unk_1187740);
  v351 = __vbaVarMul(value, p2, v350);
  __vbaVarMove(&unk_1187740, v351);
  LODWORD(v489) = -990;
  left[0] = 32770;
  if ( __vbaVarTstEq(left, &unk_11879A8) != 0 )
  {
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove((void *)(raw_slot_0 + 988), left);
    LODWORD(v489) = 0;
    left[0] = 2;
    __vbaVarMove(&unk_1187740, left);
  }
  if ( word_1187532 != 0 )
  {
    LODWORD(v489) = 2;
    left[0] = 2;
    v462 = __vbaVarPow(out, left, v567);
    v352 = v8(value, v526, v581);
    v353 = __vbaVarMul(v498, v352, v462);
    v354 = v8(v497, (void *)(raw_slot_0 + 2760), v353);
    __vbaVarMove(v546, v354);
    __vbaFreeVar(value);
    LODWORD(v489) = 2;
    left[0] = 2;
    p2[0] = 2;
    LODWORD(v487) = 1;
    v463 = __vbaVarPow(out, left, v567);
    v355 = v8(value, v512, v563);
    v464 = __vbaVarMul(v498, v355, v463);
    v356 = __vbaVarMul(v497, (void *)(raw_slot_0 + 2312), &unk_1187ADC);
    v465 = v8(v496, v356, v464);
    v357 = __vbaVarMul(v495, (void *)(raw_slot_0 + 1904), &unk_1187ADC);
    v358 = __vbaVarDiv(v494, v357, p2);
    v359 = __vbaVarSub(v493, v358, v465);
    __vbaVarMove(v640, v359);
    __vbaFreeVarList(2, value, v496);
    LODWORD(v489) = 2;
    left[0] = 2;
    v360 = __vbaVarPow(out, left, (void *)(raw_slot_0 + 1856));
    v466 = __vbaVarMul(value, v546, v360);
    v401 = __vbaVarMul(v498, v546, v546);
    v361 = __vbaVarMul(v497, v640, v640);
    v362 = v8(v496, v361, v401);
    v363 = __vbaVarDiv(v495, v362, v466);
    __vbaVarMove(v565, v363);
    __vbaFreeVar(v496);
    LODWORD(v489) = 2;
    left[0] = 2;
    v467 = __vbaVarPow(out, left, (void *)(raw_slot_0 + 1856));
    v364 = __vbaVarNeg(value, v640);
    v468 = __vbaVarMul(v498, v364, v467);
    v402 = __vbaVarMul(v497, v546, v546);
    v365 = __vbaVarMul(v496, v640, v640);
    v366 = v8(v495, v365, v402);
    v367 = __vbaVarDiv(v494, v366, v468);
    __vbaVarMove(v547, v367);
    __vbaFreeVar(v495);
    v368 = v8(out, v565, (void *)(raw_slot_0 + 2680));
    __vbaVarMove(v593, v368);
    v369 = __vbaVarMul(out, (void *)(raw_slot_0 + 2264), &unk_1187ADC);
    v370 = v8(value, v547, v369);
    __vbaVarMove(raw_slot_2, v370);
    LODWORD(v489) = 2;
    left[0] = 2;
    LODWORD(v487) = 2;
    p2[0] = 2;
    v469 = __vbaVarPow(out, left, v593);
    v371 = __vbaVarPow(value, p2, raw_slot_2);
    v372 = v8(v498, v371, v469);
    v373 = __vbaR8Var(v372);
    p3[0] = 5;
    v485 = sqrt(v373);
    __vbaVarMove(&unk_1187C00, p3);
    __vbaFreeVar(v498);
    sub_10EE450((unsigned int)out, (unsigned int)v593, (unsigned int)raw_slot_2);
    v489 = base;
    left[0] = 5;
    LODWORD(v487) = 180;
    p2[0] = 2;
    v374 = __vbaVarDiv(value, left, out);
    v375 = __vbaVarMul(v498, p2, v374);
    __vbaVarMove(&unk_1187C10, v375);
    __vbaFreeVar(out);
    LODWORD(v489) = 2;
    left[0] = 2;
    LODWORD(v487) = 2;
    p2[0] = 2;
    v470 = __vbaVarPow(out, left, v565);
    v376 = __vbaVarPow(value, p2, v547);
    v377 = v8(v498, v376, v470);
    v378 = __vbaR8Var(v377);
    p3[0] = 5;
    v485 = sqrt(v378);
    __vbaVarMove(v473, p3);
    __vbaFreeVar(v498);
  }
  __vbaFreeVar(v647);
  __vbaFreeVar(v646);
  __vbaFreeVar(v645);
  __vbaFreeVar(v644);
  __vbaFreeVar(p9);
  __vbaFreeVar(v642);
  __vbaFreeVar(v641);
  __vbaFreeVar(v640);
  __vbaFreeVar(v639);
  __vbaFreeVar(v638);
  __vbaFreeVar(v637);
  __vbaFreeVar(v636);
  __vbaFreeVar(v635);
  __vbaFreeVar(v634);
  __vbaFreeVar(raw_slot_21);
  __vbaFreeVar(v632);
  __vbaFreeVar(v631);
  __vbaFreeVar(v630);
  __vbaFreeVar(v629);
  __vbaFreeVar(v628);
  __vbaFreeVar(v627);
  __vbaFreeVar(p8);
  __vbaFreeVar(p5);
  __vbaFreeVar(v624);
  __vbaFreeVar(v623);
  __vbaFreeVar(v622);
  __vbaFreeVar(v621);
  __vbaFreeVar(v620);
  __vbaFreeVar(v619);
  __vbaFreeVar(raw_slot_20);
  __vbaFreeVar(raw_slot_17);
  __vbaFreeVar(v616);
  __vbaFreeVar(v615);
  __vbaFreeVar(v614);
  __vbaFreeVar(v613);
  __vbaFreeVar(v612);
  __vbaFreeVar(v611);
  __vbaFreeVar(v610);
  __vbaFreeVar(v609);
  __vbaFreeVar(p4);
  __vbaFreeVar(v607);
  __vbaFreeVar(v606);
  __vbaFreeVar(v605);
  __vbaFreeVar(v604);
  __vbaFreeVar(v603);
  __vbaFreeVar(v602);
  __vbaFreeVar(v601);
  __vbaFreeVar(v600);
  __vbaFreeVar(raw_slot_10);
  __vbaFreeVar(v598);
  __vbaFreeVar(raw_slot_16);
  __vbaFreeVar(v596);
  __vbaFreeVar(v595);
  __vbaFreeVar(v594);
  __vbaFreeVar(v593);
  __vbaFreeVar(v591);
  __vbaFreeVar(v590);
  __vbaFreeVar(v589);
  __vbaFreeVar(raw_slot_14);
  __vbaFreeVar(v587);
  __vbaFreeVar(v586);
  __vbaFreeVar(raw_slot_3);
  __vbaFreeVar(v584);
  __vbaFreeVar(v583);
  __vbaFreeVar(v582);
  __vbaFreeVar(v581);
  __vbaFreeVar(v580);
  __vbaFreeVar(raw_slot_8);
  __vbaFreeVar(raw_slot_6);
  __vbaFreeVar(v577);
  __vbaFreeVar(v576);
  __vbaFreeVar(v575);
  __vbaFreeVar(v574);
  __vbaFreeVar(v573);
  __vbaFreeVar(v572);
  __vbaFreeVar(raw_slot_12);
  __vbaFreeVar(v570);
  __vbaFreeVar(v569);
  __vbaFreeVar(v568);
  __vbaFreeVar(v567);
  __vbaFreeVar(v566);
  __vbaFreeVar(v565);
  __vbaFreeVar(v564);
  __vbaFreeVar(v563);
  __vbaFreeVar(v562);
  __vbaFreeVar(v561);
  __vbaFreeVar(v560);
  __vbaFreeVar(v559);
  __vbaFreeVar(v558);
  __vbaFreeVar(p11);
  __vbaFreeVar(v556);
  __vbaFreeVar(v555);
  __vbaFreeVar(v554);
  __vbaFreeVar(v553);
  __vbaFreeVar(v552);
  __vbaFreeVar(v551);
  __vbaFreeVar(v550);
  __vbaFreeVar(raw_slot_23);
  __vbaFreeVar(v548);
  __vbaFreeVar(v547);
  __vbaFreeVar(v546);
  __vbaFreeVar(v545);
  __vbaFreeVar(v544);
  __vbaFreeVar(v543);
  __vbaFreeVar(v542);
  __vbaFreeVar(raw_slot_11);
  __vbaFreeVar(v540);
  __vbaFreeVar(v539);
  __vbaFreeVar(p10);
  __vbaFreeVar(p7);
  __vbaFreeVar(raw_slot_2);
  __vbaFreeVar(right);
  __vbaFreeVar(v534);
  __vbaFreeVar(v533);
  __vbaFreeVar(v532);
  __vbaFreeVar(raw_slot_15);
  __vbaFreeVar(v530);
  __vbaFreeVar(raw_slot_22);
  __vbaFreeVar(raw_slot_19);
  __vbaFreeVar(v527);
  __vbaFreeVar(v526);
  __vbaFreeVar(raw_slot_9);
  __vbaFreeVar(v524);
  __vbaFreeVar(v523);
  __vbaFreeVar(p6);
  __vbaFreeVar(v521);
  __vbaFreeVar(v520);
  __vbaFreeVar(v519);
  __vbaFreeVar(v518);
  __vbaFreeVar(raw_slot_13);
  __vbaFreeVar(raw_slot_7);
  __vbaFreeVar(raw_slot_18);
  __vbaFreeVar(source);
  __vbaFreeVar(v513);
  __vbaFreeVar(v512);
  __vbaFreeVar(v511);
  __vbaFreeVar(v510);
  __vbaFreeVar(v509);
  __vbaFreeVar(v508);
  __vbaFreeVar(v507);
  __vbaFreeVar(v506);
  __vbaFreeVar(v505);
  __vbaFreeVar(v504);
  __vbaFreeVar(v503);
  __vbaFreeVar(v502);
  return result;
}

