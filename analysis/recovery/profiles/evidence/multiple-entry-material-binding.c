unsigned int __stdcall sub_AD6E80(unsigned int raw_slot_0, unsigned int raw_slot_1)
{
  int v2; // ebx
  int v3; // edi
  int v4; // esi
  void *v5; // edx
  void *v6; // eax
  void *v7; // eax
  void *v8; // esi
  int v9; // eax
  void (__stdcall *v10)(int, void *, void *, int); // edi
  unsigned int v11; // esi
  void *v12; // eax
  void *v13; // eax
  void *v14; // ebx
  int v15; // eax
  void *v16; // ebx
  int v17; // eax
  void *v18; // eax
  void *v19; // eax
  void *v20; // ebx
  int v21; // eax
  void *v22; // ebx
  int v23; // eax
  void *v24; // eax
  void *v25; // eax
  void *v26; // ebx
  int v27; // eax
  void *v28; // ebx
  int v29; // eax
  void *v30; // eax
  void *v31; // eax
  void *v32; // ebx
  int v33; // eax
  void *v34; // ebx
  int v35; // eax
  void *v36; // eax
  void *v37; // eax
  void *v38; // ebx
  int v39; // eax
  void *v40; // ebx
  int v41; // eax
  void *v42; // eax
  void *v43; // eax
  void *v44; // ebx
  int v45; // eax
  void *v46; // ebx
  int v47; // eax
  void *v48; // eax
  void *v49; // eax
  void *v50; // ebx
  int v51; // eax
  void *v52; // ebx
  int v53; // eax
  void *v54; // eax
  void *v55; // eax
  void *v56; // ebx
  int v57; // eax
  void *v58; // ebx
  int v59; // eax
  void *v60; // eax
  void *v61; // eax
  void *v62; // ebx
  int v63; // eax
  void *v64; // ebx
  int v65; // eax
  void *v66; // eax
  void *v67; // eax
  void *v68; // ebx
  int v69; // eax
  void *v70; // ebx
  int v71; // eax
  void *v72; // eax
  void *v73; // eax
  void *v74; // ebx
  int v75; // eax
  void *v76; // ebx
  int v77; // eax
  void *v78; // eax
  void *v79; // eax
  void *v80; // ebx
  int v81; // eax
  void *v82; // ebx
  int v83; // eax
  void *v84; // eax
  void *v85; // eax
  void *v86; // ebx
  int v87; // eax
  void *v88; // ebx
  int v89; // eax
  void *v90; // eax
  void *v91; // eax
  void *v92; // ebx
  int v93; // eax
  void *v94; // ebx
  int v95; // eax
  void *v96; // eax
  void *v97; // eax
  void *v98; // ebx
  int v99; // eax
  void *v100; // ebx
  int v101; // eax
  void *v102; // eax
  void *v103; // eax
  void *v104; // ebx
  int v105; // eax
  void *v106; // ebx
  int v107; // eax
  void *v108; // eax
  void *v109; // eax
  void *v110; // eax
  void *v111; // eax
  void *v112; // ebx
  int v113; // eax
  void *v114; // eax
  void *v115; // eax
  int *v116; // eax
  int v117; // ecx
  int v118; // eax
  void *v119; // eax
  void *v120; // eax
  int *v121; // eax
  int v122; // ecx
  int v123; // eax
  void *v124; // eax
  void *v125; // eax
  int *v126; // eax
  int v127; // ecx
  int v128; // eax
  void *v129; // eax
  void *v130; // eax
  int *v131; // eax
  int v132; // ecx
  int v133; // eax
  void *v134; // eax
  void *v135; // eax
  int *v136; // eax
  int v137; // ecx
  int v138; // eax
  void *v139; // eax
  void *v140; // eax
  int *v141; // eax
  int v142; // ecx
  int v143; // eax
  void *v144; // eax
  void *v145; // eax
  int *v146; // eax
  int v147; // ecx
  int v148; // eax
  void *v149; // eax
  void *v150; // eax
  int *v151; // eax
  int v152; // ecx
  int v153; // eax
  void *v154; // eax
  void *v155; // eax
  int *v156; // eax
  int v157; // ecx
  int v158; // eax
  void *v159; // eax
  void *v160; // eax
  int *v161; // eax
  int v162; // ecx
  int v163; // eax
  void *v164; // eax
  void *v165; // eax
  int *v166; // eax
  int v167; // ecx
  int v168; // eax
  void *v169; // eax
  void *v170; // eax
  int *v171; // eax
  int v172; // ecx
  int v173; // eax
  void *v174; // eax
  void *v175; // eax
  int *v176; // eax
  int v177; // ecx
  int v178; // eax
  void *v179; // eax
  void *v180; // eax
  void *v181; // ebx
  int v182; // eax
  void *v183; // ebx
  int v184; // eax
  void *v185; // eax
  void *v186; // eax
  void *v187; // ebx
  int v188; // eax
  void *v189; // ebx
  int v190; // eax
  void *v191; // eax
  void *v192; // eax
  void *v193; // ebx
  int v194; // eax
  void *v195; // ebx
  int v196; // eax
  void *v197; // eax
  void *v198; // eax
  void *v199; // ebx
  int v200; // eax
  void *v201; // ebx
  int v202; // eax
  void *v203; // eax
  void *v204; // eax
  void *v205; // ebx
  int v206; // eax
  void *v207; // ebx
  int v208; // eax
  void *v209; // eax
  void *v210; // eax
  void *v211; // ebx
  int v212; // eax
  void *v213; // ebx
  int v214; // eax
  void (__fastcall *v215)(void *, void *); // ebx
  void *v216; // eax
  void *v217; // eax
  int *v218; // eax
  int v219; // ecx
  int v220; // eax
  int v221; // edx
  int v222; // eax
  void *v223; // eax
  void *v224; // eax
  int *v225; // eax
  int v226; // ecx
  int v227; // eax
  int v228; // edx
  int v229; // eax
  unsigned int v230; // edi
  unsigned int v231; // ebx
  void *v232; // ecx
  void *v233; // eax
  void *v234; // ebx
  int v235; // eax
  void *v236; // ebx
  int v237; // eax
  void *v238; // eax
  void *v239; // ebx
  int v240; // eax
  void *v241; // ebx
  int v242; // eax
  void *v243; // eax
  void *v244; // ebx
  int v245; // eax
  void *v246; // ebx
  int v247; // eax
  void *v248; // eax
  void *v249; // ebx
  int v250; // eax
  void *v251; // ebx
  int v252; // eax
  void *v253; // eax
  void *v254; // ebx
  int v255; // eax
  void *v256; // ebx
  int v257; // eax
  void *v258; // eax
  void *v259; // ebx
  int v260; // eax
  void *v261; // ebx
  int v262; // eax
  void *v263; // eax
  void *v264; // ebx
  int v265; // eax
  void *v266; // ebx
  int v267; // eax
  __int16 v268; // bx
  void *v269; // eax
  void *v270; // ebx
  int v271; // eax
  void *v272; // eax
  void *v273; // ebx
  int v274; // eax
  void *v275; // ebx
  int v276; // eax
  void *v277; // eax
  void *v278; // ebx
  int v279; // eax
  void *v280; // ebx
  int v281; // eax
  void *v282; // eax
  void *v283; // ebx
  int v284; // eax
  void *v285; // ebx
  int v286; // eax
  void *v287; // eax
  void *v288; // ebx
  int v289; // eax
  void *v290; // ebx
  int v291; // eax
  void *v292; // eax
  void *v293; // ebx
  int v294; // eax
  void *v295; // ebx
  int v296; // eax
  void *v297; // eax
  int *v298; // eax
  int v299; // edx
  int v300; // eax
  int v301; // eax
  void *v302; // eax
  int *v303; // eax
  int v304; // ecx
  int v305; // eax
  int v306; // edx
  int v307; // eax
  void *v308; // eax
  int *v309; // eax
  int v310; // edx
  int v311; // eax
  void *v312; // eax
  int *v313; // eax
  int v314; // ecx
  int v315; // eax
  int v316; // eax
  unsigned int v317; // ebx
  void *v318; // eax
  void *v319; // eax
  void *v320; // eax
  int *v321; // eax
  int v322; // ecx
  int v323; // eax
  int v324; // eax
  void *v325; // eax
  void *v326; // eax
  void *v327; // eax
  int *v328; // eax
  int v329; // ecx
  int v330; // eax
  int v331; // eax
  void *v332; // eax
  void *v333; // eax
  void *v334; // eax
  int *v335; // eax
  int v336; // ecx
  int v337; // eax
  int v338; // eax
  void *v339; // eax
  void *v340; // eax
  void *v341; // eax
  void *v342; // ebx
  int v343; // eax
  void *v344; // ebx
  int v345; // eax
  void *v346; // eax
  void *v347; // eax
  void *v348; // eax
  void *v349; // ebx
  int v350; // eax
  void *v351; // ebx
  int v352; // eax
  unsigned int v353; // ebx
  void *v354; // ecx
  void *v355; // edx
  void *v356; // eax
  void *v357; // ebx
  int v358; // eax
  void *v359; // ebx
  int v360; // eax
  void *v361; // eax
  void *v362; // ebx
  int v363; // eax
  void *v364; // ebx
  int v365; // eax
  void *v366; // eax
  void *v367; // ebx
  int v368; // eax
  void *v369; // ebx
  int v370; // eax
  void *v371; // eax
  void *v372; // ebx
  int v373; // eax
  void *v374; // ebx
  int v375; // eax
  void *v376; // eax
  void *v377; // ebx
  int v378; // eax
  void *v379; // ebx
  int v380; // eax
  void *v381; // eax
  void *v382; // ebx
  int v383; // eax
  void *v384; // ebx
  int v385; // eax
  void *v386; // eax
  void *v387; // ebx
  int v388; // eax
  void *v389; // ebx
  int v390; // eax
  __int16 v391; // bx
  void *v392; // eax
  void *v393; // ebx
  int v394; // eax
  void *v395; // eax
  void *v396; // ebx
  int v397; // eax
  void *v398; // ebx
  int v399; // eax
  void *v400; // eax
  void *v401; // ebx
  int v402; // eax
  void *v403; // ebx
  int v404; // eax
  void *v405; // eax
  void *v406; // ebx
  int v407; // eax
  void *v408; // ebx
  int v409; // eax
  void *v410; // eax
  void *v411; // ebx
  int v412; // eax
  void *v413; // ebx
  int v414; // eax
  void *v415; // eax
  void *v416; // ebx
  int v417; // eax
  void *v418; // ebx
  int v419; // eax
  void *v420; // eax
  int *v421; // eax
  int v422; // edx
  int v423; // eax
  int v424; // eax
  void *v425; // eax
  int *v426; // eax
  int v427; // ecx
  int v428; // eax
  int v429; // edx
  int v430; // eax
  void *v431; // eax
  int *v432; // eax
  int v433; // edx
  int v434; // eax
  void *v435; // eax
  int *v436; // eax
  int v437; // ecx
  int v438; // eax
  int v439; // eax
  unsigned int v440; // ebx
  void *v441; // eax
  void *v442; // eax
  void *v443; // eax
  int *v444; // eax
  int v445; // ecx
  int v446; // eax
  int v447; // eax
  void *v448; // eax
  void *v449; // eax
  void *v450; // eax
  int *v451; // eax
  int v452; // ecx
  int v453; // eax
  int v454; // eax
  void *v455; // eax
  void *v456; // eax
  void *v457; // eax
  int *v458; // eax
  int v459; // ecx
  int v460; // eax
  int v461; // eax
  void *v462; // eax
  void *v463; // eax
  void *v464; // eax
  void *v465; // ebx
  int v466; // eax
  void *v467; // ebx
  int v468; // eax
  void *v469; // eax
  void *v470; // eax
  void *v471; // eax
  void *v472; // ebx
  int v473; // eax
  void *v474; // ebx
  int v475; // eax
  unsigned int v476; // edi
  unsigned int v477; // ebx
  signed int v478; // eax
  int v479; // eax
  void *v480; // ecx
  void *v481; // eax
  void *v482; // ebx
  int v483; // eax
  void *v484; // ebx
  int v485; // eax
  void *v486; // eax
  void *v487; // ebx
  int v488; // eax
  void *v489; // ebx
  int v490; // eax
  void *v491; // eax
  void *v492; // ebx
  int v493; // eax
  void *v494; // ebx
  int v495; // eax
  void *v496; // eax
  void *v497; // ebx
  int v498; // eax
  void *v499; // ebx
  int v500; // eax
  void *v501; // eax
  void *v502; // ebx
  int v503; // eax
  void *v504; // ebx
  int v505; // eax
  void *v506; // eax
  void *v507; // ebx
  int v508; // eax
  void *v509; // ebx
  int v510; // eax
  void *v511; // eax
  void *v512; // ebx
  int v513; // eax
  void *v514; // ebx
  int v515; // eax
  __int16 v516; // bx
  void *v517; // eax
  void *v518; // ebx
  int v519; // eax
  void *v520; // eax
  void *v521; // ebx
  int v522; // eax
  void *v523; // ebx
  int v524; // eax
  void *v525; // eax
  void *v526; // ebx
  int v527; // eax
  void *v528; // ebx
  int v529; // eax
  void *v530; // eax
  void *v531; // ebx
  int v532; // eax
  void *v533; // ebx
  int v534; // eax
  void *v535; // eax
  void *v536; // ebx
  int v537; // eax
  void *v538; // ebx
  int v539; // eax
  void *v540; // eax
  void *v541; // ebx
  int v542; // eax
  void *v543; // ebx
  int v544; // eax
  void *v545; // eax
  void *v546; // ebx
  int v547; // eax
  void *v548; // ebx
  int v549; // eax
  void *v550; // eax
  void *v551; // ebx
  int v552; // eax
  void *v553; // ebx
  int v554; // eax
  __int16 v555; // bx
  void *v556; // eax
  void *v557; // ebx
  int v558; // eax
  void *v559; // ebx
  int v560; // eax
  void *v561; // eax
  void *v562; // ebx
  int v563; // eax
  unsigned int v564; // ebx
  void *v565; // eax
  void *v566; // eax
  void *v567; // eax
  int *v568; // eax
  int v569; // ecx
  int v570; // eax
  int v571; // eax
  void *v572; // eax
  void *v573; // eax
  void *v574; // eax
  int *v575; // eax
  int v576; // ecx
  int v577; // eax
  int v578; // eax
  void *v579; // eax
  void *v580; // eax
  void *v581; // eax
  int *v582; // eax
  int v583; // ecx
  int v584; // eax
  int v585; // eax
  void *v586; // eax
  void *v587; // eax
  void *v588; // eax
  void *v589; // ebx
  int v590; // eax
  void *v591; // ebx
  int v592; // eax
  void *v593; // eax
  void *v594; // eax
  void *v595; // eax
  void *v596; // ebx
  int v597; // eax
  void *v598; // ebx
  int v599; // eax
  void (__fastcall *v600)(void *, void *); // ebx
  signed int v601; // edi
  unsigned int v602; // edi
  int v603; // ecx
  unsigned int v604; // edi
  unsigned int v605; // edi
  void *v606; // eax
  void *v607; // edi
  int v608; // eax
  void *v609; // eax
  int *v610; // eax
  int v611; // ecx
  int v612; // eax
  void *v613; // eax
  void *v614; // edi
  int v615; // eax
  void *v616; // eax
  int *v617; // eax
  int v618; // edx
  int v619; // edx
  void *v620; // eax
  int *v621; // eax
  int v622; // ecx
  int v623; // eax
  void *v624; // eax
  int *v625; // eax
  int v626; // edx
  int v627; // eax
  void *v628; // eax
  int *v629; // eax
  int v630; // ecx
  int v631; // eax
  void *v632; // eax
  int *v633; // eax
  int v634; // edx
  int v635; // edx
  void *v636; // eax
  int *v637; // eax
  int v638; // ecx
  int v639; // eax
  void *v640; // eax
  int *v641; // eax
  int v642; // edx
  int v643; // eax
  void *v644; // eax
  int *v645; // eax
  int v646; // ecx
  int v647; // eax
  void *v648; // eax
  int *v649; // eax
  int v650; // edx
  void *v651; // edx
  void *v652; // ecx
  double v653; // st7
  int v654; // ecx
  void *v655; // eax
  void *v656; // ebx
  int v657; // eax
  void *v658; // ebx
  int v659; // eax
  void *v660; // eax
  void *v661; // ebx
  int v662; // eax
  void *v663; // ebx
  int v664; // eax
  void *v665; // eax
  void *v666; // ebx
  int v667; // eax
  void *v668; // ebx
  int v669; // eax
  void *v670; // eax
  void *v671; // ebx
  int v672; // eax
  void *v673; // ebx
  int v674; // eax
  void *v675; // eax
  void *v676; // ebx
  int v677; // eax
  void *v678; // ebx
  int v679; // eax
  void *v680; // eax
  void *v681; // ebx
  int v682; // eax
  void *v683; // ebx
  int v684; // eax
  void *v685; // eax
  void *v686; // ebx
  int v687; // eax
  void *v688; // ebx
  int v689; // eax
  __int16 v690; // bx
  void *v691; // eax
  void *v692; // ebx
  int v693; // eax
  void *v694; // eax
  void *v695; // ebx
  int v696; // eax
  void *v697; // ebx
  int v698; // eax
  void *v699; // eax
  void *v700; // ebx
  int v701; // eax
  void *v702; // ebx
  int v703; // eax
  void *v704; // eax
  void *v705; // ebx
  int v706; // eax
  void *v707; // ebx
  int v708; // eax
  void *v709; // eax
  void *v710; // ebx
  int v711; // eax
  void *v712; // ebx
  int v713; // eax
  void *v714; // eax
  void *v715; // ebx
  int v716; // eax
  void *v717; // ebx
  int v718; // eax
  void *v719; // eax
  void *v720; // ebx
  int v721; // eax
  void *v722; // ebx
  int v723; // eax
  void *v724; // eax
  void *v725; // ebx
  int v726; // eax
  void *v727; // ebx
  int v728; // eax
  __int16 v729; // bx
  void *v730; // eax
  void *v731; // ebx
  int v732; // eax
  void *v733; // ebx
  int v734; // eax
  void *v735; // eax
  void *v736; // ebx
  int v737; // eax
  unsigned int v738; // ebx
  void *v739; // eax
  void *v740; // eax
  void *v741; // eax
  int *v742; // eax
  int v743; // ecx
  int v744; // eax
  int v745; // eax
  void *v746; // eax
  void *v747; // eax
  void *v748; // eax
  int *v749; // eax
  int v750; // ecx
  int v751; // eax
  int v752; // eax
  void *v753; // eax
  void *v754; // eax
  void *v755; // eax
  int *v756; // eax
  int v757; // ecx
  int v758; // eax
  int v759; // eax
  void *v760; // eax
  void *v761; // eax
  void *v762; // eax
  void *v763; // ebx
  int v764; // eax
  void *v765; // ebx
  int v766; // eax
  void *v767; // eax
  void *v768; // eax
  void *v769; // eax
  void *v770; // ebx
  int v771; // eax
  void *v772; // ebx
  int v773; // eax
  void *v774; // eax
  void *v775; // ebx
  int v776; // eax
  int v777; // ebx
  void *v778; // eax
  void *v779; // ebx
  int v780; // eax
  int v781; // ebx
  void *v782; // eax
  void *v783; // ebx
  int v784; // eax
  int v785; // ebx
  void *(__stdcall *v786)(void **, void *); // ebx
  void *v787; // eax
  void *v788; // ebx
  int v789; // eax
  void *v790; // ebx
  int v791; // eax
  void *v792; // eax
  void *v793; // ebx
  int v794; // eax
  int *v795; // ebx
  unsigned int v796; // edi
  int v797; // ebx
  void *v798; // eax
  void *v799; // ebx
  int v800; // eax
  void *v801; // eax
  void *v802; // eax
  void *v803; // eax
  void *v804; // eax
  void *v805; // ebx
  int v806; // eax
  int *v807; // ebx
  void *v808; // eax
  void *v809; // eax
  int v810; // ebx
  unsigned int v811; // eax
  int v812; // edx
  void *v813; // ebx
  int v814; // eax
  void *v815; // eax
  void *v816; // ebx
  int v817; // eax
  void *v818; // ebx
  int v819; // eax
  void *v820; // eax
  void *v821; // ebx
  int v822; // eax
  void *v823; // ebx
  int v824; // eax
  void *v825; // eax
  void *v826; // ebx
  int v827; // eax
  int *v828; // ebx
  int v829; // ebx
  void *v830; // eax
  void *v831; // ebx
  int v832; // eax
  void *v833; // eax
  void *v834; // eax
  void *v835; // eax
  void *v836; // eax
  void *v837; // edi
  int v838; // eax
  void *v839; // edi
  int v840; // eax
  __int16 v841; // ax
  int v842; // ecx
  void *v843; // eax
  void *v844; // edi
  int v845; // eax
  void *v846; // eax
  void *v847; // ebx
  int v848; // eax
  int *v849; // ebx
  void *v850; // eax
  void *v851; // eax
  int v852; // edi
  unsigned int v853; // eax
  int v854; // eax
  int v855; // eax
  void *v856; // eax
  int *v857; // eax
  int v858; // ecx
  int v859; // eax
  int v860; // eax
  void *v861; // eax
  int *v862; // eax
  int v863; // ecx
  int v864; // eax
  int v865; // eax
  void *v866; // eax
  int *v867; // eax
  int v868; // ecx
  int v869; // eax
  int v870; // eax
  void *v871; // eax
  void *v872; // ebx
  int v873; // eax
  void *v874; // ebx
  int v875; // eax
  int v876; // edx
  void *v877; // eax
  int *v878; // eax
  int v879; // ecx
  int v880; // eax
  int v881; // eax
  void *v882; // eax
  int *v883; // eax
  int v884; // ecx
  int v885; // eax
  int v886; // eax
  void *v887; // eax
  int *v888; // eax
  int v889; // ecx
  int v890; // eax
  int v891; // eax
  void *v892; // eax
  void *v893; // ebx
  int v894; // eax
  void *v895; // eax
  int *v896; // eax
  int v897; // ecx
  int v898; // eax
  int v899; // eax
  void *v900; // eax
  int *v901; // eax
  int v902; // ecx
  int v903; // eax
  int v904; // eax
  void *v905; // eax
  int *v906; // eax
  int v907; // ecx
  int v908; // eax
  int v909; // eax
  void *v910; // eax
  void *v911; // ebx
  int v912; // eax
  int *v913; // ebx
  int v914; // ebx
  void *v915; // eax
  int v916; // ecx
  void *v917; // ebx
  int v918; // eax
  void *v919; // eax
  void *v920; // eax
  void *v921; // eax
  void *v922; // eax
  void *v923; // ebx
  int v924; // eax
  void *v925; // ebx
  int v926; // eax
  void *v927; // eax
  void *v928; // ebx
  int v929; // eax
  void *v930; // eax
  void *v931; // ebx
  int v932; // eax
  int *v933; // ebx
  void *v934; // eax
  void *v935; // eax
  int v936; // ebx
  unsigned int v937; // eax
  int v938; // edx
  void *v939; // ebx
  int v940; // eax
  unsigned int v941; // edi
  int v942; // ecx
  int v943; // edi
  unsigned int v944; // edi
  int v945; // eax
  unsigned int v946; // edi
  __int16 v947; // cx
  unsigned int v948; // edi
  unsigned int result; // eax
  void *v950; // [esp-20h] [ebp-19Ch]
  void *v951; // [esp-20h] [ebp-19Ch]
  void *v952; // [esp-20h] [ebp-19Ch]
  void *v953; // [esp-20h] [ebp-19Ch]
  void *v954; // [esp-20h] [ebp-19Ch]
  void *v955; // [esp-20h] [ebp-19Ch]
  void *v956; // [esp-20h] [ebp-19Ch]
  void *v957; // [esp-20h] [ebp-19Ch]
  void *v958; // [esp-20h] [ebp-19Ch]
  void *v959; // [esp-20h] [ebp-19Ch]
  void *v960; // [esp-20h] [ebp-19Ch]
  void *v961; // [esp-20h] [ebp-19Ch]
  void *v962; // [esp-18h] [ebp-194h]
  void *v963; // [esp-18h] [ebp-194h]
  void *v964; // [esp-18h] [ebp-194h]
  void *v965; // [esp-18h] [ebp-194h]
  void *v966; // [esp-18h] [ebp-194h]
  void *v967; // [esp-18h] [ebp-194h]
  void *v968; // [esp-18h] [ebp-194h]
  void *v969; // [esp-18h] [ebp-194h]
  void *v970; // [esp-18h] [ebp-194h]
  void *v971; // [esp-18h] [ebp-194h]
  _DWORD v972[5]; // [esp-14h] [ebp-190h] BYREF
  int v973; // [esp+0h] [ebp-17Ch]
  int v974; // [esp+8h] [ebp-174h]
  unsigned int v975; // [esp+Ch] [ebp-170h]
  unsigned int v976; // [esp+10h] [ebp-16Ch]
  int v977; // [esp+54h] [ebp-128h]
  int v978; // [esp+9Ch] [ebp-E0h]
  void *out; // [esp+CCh] [ebp-B0h] BYREF
  int v980; // [esp+D0h] [ebp-ACh]
  void *v981; // [esp+D8h] [ebp-A4h]
  void *v982; // [esp+E0h] [ebp-9Ch]
  int v983; // [esp+E4h] [ebp-98h] BYREF
  _DWORD v984[2]; // [esp+E8h] [ebp-94h] BYREF
  int v985; // [esp+F0h] [ebp-8Ch]
  _DWORD right[2]; // [esp+F8h] [ebp-84h] BYREF
  double v987; // [esp+100h] [ebp-7Ch]
  _DWORD v988[4]; // [esp+108h] [ebp-74h] BYREF
  _DWORD format[4]; // [esp+118h] [ebp-64h] BYREF
  _DWORD left[4]; // [esp+128h] [ebp-54h] BYREF
  _DWORD source[2]; // [esp+138h] [ebp-44h] BYREF
  int v992; // [esp+140h] [ebp-3Ch]
  _DWORD value[2]; // [esp+148h] [ebp-34h] BYREF
  int v994; // [esp+150h] [ebp-2Ch]
  void *v995; // [esp+158h] [ebp-24h] BYREF
  void *object; // [esp+15Ch] [ebp-20h] BYREF
  void *string; // [esp+160h] [ebp-1Ch] BYREF
  int v998; // [esp+164h] [ebp-18h]
  int i; // [esp+168h] [ebp-14h]
  struct _EXCEPTION_REGISTRATION_RECORD *ExceptionList; // [esp+16Ch] [ebp-10h]
  void *v1001; // [esp+170h] [ebp-Ch]
  _DWORD *v1002; // [esp+174h] [ebp-8h]
  int *v1003; // [esp+178h] [ebp-4h]

  v1001 = &_vbaExceptHandler;
  ExceptionList = NtCurrentTeb()->NtTib.ExceptionList;
  v972[2] = v2;
  v972[1] = v4;
  v972[0] = v3;
  v1002 = v972;
  v1003 = dword_40A298;
  string = nullptr;
  object = nullptr;
  v995 = nullptr;
  value[0] = 0;
  source[0] = 0;
  left[0] = 0;
  format[0] = 0;
  v988[0] = 0;
  right[0] = 0;
  v984[0] = 0;
  v983 = 0;
  out = nullptr;
  v5 = *(void **)raw_slot_1;
  v998 = (word_1188E32 != 0) + 2;
  __vbaStrCopy(&out, v5);
  if ( __vbaStrCmp(&off_455980, out) == 0 )
  {
    v6 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v6 = dword_11890B4;
    }
    v7 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v6 + 820))(v6);
    v8 = __vbaObjSet(&object, v7);
    v9 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v8 + 64))(
           v8,
           0,
           (unsigned int)&v995);
    __asm { fnclex }
    v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
    if ( v9 < 0 )
      __vbaHresultCheckObj(v9, v8, dword_452168, 64);
    v994 = (int)v995;
    v995 = nullptr;
    value[0] = 9;
    rtcLeftCharVar(source, value, 3);
    v11 = raw_slot_0;
    v987 = __vbaR8ErrVar(source);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 68), right);
    __vbaFreeObj(&object);
    __vbaFreeVarList(3, value, source, source);
    v12 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v12 = dword_11890B4;
    }
    v13 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v12 + 820))(v12);
    v14 = __vbaObjSet(&object, v13);
    v15 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v14 + 64))(
            v14,
            4u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v15 < 0 )
      __vbaHresultCheckObj(v15, v14, dword_452168, 64);
    v16 = v995;
    v17 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v17 < 0 )
      __vbaHresultCheckObj(v17, v16, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1444) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v18 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v18 = dword_11890B4;
    }
    v19 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v18 + 820))(v18);
    v20 = __vbaObjSet(&object, v19);
    v21 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v20 + 64))(
            v20,
            5u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v21 < 0 )
      __vbaHresultCheckObj(v21, v20, dword_452168, 64);
    v22 = v995;
    v23 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v23 < 0 )
      __vbaHresultCheckObj(v23, v22, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1452) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v24 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v24 = dword_11890B4;
    }
    v25 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v24 + 820))(v24);
    v26 = __vbaObjSet(&object, v25);
    v27 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v26 + 64))(
            v26,
            9u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v27 < 0 )
      __vbaHresultCheckObj(v27, v26, dword_452168, 64);
    v28 = v995;
    v29 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v29 < 0 )
      __vbaHresultCheckObj(v29, v28, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1460) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v30 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v30 = dword_11890B4;
    }
    v31 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v30 + 820))(v30);
    v32 = __vbaObjSet(&object, v31);
    v33 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v32 + 64))(
            v32,
            0xDu,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v33 < 0 )
      __vbaHresultCheckObj(v33, v32, dword_452168, 64);
    v34 = v995;
    v35 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v35 < 0 )
      __vbaHresultCheckObj(v35, v34, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1468) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v36 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v36 = dword_11890B4;
    }
    v37 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v36 + 820))(v36);
    v38 = __vbaObjSet(&object, v37);
    v39 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v38 + 64))(
            v38,
            0x11u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v39 < 0 )
      __vbaHresultCheckObj(v39, v38, dword_452168, 64);
    v40 = v995;
    v41 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v41 < 0 )
      __vbaHresultCheckObj(v41, v40, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1476) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v42 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v42 = dword_11890B4;
    }
    v43 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v42 + 820))(v42);
    v44 = __vbaObjSet(&object, v43);
    v45 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v44 + 64))(
            v44,
            6u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v45 < 0 )
      __vbaHresultCheckObj(v45, v44, dword_452168, 64);
    v46 = v995;
    v47 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v47 < 0 )
      __vbaHresultCheckObj(v47, v46, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1524) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v48 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v48 = dword_11890B4;
    }
    v49 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v48 + 820))(v48);
    v50 = __vbaObjSet(&object, v49);
    v51 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v50 + 64))(
            v50,
            0xAu,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v51 < 0 )
      __vbaHresultCheckObj(v51, v50, dword_452168, 64);
    v52 = v995;
    v53 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v53 < 0 )
      __vbaHresultCheckObj(v53, v52, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1532) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v54 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v54 = dword_11890B4;
    }
    v55 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v54 + 820))(v54);
    v56 = __vbaObjSet(&object, v55);
    v57 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v56 + 64))(
            v56,
            0xEu,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v57 < 0 )
      __vbaHresultCheckObj(v57, v56, dword_452168, 64);
    v58 = v995;
    v59 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v59 < 0 )
      __vbaHresultCheckObj(v59, v58, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1540) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v60 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v60 = dword_11890B4;
    }
    v61 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v60 + 820))(v60);
    v62 = __vbaObjSet(&object, v61);
    v63 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v62 + 64))(
            v62,
            0x12u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v63 < 0 )
      __vbaHresultCheckObj(v63, v62, dword_452168, 64);
    v64 = v995;
    v65 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v65 < 0 )
      __vbaHresultCheckObj(v65, v64, dword_4532DC, 160);
    *(double *)(raw_slot_0 + 1548) = __vbaR8Str(string);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    if ( *(double *)(raw_slot_0 + 1524) < 0.1 )
    {
      *(_DWORD *)(raw_slot_0 + 1524) = -1717986918;
      *(_DWORD *)(raw_slot_0 + 1528) = 1069128089;
    }
    if ( *(double *)(raw_slot_0 + 1532) < 0.1 )
    {
      *(_DWORD *)(raw_slot_0 + 1532) = -1717986918;
      *(_DWORD *)(raw_slot_0 + 1536) = 1069128089;
    }
    if ( *(double *)(raw_slot_0 + 1524) > 3199.9 )
    {
      *(_DWORD *)(raw_slot_0 + 1524) = -858993459;
      *(_DWORD *)(raw_slot_0 + 1528) = 1084817356;
    }
    if ( *(double *)(raw_slot_0 + 1532) > 3199.9 )
    {
      *(_DWORD *)(raw_slot_0 + 1532) = -858993459;
      *(_DWORD *)(raw_slot_0 + 1536) = 1084817356;
    }
    v66 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v66 = dword_11890B4;
    }
    v67 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v66 + 820))(v66);
    v68 = __vbaObjSet(&object, v67);
    v69 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v68 + 64))(
            v68,
            0x14u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v69 < 0 )
      __vbaHresultCheckObj(v69, v68, dword_452168, 64);
    v70 = v995;
    v71 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v71 < 0 )
      __vbaHresultCheckObj(v71, v70, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1588), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v72 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v72 = dword_11890B4;
    }
    v73 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v72 + 820))(v72);
    v74 = __vbaObjSet(&object, v73);
    v75 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v74 + 64))(
            v74,
            0x15u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v75 < 0 )
      __vbaHresultCheckObj(v75, v74, dword_452168, 64);
    v76 = v995;
    v77 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v77 < 0 )
      __vbaHresultCheckObj(v77, v76, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1668), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v78 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v78 = dword_11890B4;
    }
    v79 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v78 + 820))(v78);
    v80 = __vbaObjSet(&object, v79);
    v81 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v80 + 64))(
            v80,
            0x16u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v81 < 0 )
      __vbaHresultCheckObj(v81, v80, dword_452168, 64);
    v82 = v995;
    v83 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v83 < 0 )
      __vbaHresultCheckObj(v83, v82, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1732), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v84 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v84 = dword_11890B4;
    }
    v85 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v84 + 820))(v84);
    v86 = __vbaObjSet(&object, v85);
    v87 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v86 + 64))(
            v86,
            0x17u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v87 < 0 )
      __vbaHresultCheckObj(v87, v86, dword_452168, 64);
    v88 = v995;
    v89 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v89 < 0 )
      __vbaHresultCheckObj(v89, v88, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1796), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v90 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v90 = dword_11890B4;
    }
    v91 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v90 + 820))(v90);
    v92 = __vbaObjSet(&object, v91);
    v93 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v92 + 64))(
            v92,
            0x18u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v93 < 0 )
      __vbaHresultCheckObj(v93, v92, dword_452168, 64);
    v94 = v995;
    v95 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v95 < 0 )
      __vbaHresultCheckObj(v95, v94, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1636), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v96 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v96 = dword_11890B4;
    }
    v97 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v96 + 820))(v96);
    v98 = __vbaObjSet(&object, v97);
    v99 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v98 + 64))(
            v98,
            0x19u,
            (unsigned int)&v995);
    __asm { fnclex }
    if ( v99 < 0 )
      __vbaHresultCheckObj(v99, v98, dword_452168, 64);
    v100 = v995;
    v101 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v101 < 0 )
      __vbaHresultCheckObj(v101, v100, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1700), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    v102 = dword_11890B4;
    if ( dword_11890B4 == nullptr )
    {
      __vbaNew2(dword_43047C, &dword_11890B4);
      v102 = dword_11890B4;
    }
    v103 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v102 + 820))(v102);
    v104 = __vbaObjSet(&object, v103);
    v105 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v104 + 64))(
             v104,
             0x1Au,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v105 < 0 )
      __vbaHresultCheckObj(v105, v104, dword_452168, 64);
    v106 = v995;
    v107 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(v995, (unsigned int)&string);
    __asm { fnclex }
    if ( v107 < 0 )
      __vbaHresultCheckObj(v107, v106, dword_4532DC, 160);
    v987 = __vbaR8Str(string);
    right[0] = 5;
    __vbaVarMove((void *)(raw_slot_0 + 1764), right);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    if ( dword_11871E0 == 1 )
    {
      LODWORD(v987) = 2;
      right[0] = 2;
      v108 = __vbaVarMul(value, right, (void *)(raw_slot_0 + 1636));
      __vbaVarMove((void *)(raw_slot_0 + 1636), v108);
      LODWORD(v987) = 2;
      right[0] = 2;
      v109 = __vbaVarMul(value, right, (void *)(raw_slot_0 + 1796));
    }
    else
    {
      if ( dword_11871E0 != 2 )
      {
LABEL_115:
        *(_DWORD *)(raw_slot_0 + 2416) = 1;
        *(_DWORD *)(raw_slot_0 + 2412) = 1;
        *(_DWORD *)(raw_slot_0 + 2408) = 1;
        *(_DWORD *)(raw_slot_0 + 2404) = 1;
        v110 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v110 = dword_11890B4;
        }
        v111 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v110 + 820))(v110);
        v112 = __vbaObjSet(&object, v111);
        v113 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v112 + 64))(
                 v112,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v113 < 0 )
          __vbaHresultCheckObj(v113, v112, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 2, source);
        v985 = (int)L"P";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v114 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v114 = dword_11890B4;
          }
          v115 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v114 + 820))(v114);
          v116 = (int *)__vbaObjSet(&object, v115);
          v117 = *v116;
          v982 = v116;
          v118 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v117 + 64))(
                   v116,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v118 < 0 )
            __vbaHresultCheckObj(v118, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 1, source);
          *(_DWORD *)(raw_slot_0 + 2412) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v119 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v119 = dword_11890B4;
        }
        v120 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v119 + 820))(v119);
        v121 = (int *)__vbaObjSet(&object, v120);
        v122 = *v121;
        v982 = v121;
        v123 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v122 + 64))(
                 v121,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v123 < 0 )
          __vbaHresultCheckObj(v123, v982, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 5, source);
        v985 = (int)L"S";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v124 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v124 = dword_11890B4;
          }
          v125 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v124 + 820))(v124);
          v126 = (int *)__vbaObjSet(&object, v125);
          v127 = *v126;
          v982 = v126;
          v128 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v127 + 64))(
                   v126,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v128 < 0 )
            __vbaHresultCheckObj(v128, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 4, source);
          *(_DWORD *)(raw_slot_0 + 2416) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v129 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v129 = dword_11890B4;
        }
        v130 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v129 + 820))(v129);
        v131 = (int *)__vbaObjSet(&object, v130);
        v132 = *v131;
        v982 = v131;
        v133 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v132 + 64))(
                 v131,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v133 < 0 )
          __vbaHresultCheckObj(v133, v982, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 5, source);
        v985 = (int)L"P";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v134 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v134 = dword_11890B4;
          }
          v135 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v134 + 820))(v134);
          v136 = (int *)__vbaObjSet(&object, v135);
          v137 = *v136;
          v982 = v136;
          v138 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v137 + 64))(
                   v136,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v138 < 0 )
            __vbaHresultCheckObj(v138, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 4, source);
          *(_DWORD *)(raw_slot_0 + 2412) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v139 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v139 = dword_11890B4;
        }
        v140 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v139 + 820))(v139);
        v141 = (int *)__vbaObjSet(&object, v140);
        v142 = *v141;
        v982 = v141;
        v143 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v142 + 64))(
                 v141,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v143 < 0 )
          __vbaHresultCheckObj(v143, v982, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 8, source);
        v985 = (int)L"S";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v144 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v144 = dword_11890B4;
          }
          v145 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v144 + 820))(v144);
          v146 = (int *)__vbaObjSet(&object, v145);
          v147 = *v146;
          v982 = v146;
          v148 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v147 + 64))(
                   v146,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v148 < 0 )
            __vbaHresultCheckObj(v148, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 7, source);
          *(_DWORD *)(raw_slot_0 + 2416) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v149 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v149 = dword_11890B4;
        }
        v150 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v149 + 820))(v149);
        v151 = (int *)__vbaObjSet(&object, v150);
        v152 = *v151;
        v982 = v151;
        v153 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v152 + 64))(
                 v151,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v153 < 0 )
          __vbaHresultCheckObj(v153, v982, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 8, source);
        v985 = (int)L"P";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v154 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v154 = dword_11890B4;
          }
          v155 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v154 + 820))(v154);
          v156 = (int *)__vbaObjSet(&object, v155);
          v157 = *v156;
          v982 = v156;
          v158 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v157 + 64))(
                   v156,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v158 < 0 )
            __vbaHresultCheckObj(v158, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 7, source);
          *(_DWORD *)(raw_slot_0 + 2412) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v159 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v159 = dword_11890B4;
        }
        v160 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v159 + 820))(v159);
        v161 = (int *)__vbaObjSet(&object, v160);
        v162 = *v161;
        v982 = v161;
        v163 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v162 + 64))(
                 v161,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v163 < 0 )
          __vbaHresultCheckObj(v163, v982, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 8, source);
        v985 = (int)L"s";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v164 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v164 = dword_11890B4;
          }
          v165 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v164 + 820))(v164);
          v166 = (int *)__vbaObjSet(&object, v165);
          v167 = *v166;
          v982 = v166;
          v168 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v167 + 64))(
                   v166,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v168 < 0 )
            __vbaHresultCheckObj(v168, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 7, source);
          *(_DWORD *)(raw_slot_0 + 2408) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v169 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v169 = dword_11890B4;
        }
        v170 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v169 + 820))(v169);
        v171 = (int *)__vbaObjSet(&object, v170);
        v172 = *v171;
        v982 = v171;
        v173 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v172 + 64))(
                 v171,
                 0x1Bu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v173 < 0 )
          __vbaHresultCheckObj(v173, v982, dword_452168, 64);
        v994 = (int)v995;
        v992 = 1;
        source[0] = 2;
        v995 = nullptr;
        value[0] = 9;
        rtcMidCharVar(left, value, 8, source);
        v985 = (int)L"p";
        v984[0] = 32776;
        LOWORD(v981) = __vbaVarTstEq(v984, left);
        __vbaFreeObj(&object);
        __vbaFreeVarList(3, value, source, left);
        if ( (_WORD)v981 != 0 )
        {
          v174 = dword_11890B4;
          if ( dword_11890B4 == nullptr )
          {
            __vbaNew2(dword_43047C, &dword_11890B4);
            v174 = dword_11890B4;
          }
          v175 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v174 + 820))(v174);
          v176 = (int *)__vbaObjSet(&object, v175);
          v177 = *v176;
          v982 = v176;
          v178 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v177 + 64))(
                   v176,
                   0x1Bu,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v178 < 0 )
            __vbaHresultCheckObj(v178, v982, dword_452168, 64);
          v994 = (int)v995;
          v992 = 1;
          source[0] = 2;
          v995 = nullptr;
          value[0] = 9;
          rtcMidCharVar(left, value, 7, source);
          *(_DWORD *)(raw_slot_0 + 2404) = __vbaI4Var(left);
          __vbaFreeObj(&object);
          __vbaFreeVarList(3, value, source, left);
        }
        v179 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v179 = dword_11890B4;
        }
        v180 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v179 + 820))(v179);
        v181 = __vbaObjSet(&object, v180);
        v182 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v181 + 64))(
                 v181,
                 0x1Cu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v182 < 0 )
          __vbaHresultCheckObj(v182, v181, dword_452168, 64);
        v183 = v995;
        v184 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(
                 v995,
                 (unsigned int)&string);
        __asm { fnclex }
        if ( v184 < 0 )
          __vbaHresultCheckObj(v184, v183, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 2768), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v185 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v185 = dword_11890B4;
        }
        v186 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v185 + 820))(v185);
        v187 = __vbaObjSet(&object, v186);
        v188 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v187 + 64))(
                 v187,
                 0x1Du,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v188 < 0 )
          __vbaHresultCheckObj(v188, v187, dword_452168, 64);
        v189 = v995;
        v190 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(
                 v995,
                 (unsigned int)&string);
        __asm { fnclex }
        if ( v190 < 0 )
          __vbaHresultCheckObj(v190, v189, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 2824), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v191 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v191 = dword_11890B4;
        }
        v192 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v191 + 820))(v191);
        v193 = __vbaObjSet(&object, v192);
        v194 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v193 + 64))(
                 v193,
                 0x1Eu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v194 < 0 )
          __vbaHresultCheckObj(v194, v193, dword_452168, 64);
        v195 = v995;
        v196 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(
                 v995,
                 (unsigned int)&string);
        __asm { fnclex }
        if ( v196 < 0 )
          __vbaHresultCheckObj(v196, v195, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 2992), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v197 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v197 = dword_11890B4;
        }
        v198 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v197 + 820))(v197);
        v199 = __vbaObjSet(&object, v198);
        v200 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v199 + 64))(
                 v199,
                 0x1Fu,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v200 < 0 )
          __vbaHresultCheckObj(v200, v199, dword_452168, 64);
        v201 = v995;
        v202 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(
                 v995,
                 (unsigned int)&string);
        __asm { fnclex }
        if ( v202 < 0 )
          __vbaHresultCheckObj(v202, v201, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 2796), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v203 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v203 = dword_11890B4;
        }
        v204 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v203 + 820))(v203);
        v205 = __vbaObjSet(&object, v204);
        v206 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v205 + 64))(
                 v205,
                 0x20u,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v206 < 0 )
          __vbaHresultCheckObj(v206, v205, dword_452168, 64);
        v207 = v995;
        v208 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(
                 v995,
                 (unsigned int)&string);
        __asm { fnclex }
        if ( v208 < 0 )
          __vbaHresultCheckObj(v208, v207, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 2852), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v209 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v209 = dword_11890B4;
        }
        v210 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v209 + 820))(v209);
        v211 = __vbaObjSet(&object, v210);
        v212 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v211 + 64))(
                 v211,
                 0x21u,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v212 < 0 )
          __vbaHresultCheckObj(v212, v211, dword_452168, 64);
        v213 = v995;
        v214 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 160))(
                 v995,
                 (unsigned int)&string);
        __asm { fnclex }
        if ( v214 < 0 )
          __vbaHresultCheckObj(v214, v213, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 3020), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v215 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
        __vbaVarCopy(*(void **)(raw_slot_0 + 2880), *(void **)(raw_slot_0 + 2824));
        __vbaVarCopy(*(void **)(raw_slot_0 + 2964), *(void **)(raw_slot_0 + 2852));
        v216 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v216 = dword_11890B4;
        }
        v217 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v216 + 820))(v216);
        v218 = (int *)__vbaObjSet(&object, v217);
        v219 = *v218;
        v982 = v218;
        v220 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v219 + 64))(
                 v218,
                 1u,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v220 < 0 )
          __vbaHresultCheckObj(v220, v982, dword_452168, 64);
        v221 = *(_DWORD *)v995;
        v981 = v995;
        v222 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v221 + 160))(v995, (unsigned int)&string);
        __asm { fnclex }
        if ( v222 < 0 )
          __vbaHresultCheckObj(v222, v981, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 472), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        v223 = dword_11890B4;
        if ( dword_11890B4 == nullptr )
        {
          __vbaNew2(dword_43047C, &dword_11890B4);
          v223 = dword_11890B4;
        }
        v224 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v223 + 820))(v223);
        v225 = (int *)__vbaObjSet(&object, v224);
        v226 = *v225;
        v982 = v225;
        v227 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v226 + 64))(
                 v225,
                 2u,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v227 < 0 )
          __vbaHresultCheckObj(v227, v982, dword_452168, 64);
        v228 = *(_DWORD *)v995;
        v981 = v995;
        v229 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v228 + 160))(v995, (unsigned int)&string);
        __asm { fnclex }
        if ( v229 < 0 )
          __vbaHresultCheckObj(v229, v981, dword_4532DC, 160);
        v987 = __vbaR8Str(string);
        right[0] = 5;
        __vbaVarMove(*(void **)(raw_slot_0 + 1116), right);
        __vbaFreeStr(&string);
        __vbaFreeObjList(2, &object, &v995);
        LODWORD(v987) = 0;
        right[0] = 2;
        __vbaVarMove(*(void **)(raw_slot_0 + 360), right);
        LODWORD(v987) = *(_DWORD *)(raw_slot_0 + 2416);
        right[0] = 3;
        __vbaVarMove((void *)(raw_slot_0 + 1828), right);
        LODWORD(v987) = *(_DWORD *)(raw_slot_0 + 2412);
        right[0] = 3;
        __vbaVarMove((void *)(raw_slot_0 + 1844), right);
        __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 4), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 4));
        __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 8), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 8));
        __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 12), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 12));
        __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 16), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 16));
        __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 20), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 20));
        __vbaVarCopy(*(void **)(raw_slot_0 + 3920), (void *)(dword_1188A40 + 48));
        __vbaVarCopy(*(void **)(raw_slot_0 + 3948), (void *)(dword_1188A40 + 64));
        __vbaVarCopy(*(void **)(raw_slot_0 + 4004), (void *)(dword_1188A80 + 48));
        __vbaVarCopy(*(void **)(raw_slot_0 + 4060), (void *)(dword_1188A80 + 64));
        __vbaVarCopy(*(void **)(raw_slot_0 + 4032), (void *)(dword_1188A9C + 48));
        __vbaVarCopy(*(void **)(raw_slot_0 + 4088), (void *)(dword_1188A9C + 64));
        __vbaVarCopy(*(void **)(raw_slot_0 + 4144), (void *)(dword_1188B34 + 48));
        __vbaVarCopy(*(void **)(raw_slot_0 + 4172), (void *)(dword_1188B34 + 64));
        __vbaVarCopy(*(void **)(raw_slot_0 + 3892), (void *)(dword_1188974 + 48));
        __vbaVarCopy(*(void **)(raw_slot_0 + 3976), (void *)(dword_1188B34 + 32));
        for ( i = 1; i <= 4; ++i )
        {
          v230 = i << 6;
          v231 = 16 * i;
          __vbaVarCopy((void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4228)), (void *)((i << 6) + dword_1188A24 - 48));
          __vbaVarCopy((void *)(v231 + *(_DWORD *)(raw_slot_0 + 4284)), (void *)(v230 + dword_1188A24 - 32));
          __vbaVarCopy((void *)(v231 + *(_DWORD *)(raw_slot_0 + 4256)), (void *)(v230 + dword_1188A24 - 16));
          __vbaVarCopy((void *)(v231 + *(_DWORD *)(raw_slot_0 + 4312)), (void *)(v230 + dword_1188A24));
          v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
          v215 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
        }
        for ( i = 1; ; ++i )
        {
          if ( i > 4 )
          {
            v987 = __vbaR8ErrVar((char *)::out + 96);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 1860), right);
            v987 = __vbaR8ErrVar((char *)::out + 112);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 1940), right);
            v987 = __vbaR8ErrVar((char *)::out + 128);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 2004), right);
            v987 = __vbaR8ErrVar((char *)::out + 144);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 2068), right);
            v987 = __vbaR8ErrVar((char *)::out + 160);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 1908), right);
            v987 = __vbaR8ErrVar((char *)::out + 176);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 1972), right);
            v987 = __vbaR8ErrVar((char *)::out + 192);
            right[0] = 5;
            __vbaVarMove((void *)(raw_slot_0 + 2036), right);
            *(_DWORD *)(raw_slot_0 + 2432) = 1;
            *(_DWORD *)(raw_slot_0 + 2428) = 1;
            *(_DWORD *)(raw_slot_0 + 2424) = 1;
            *(_DWORD *)(raw_slot_0 + 2420) = 1;
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 2, value);
            v985 = (int)L"P";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 1, value);
              *(_DWORD *)(raw_slot_0 + 2428) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 5, value);
            v985 = (int)L"S";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 4, value);
              *(_DWORD *)(raw_slot_0 + 2432) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 5, value);
            v985 = (int)L"P";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 4, value);
              *(_DWORD *)(raw_slot_0 + 2428) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 8, value);
            v985 = (int)L"S";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 7, value);
              *(_DWORD *)(raw_slot_0 + 2432) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 8, value);
            v985 = (int)L"P";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 7, value);
              *(_DWORD *)(raw_slot_0 + 2428) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 8, value);
            v985 = (int)L"s";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 7, value);
              *(_DWORD *)(raw_slot_0 + 2424) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            v994 = 1;
            value[0] = 2;
            rtcMidCharVar(source, (char *)::out + 208, 8, value);
            v985 = (int)L"p";
            v984[0] = 32776;
            LOWORD(v982) = __vbaVarTstEq(v984, source);
            __vbaFreeVarList(2, value, source);
            if ( (_WORD)v982 != 0 )
            {
              v994 = 1;
              value[0] = 2;
              rtcMidCharVar(source, (char *)::out + 208, 7, value);
              *(_DWORD *)(raw_slot_0 + 2420) = __vbaI4Var(source);
              __vbaFreeVarList(2, value, source);
            }
            LODWORD(v987) = *(_DWORD *)(raw_slot_0 + 2432);
            right[0] = 3;
            __vbaVarMove((void *)(raw_slot_0 + 2100), right);
            LODWORD(v987) = *(_DWORD *)(raw_slot_0 + 2428);
            right[0] = 3;
            __vbaVarMove((void *)(raw_slot_0 + 2116), right);
            v987 = __vbaR8ErrVar((char *)::out + 32);
            right[0] = 5;
            __vbaVarMove(*(void **)(raw_slot_0 + 2908), right);
            v987 = __vbaR8ErrVar((char *)::out + 48);
            right[0] = 5;
            __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 2908) + 16), right);
            v987 = __vbaR8ErrVar((char *)::out + 64);
            right[0] = 5;
            __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 2936) + 16), right);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2768) + 16), (char *)::out + 224);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2824) + 16), (char *)::out + 240);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2992) + 16), (char *)::out + 256);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2796) + 16), (char *)::out + 272);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2852) + 16), (char *)::out + 288);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 3020) + 16), (char *)::out + 304);
            LODWORD(v987) = &off_45CF8C;
            right[0] = 32776;
            *(_WORD *)dword_1188E24 = -(__vbaVarTstEq(right, (char *)::out + 320) != 0);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2880) + 16), (void *)(*(_DWORD *)(raw_slot_0 + 2824) + 16));
            v215((void *)(*(_DWORD *)(raw_slot_0 + 2964) + 16), (void *)(*(_DWORD *)(raw_slot_0 + 2852) + 16));
            if ( word_1188E32 != 0 )
            {
              v215((void *)(raw_slot_0 + 880), (void *)(*(_DWORD *)(raw_slot_0 + 2880) + 16));
              LODWORD(v987) = 0;
              right[0] = 2;
              __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 2880) + 16), right);
            }
            v215((void *)(*(_DWORD *)(raw_slot_0 + 472) + 16), ::out);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 1116) + 16), (char *)::out + 16);
            LODWORD(v987) = 0;
            right[0] = 32770;
            if ( __vbaVarTstEq(right, (void *)(*(_DWORD *)(raw_slot_0 + 472) + 16)) != 0 )
            {
              v987 = 2.83;
              right[0] = 5;
              __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 472) + 16), right);
            }
            v215(*(void **)(raw_slot_0 + 4116), (char *)::out + 752);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 360) + 16), (char *)::out + 768);
            LODWORD(v987) = 200;
            right[0] = 32770;
            if ( __vbaVarTstGt(right, (void *)(*(_DWORD *)(raw_slot_0 + 360) + 16)) != 0 )
            {
              LODWORD(v987) = 0;
              right[0] = 2;
              __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 360) + 16), right);
            }
            v215((void *)(raw_slot_0 + 980), (char *)::out + 784);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 3920) + 16), (char *)::out + 336);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 3948) + 16), (char *)::out + 352);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 4004) + 16), (char *)::out + 368);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 4060) + 16), (char *)::out + 384);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 4032) + 16), (char *)::out + 400);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 4088) + 16), (char *)::out + 416);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 4144) + 16), (char *)::out + 432);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 4172) + 16), (char *)::out + 448);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 3892) + 16), (char *)::out + 464);
            v215((void *)(*(_DWORD *)(raw_slot_0 + 3976) + 16), (char *)::out + 480);
            for ( i = 5; i <= 8; ++i )
            {
              v353 = 16 * i;
              v354 = (void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4228));
              v975 = i << 6;
              __vbaVarCopy(v354, (char *)::out + 64 * i + 176);
              __vbaVarCopy((void *)(v353 + *(_DWORD *)(raw_slot_0 + 4284)), (char *)::out + 64 * i + 192);
              __vbaVarCopy((void *)(v353 + *(_DWORD *)(raw_slot_0 + 4256)), (char *)::out + v975 + 208);
              __vbaVarCopy((void *)(v353 + *(_DWORD *)(raw_slot_0 + 4312)), (char *)::out + v975 + 224);
              v215 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
            }
            i = 5;
            while ( 2 )
            {
              if ( i > 8 )
              {
                if ( word_1188E32 != 0 )
                {
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 96);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2132), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 112);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2212), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 128);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2276), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 144);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2340), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 160);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2180), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 176);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2244), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 192);
                  right[0] = 5;
                  __vbaVarMove((void *)(raw_slot_0 + 2308), right);
                  *(_DWORD *)(raw_slot_0 + 2448) = 1;
                  *(_DWORD *)(raw_slot_0 + 2444) = 1;
                  *(_DWORD *)(raw_slot_0 + 2440) = 1;
                  *(_DWORD *)(raw_slot_0 + 2436) = 1;
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 2, value);
                  v985 = (int)L"P";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 1, value);
                    *(_DWORD *)(raw_slot_0 + 2444) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 5, value);
                  v985 = (int)L"S";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 4, value);
                    *(_DWORD *)(raw_slot_0 + 2448) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 5, value);
                  v985 = (int)L"P";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 4, value);
                    *(_DWORD *)(raw_slot_0 + 2444) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 8, value);
                  v985 = (int)L"S";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 7, value);
                    *(_DWORD *)(raw_slot_0 + 2448) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 8, value);
                  v985 = (int)L"P";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 7, value);
                    *(_DWORD *)(raw_slot_0 + 2444) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 8, value);
                  v985 = (int)L"s";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 7, value);
                    *(_DWORD *)(raw_slot_0 + 2440) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  v994 = 1;
                  value[0] = 2;
                  rtcMidCharVar(source, (char *)dword_1188E70 + 208, 8, value);
                  v985 = (int)L"p";
                  v984[0] = 32776;
                  LOWORD(v982) = __vbaVarTstEq(v984, source);
                  __vbaFreeVarList(2, value, source);
                  if ( (_WORD)v982 != 0 )
                  {
                    v994 = 1;
                    value[0] = 2;
                    rtcMidCharVar(source, (char *)dword_1188E70 + 208, 7, value);
                    *(_DWORD *)(raw_slot_0 + 2436) = __vbaI4Var(source);
                    __vbaFreeVarList(2, value, source);
                  }
                  LODWORD(v987) = *(_DWORD *)(raw_slot_0 + 2448);
                  right[0] = 3;
                  __vbaVarMove((void *)(raw_slot_0 + 2372), right);
                  LODWORD(v987) = *(_DWORD *)(raw_slot_0 + 2444);
                  right[0] = 3;
                  __vbaVarMove((void *)(raw_slot_0 + 2388), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 32);
                  right[0] = 5;
                  __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 2908) + 32), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 48);
                  right[0] = 5;
                  __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 2908) + 48), right);
                  v987 = __vbaR8ErrVar((char *)dword_1188E70 + 64);
                  right[0] = 5;
                  __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 2936) + 32), right);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2768) + 32), (char *)dword_1188E70 + 224);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2824) + 32), (char *)dword_1188E70 + 240);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2992) + 32), (char *)dword_1188E70 + 256);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2796) + 32), (char *)dword_1188E70 + 272);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2852) + 32), (char *)dword_1188E70 + 288);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 3020) + 32), (char *)dword_1188E70 + 304);
                  LODWORD(v987) = &off_45CF8C;
                  right[0] = 32776;
                  if ( __vbaVarTstEq(right, (char *)dword_1188E70 + 320) != 0 )
                    *(_WORD *)(dword_1188E24 + 2) = -1;
                  else
                    *(_WORD *)(dword_1188E24 + 2) = 0;
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2880) + 32), (void *)(*(_DWORD *)(raw_slot_0 + 2824) + 32));
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 2964) + 32), (void *)(*(_DWORD *)(raw_slot_0 + 2852) + 32));
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 472) + 32), dword_1188E70);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 1116) + 32), (char *)dword_1188E70 + 16);
                  LODWORD(v987) = 0;
                  right[0] = 32770;
                  if ( __vbaVarTstEq(right, (void *)(*(_DWORD *)(raw_slot_0 + 472) + 32)) != 0 )
                  {
                    v987 = 2.83;
                    right[0] = 5;
                    __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 472) + 32), right);
                  }
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4116) + 16), (char *)dword_1188E70 + 752);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 360) + 32), (char *)dword_1188E70 + 768);
                  LODWORD(v987) = 200;
                  right[0] = 32770;
                  if ( __vbaVarTstGt(right, (void *)(*(_DWORD *)(raw_slot_0 + 360) + 32)) != 0 )
                  {
                    LODWORD(v987) = 0;
                    right[0] = 2;
                    __vbaVarMove((void *)(*(_DWORD *)(raw_slot_0 + 360) + 32), right);
                  }
                  v215((void *)(raw_slot_0 + 980), (char *)dword_1188E70 + 784);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 3920) + 32), (char *)dword_1188E70 + 336);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 3948) + 32), (char *)dword_1188E70 + 352);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4004) + 32), (char *)dword_1188E70 + 368);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4060) + 32), (char *)dword_1188E70 + 384);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4032) + 32), (char *)dword_1188E70 + 400);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4088) + 32), (char *)dword_1188E70 + 416);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4144) + 32), (char *)dword_1188E70 + 432);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 4172) + 32), (char *)dword_1188E70 + 448);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 3892) + 32), (char *)dword_1188E70 + 464);
                  v215((void *)(*(_DWORD *)(raw_slot_0 + 3976) + 32), (char *)dword_1188E70 + 480);
                  for ( i = 9; i <= 12; ++i )
                  {
                    v476 = i << 6;
                    v477 = 16 * i;
                    __vbaVarCopy((void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4228)), (char *)dword_1188E70 + 64 * i - 80);
                    __vbaVarCopy((void *)(v477 + *(_DWORD *)(raw_slot_0 + 4284)), (char *)dword_1188E70 + v476 - 64);
                    __vbaVarCopy((void *)(v477 + *(_DWORD *)(raw_slot_0 + 4256)), (char *)dword_1188E70 + v476 - 48);
                    __vbaVarCopy((void *)(v477 + *(_DWORD *)(raw_slot_0 + 4312)), (char *)dword_1188E70 + v476 - 32);
                    v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
                  }
                }
                v478 = 9;
                v978 = 12;
                i = 9;
                while ( 2 )
                {
                  if ( v478 > v978 )
                  {
                    (*(void (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 3004))((void *)raw_slot_0);
                    goto LABEL_782;
                  }
                  v479 = 16 * v478;
                  v480 = (void *)(v479 + *(_DWORD *)(raw_slot_0 + 4312));
                  v976 = v479;
                  if ( __vbaR8ErrVar(v480) < -6.0 )
                  {
                    v481 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
                    v482 = __vbaObjSet(&object, v481);
                    v483 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v482 + 64))(
                             v482,
                             i,
                             (unsigned int)&v995);
                    __asm { fnclex }
                    if ( v483 < 0 )
                      v10(v483, v482, dword_452168, 64);
                    v484 = v995;
                    v485 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                             v995,
                             (unsigned int)L" On");
                    __asm { fnclex }
                    if ( v485 < 0 )
                      v10(v485, v484, dword_4507F0, 84);
                    __vbaFreeObjList(2, &object, &v995);
                    v486 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
                    v487 = __vbaObjSet(&object, v486);
                    v488 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v487 + 64))(
                             v487,
                             i,
                             (unsigned int)&v995);
                    __asm { fnclex }
                    if ( v488 < 0 )
                      v10(v488, v487, dword_452168, 64);
                    v489 = v995;
                    v490 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(
                             v995,
                             0xFFFFFFFF);
                    __asm { fnclex }
                    if ( v490 < 0 )
                      v10(v490, v489, dword_452178, 124);
                    __vbaFreeObjList(2, &object, &v995);
                    v491 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
                    v492 = __vbaObjSet(&object, v491);
                    v493 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v492 + 64))(
                             v492,
                             i,
                             (unsigned int)&v995);
                    __asm { fnclex }
                    if ( v493 < 0 )
                      v10(v493, v492, dword_452168, 64);
                    v494 = v995;
                    v495 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(
                             v995,
                             0xFFFFFFFF);
                    __asm { fnclex }
                    if ( v495 < 0 )
                      v10(v495, v494, dword_452178, 124);
                    __vbaFreeObjList(2, &object, &v995);
                    if ( __vbaR8ErrVar((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) < -13.0 )
                    {
                      v496 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                      v497 = __vbaObjSet(&object, v496);
                      v498 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v497 + 64))(
                               v497,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v498 < 0 )
                        v10(v498, v497, dword_452168, 64);
                      v499 = v995;
                      v500 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
                      __asm { fnclex }
                      if ( v500 < 0 )
                        v10(v500, v499, dword_452178, 124);
                      __vbaFreeObjList(2, &object, &v995);
                      v501 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
                      v502 = __vbaObjSet(&object, v501);
                      v503 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v502 + 64))(
                               v502,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v503 < 0 )
                        v10(v503, v502, dword_452168, 64);
                      v504 = v995;
                      v505 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0);
                      __asm { fnclex }
                      if ( v505 < 0 )
                        goto LABEL_540;
                      goto LABEL_541;
                    }
                    v506 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                    v507 = __vbaObjSet(&object, v506);
                    v508 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v507 + 64))(
                             v507,
                             i,
                             (unsigned int)&v995);
                    __asm { fnclex }
                    if ( v508 < 0 )
                      v10(v508, v507, dword_452168, 64);
                    v509 = v995;
                    v510 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(
                             v995,
                             0xFFFFFFFF);
                    __asm { fnclex }
                    if ( v510 < 0 )
                      v10(v510, v509, dword_452178, 124);
                    __vbaFreeObjList(2, &object, &v995);
                    v511 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                    v512 = __vbaObjSet(&object, v511);
                    v513 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v512 + 64))(
                             v512,
                             i,
                             (unsigned int)&v995);
                    __asm { fnclex }
                    if ( v513 < 0 )
                      v10(v513, v512, dword_452168, 64);
                    v514 = v995;
                    v515 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 128))(
                             v995,
                             (unsigned int)&v983);
                    __asm { fnclex }
                    if ( v515 < 0 )
                      v10(v515, v514, dword_452178, 128);
                    v516 = v983;
                    __vbaFreeObjList(2, &object, &v995);
                    if ( v516 != 0 )
                    {
                      v517 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
                      v518 = __vbaObjSet(&object, v517);
                      v519 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v518 + 64))(
                               v518,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v519 < 0 )
                        v10(v519, v518, dword_452168, 64);
                      v504 = v995;
                      v505 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(
                               v995,
                               0xFFFFFFFF);
                      __asm { fnclex }
                      if ( v505 < 0 )
LABEL_540:
                        v10(v505, v504, dword_4507F0, 156);
LABEL_541:
                      __vbaFreeObjList(2, &object, &v995);
                    }
                    v520 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
                    v521 = __vbaObjSet(&object, v520);
                    v522 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v521 + 64))(
                             v521,
                             i,
                             (unsigned int)&v995);
                    __asm { fnclex }
                    if ( v522 < 0 )
                      v10(v522, v521, dword_452168, 64);
                    v523 = v995;
                    v524 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x8000u);
                    __asm { fnclex }
                    if ( v524 < 0 )
LABEL_581:
                      v10(v524, v523, dword_4507F0, 108);
LABEL_582:
                    __vbaFreeObjList(2, &object, &v995);
                    v564 = v976;
                    LODWORD(v987) = -1;
                    right[0] = 32770;
                    v985 = -11;
                    v984[0] = 32770;
                    v962 = __vbaVarCmpEq(value, right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v565 = __vbaVarCmpEq(source, v984, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v566 = __vbaVarOr(left, v565, v962);
                    if ( __vbaBoolVarNull(v566) != 0 )
                    {
                      v567 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                      v568 = (int *)__vbaObjSet(&object, v567);
                      v569 = *v568;
                      v982 = v568;
                      v570 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v569 + 64))(
                               v568,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v570 < 0 )
                        v10(v570, v982, dword_452168, 64);
                      v981 = v995;
                      v571 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                               v995,
                               (unsigned int)&off_45A9D0);
                      __asm { fnclex }
                      if ( v571 < 0 )
                        v10(v571, v981, dword_4507F0, 84);
                      __vbaFreeObjList(2, &object, &v995);
                    }
                    LODWORD(v987) = -2;
                    right[0] = 32770;
                    v985 = -12;
                    v984[0] = 32770;
                    v963 = __vbaVarCmpEq(value, right, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v572 = __vbaVarCmpEq(source, v984, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v573 = __vbaVarOr(left, v572, v963);
                    if ( __vbaBoolVarNull(v573) != 0 )
                    {
                      v574 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                      v575 = (int *)__vbaObjSet(&object, v574);
                      v576 = *v575;
                      v982 = v575;
                      v577 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v576 + 64))(
                               v575,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v577 < 0 )
                        v10(v577, v982, dword_452168, 64);
                      v981 = v995;
                      v578 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                               v995,
                               (unsigned int)&off_45C144);
                      __asm { fnclex }
                      if ( v578 < 0 )
                        v10(v578, v981, dword_4507F0, 84);
                      __vbaFreeObjList(2, &object, &v995);
                    }
                    LODWORD(v987) = -3;
                    right[0] = 32770;
                    v985 = -13;
                    v984[0] = 32770;
                    v964 = __vbaVarCmpEq(value, right, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v579 = __vbaVarCmpEq(source, v984, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v580 = __vbaVarOr(left, v579, v964);
                    if ( __vbaBoolVarNull(v580) != 0 )
                    {
                      v581 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                      v582 = (int *)__vbaObjSet(&object, v581);
                      v583 = *v582;
                      v982 = v582;
                      v584 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v583 + 64))(
                               v582,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v584 < 0 )
                        v10(v584, v982, dword_452168, 64);
                      v981 = v995;
                      v585 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                               v995,
                               (unsigned int)&off_45C15C);
                      __asm { fnclex }
                      if ( v585 < 0 )
                        v10(v585, v981, dword_4507F0, 84);
                      __vbaFreeObjList(2, &object, &v995);
                    }
                    LODWORD(v987) = -4;
                    right[0] = 32770;
                    v985 = -14;
                    v984[0] = 32770;
                    v965 = __vbaVarCmpEq(value, right, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v586 = __vbaVarCmpEq(source, v984, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v587 = __vbaVarOr(left, v586, v965);
                    if ( __vbaBoolVarNull(v587) != 0 )
                    {
                      v588 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                      v589 = __vbaObjSet(&object, v588);
                      v590 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v589 + 64))(
                               v589,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v590 < 0 )
                        v10(v590, v589, dword_452168, 64);
                      v591 = v995;
                      v592 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                               v995,
                               (unsigned int)&off_45951C);
                      __asm { fnclex }
                      if ( v592 < 0 )
                        v10(v592, v591, dword_4507F0, 84);
                      __vbaFreeObjList(2, &object, &v995);
                      v564 = v976;
                    }
                    LODWORD(v987) = -5;
                    right[0] = 32770;
                    v985 = -15;
                    v984[0] = 32770;
                    v966 = __vbaVarCmpEq(value, right, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v593 = __vbaVarCmpEq(source, v984, (void *)(v564 + *(_DWORD *)(raw_slot_0 + 4312)));
                    v594 = __vbaVarOr(left, v593, v966);
                    if ( __vbaBoolVarNull(v594) != 0 )
                    {
                      v595 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                      v596 = __vbaObjSet(&object, v595);
                      v597 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v596 + 64))(
                               v596,
                               i,
                               (unsigned int)&v995);
                      __asm { fnclex }
                      if ( v597 < 0 )
                        v10(v597, v596, dword_452168, 64);
                      v598 = v995;
                      v599 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                               v995,
                               (unsigned int)&off_459534);
                      __asm { fnclex }
                      if ( v599 < 0 )
                        v10(v599, v598, dword_4507F0, 84);
                      __vbaFreeObjList(2, &object, &v995);
                    }
                    v478 = ++i;
                    continue;
                  }
                  break;
                }
                v525 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
                v526 = __vbaObjSet(&object, v525);
                v527 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v526 + 64))(
                         v526,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v527 < 0 )
                  v10(v527, v526, dword_452168, 64);
                v528 = v995;
                v529 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                         v995,
                         (unsigned int)L" Off");
                __asm { fnclex }
                if ( v529 < 0 )
                  v10(v529, v528, dword_4507F0, 84);
                __vbaFreeObjList(2, &object, &v995);
                v530 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
                v531 = __vbaObjSet(&object, v530);
                v532 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v531 + 64))(
                         v531,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v532 < 0 )
                  v10(v532, v531, dword_452168, 64);
                v533 = v995;
                v534 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
                __asm { fnclex }
                if ( v534 < 0 )
                  v10(v534, v533, dword_452178, 124);
                __vbaFreeObjList(2, &object, &v995);
                v535 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
                v536 = __vbaObjSet(&object, v535);
                v537 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v536 + 64))(
                         v536,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v537 < 0 )
                  v10(v537, v536, dword_452168, 64);
                v538 = v995;
                v539 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
                __asm { fnclex }
                if ( v539 < 0 )
                  v10(v539, v538, dword_452178, 124);
                __vbaFreeObjList(2, &object, &v995);
                v540 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                v541 = __vbaObjSet(&object, v540);
                v542 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v541 + 64))(
                         v541,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v542 < 0 )
                  v10(v542, v541, dword_452168, 64);
                v543 = v995;
                v544 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
                __asm { fnclex }
                if ( v544 < 0 )
                  v10(v544, v543, dword_452178, 124);
                __vbaFreeObjList(2, &object, &v995);
                LODWORD(v987) = -13;
                right[0] = 32770;
                if ( __vbaVarTstLt(right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) != 0 )
                {
                  v545 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
                  v546 = __vbaObjSet(&object, v545);
                  v547 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v546 + 64))(
                           v546,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v547 < 0 )
                    v10(v547, v546, dword_452168, 64);
                  v548 = v995;
                  v549 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0);
                  __asm { fnclex }
                  if ( v549 < 0 )
                    v10(v549, v548, dword_4507F0, 156);
                  goto LABEL_577;
                }
                v550 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                v551 = __vbaObjSet(&object, v550);
                v552 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v551 + 64))(
                         v551,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v552 < 0 )
                  v10(v552, v551, dword_452168, 64);
                v553 = v995;
                v554 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 128))(
                         v995,
                         (unsigned int)&v983);
                __asm { fnclex }
                if ( v554 < 0 )
                  v10(v554, v553, dword_452178, 128);
                v555 = v983;
                __vbaFreeObjList(2, &object, &v995);
                if ( v555 != 0 )
                {
                  v556 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
                  v557 = __vbaObjSet(&object, v556);
                  v558 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v557 + 64))(
                           v557,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v558 < 0 )
                    v10(v558, v557, dword_452168, 64);
                  v559 = v995;
                  v560 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0xFFFFFFFF);
                  __asm { fnclex }
                  if ( v560 < 0 )
                    v10(v560, v559, dword_4507F0, 156);
LABEL_577:
                  __vbaFreeObjList(2, &object, &v995);
                }
                v561 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
                v562 = __vbaObjSet(&object, v561);
                v563 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v562 + 64))(
                         v562,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v563 < 0 )
                  v10(v563, v562, dword_452168, 64);
                v523 = v995;
                v524 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x80000008);
                __asm { fnclex }
                if ( v524 < 0 )
                  goto LABEL_581;
                goto LABEL_582;
              }
              v355 = (void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4312));
              v976 = 16 * i;
              if ( __vbaR8ErrVar(v355) < -6.0 )
              {
                v356 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
                v357 = __vbaObjSet(&object, v356);
                v358 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v357 + 64))(
                         v357,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v358 < 0 )
                  v10(v358, v357, dword_452168, 64);
                v359 = v995;
                v360 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                         v995,
                         (unsigned int)L" On");
                __asm { fnclex }
                if ( v360 < 0 )
                  v10(v360, v359, dword_4507F0, 84);
                __vbaFreeObjList(2, &object, &v995);
                v361 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
                v362 = __vbaObjSet(&object, v361);
                v363 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v362 + 64))(
                         v362,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v363 < 0 )
                  v10(v363, v362, dword_452168, 64);
                v364 = v995;
                v365 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
                __asm { fnclex }
                if ( v365 < 0 )
                  v10(v365, v364, dword_452178, 124);
                __vbaFreeObjList(2, &object, &v995);
                v366 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
                v367 = __vbaObjSet(&object, v366);
                v368 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v367 + 64))(
                         v367,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v368 < 0 )
                  v10(v368, v367, dword_452168, 64);
                v369 = v995;
                v370 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
                __asm { fnclex }
                if ( v370 < 0 )
                  v10(v370, v369, dword_452178, 124);
                __vbaFreeObjList(2, &object, &v995);
                if ( __vbaR8ErrVar((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) < -13.0 )
                {
                  v371 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                  v372 = __vbaObjSet(&object, v371);
                  v373 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v372 + 64))(
                           v372,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v373 < 0 )
                    v10(v373, v372, dword_452168, 64);
                  v374 = v995;
                  v375 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
                  __asm { fnclex }
                  if ( v375 < 0 )
                    v10(v375, v374, dword_452178, 124);
                  __vbaFreeObjList(2, &object, &v995);
                  v376 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
                  v377 = __vbaObjSet(&object, v376);
                  v378 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v377 + 64))(
                           v377,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v378 < 0 )
                    v10(v378, v377, dword_452168, 64);
                  v379 = v995;
                  v380 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0);
                  __asm { fnclex }
                  if ( v380 < 0 )
                    goto LABEL_405;
                  goto LABEL_406;
                }
                v381 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                v382 = __vbaObjSet(&object, v381);
                v383 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v382 + 64))(
                         v382,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v383 < 0 )
                  v10(v383, v382, dword_452168, 64);
                v384 = v995;
                v385 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
                __asm { fnclex }
                if ( v385 < 0 )
                  v10(v385, v384, dword_452178, 124);
                __vbaFreeObjList(2, &object, &v995);
                v386 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
                v387 = __vbaObjSet(&object, v386);
                v388 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v387 + 64))(
                         v387,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v388 < 0 )
                  v10(v388, v387, dword_452168, 64);
                v389 = v995;
                v390 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 128))(
                         v995,
                         (unsigned int)&v983);
                __asm { fnclex }
                if ( v390 < 0 )
                  v10(v390, v389, dword_452178, 128);
                v391 = v983;
                __vbaFreeObjList(2, &object, &v995);
                if ( v391 != 0 )
                {
                  v392 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
                  v393 = __vbaObjSet(&object, v392);
                  v394 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v393 + 64))(
                           v393,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v394 < 0 )
                    v10(v394, v393, dword_452168, 64);
                  v379 = v995;
                  v380 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0xFFFFFFFF);
                  __asm { fnclex }
                  if ( v380 < 0 )
LABEL_405:
                    v10(v380, v379, dword_4507F0, 156);
LABEL_406:
                  __vbaFreeObjList(2, &object, &v995);
                }
                v395 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
                v396 = __vbaObjSet(&object, v395);
                v397 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v396 + 64))(
                         v396,
                         i,
                         (unsigned int)&v995);
                __asm { fnclex }
                if ( v397 < 0 )
                  v10(v397, v396, dword_452168, 64);
                v398 = v995;
                v399 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x8000u);
                __asm { fnclex }
                if ( v399 < 0 )
                  v10(v399, v398, dword_4507F0, 108);
                __vbaFreeObjList(2, &object, &v995);
LABEL_448:
                v440 = v976;
                LODWORD(v987) = -1;
                right[0] = 32770;
                v985 = -11;
                v984[0] = 32770;
                v955 = __vbaVarCmpEq(value, right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312)));
                v441 = __vbaVarCmpEq(source, v984, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v442 = __vbaVarOr(left, v441, v955);
                if ( __vbaBoolVarNull(v442) != 0 )
                {
                  v443 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                  v444 = (int *)__vbaObjSet(&object, v443);
                  v445 = *v444;
                  v982 = v444;
                  v446 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v445 + 64))(
                           v444,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v446 < 0 )
                    v10(v446, v982, dword_452168, 64);
                  v981 = v995;
                  v447 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                           v995,
                           (unsigned int)&off_45A9D0);
                  __asm { fnclex }
                  if ( v447 < 0 )
                    v10(v447, v981, dword_4507F0, 84);
                  __vbaFreeObjList(2, &object, &v995);
                }
                LODWORD(v987) = -2;
                right[0] = 32770;
                v985 = -12;
                v984[0] = 32770;
                v956 = __vbaVarCmpEq(value, right, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v448 = __vbaVarCmpEq(source, v984, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v449 = __vbaVarOr(left, v448, v956);
                if ( __vbaBoolVarNull(v449) != 0 )
                {
                  v450 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                  v451 = (int *)__vbaObjSet(&object, v450);
                  v452 = *v451;
                  v982 = v451;
                  v453 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v452 + 64))(
                           v451,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v453 < 0 )
                    v10(v453, v982, dword_452168, 64);
                  v981 = v995;
                  v454 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                           v995,
                           (unsigned int)&off_45C144);
                  __asm { fnclex }
                  if ( v454 < 0 )
                    v10(v454, v981, dword_4507F0, 84);
                  __vbaFreeObjList(2, &object, &v995);
                }
                LODWORD(v987) = -3;
                right[0] = 32770;
                v985 = -13;
                v984[0] = 32770;
                v957 = __vbaVarCmpEq(value, right, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v455 = __vbaVarCmpEq(source, v984, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v456 = __vbaVarOr(left, v455, v957);
                if ( __vbaBoolVarNull(v456) != 0 )
                {
                  v457 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                  v458 = (int *)__vbaObjSet(&object, v457);
                  v459 = *v458;
                  v982 = v458;
                  v460 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v459 + 64))(
                           v458,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v460 < 0 )
                    v10(v460, v982, dword_452168, 64);
                  v981 = v995;
                  v461 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                           v995,
                           (unsigned int)&off_45C15C);
                  __asm { fnclex }
                  if ( v461 < 0 )
                    v10(v461, v981, dword_4507F0, 84);
                  __vbaFreeObjList(2, &object, &v995);
                }
                LODWORD(v987) = -4;
                right[0] = 32770;
                v985 = -14;
                v984[0] = 32770;
                v958 = __vbaVarCmpEq(value, right, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v462 = __vbaVarCmpEq(source, v984, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v463 = __vbaVarOr(left, v462, v958);
                if ( __vbaBoolVarNull(v463) != 0 )
                {
                  v464 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                  v465 = __vbaObjSet(&object, v464);
                  v466 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v465 + 64))(
                           v465,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v466 < 0 )
                    v10(v466, v465, dword_452168, 64);
                  v467 = v995;
                  v468 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                           v995,
                           (unsigned int)&off_45951C);
                  __asm { fnclex }
                  if ( v468 < 0 )
                    v10(v468, v467, dword_4507F0, 84);
                  __vbaFreeObjList(2, &object, &v995);
                  v440 = v976;
                }
                LODWORD(v987) = -5;
                right[0] = 32770;
                v985 = -15;
                v984[0] = 32770;
                v959 = __vbaVarCmpEq(value, right, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v469 = __vbaVarCmpEq(source, v984, (void *)(v440 + *(_DWORD *)(raw_slot_0 + 4312)));
                v470 = __vbaVarOr(left, v469, v959);
                if ( __vbaBoolVarNull(v470) != 0 )
                {
                  v471 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
                  v472 = __vbaObjSet(&object, v471);
                  v473 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v472 + 64))(
                           v472,
                           i,
                           (unsigned int)&v995);
                  __asm { fnclex }
                  if ( v473 < 0 )
                    v10(v473, v472, dword_452168, 64);
                  v474 = v995;
                  v475 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                           v995,
                           (unsigned int)&off_459534);
                  __asm { fnclex }
                  if ( v475 < 0 )
                    v10(v475, v474, dword_4507F0, 84);
                  __vbaFreeObjList(2, &object, &v995);
                }
                v215 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
                ++i;
                continue;
              }
              break;
            }
            v400 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
            v401 = __vbaObjSet(&object, v400);
            v402 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v401 + 64))(
                     v401,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v402 < 0 )
              v10(v402, v401, dword_452168, 64);
            v403 = v995;
            v404 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)L" Off");
            __asm { fnclex }
            if ( v404 < 0 )
              v10(v404, v403, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
            v405 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
            v406 = __vbaObjSet(&object, v405);
            v407 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v406 + 64))(
                     v406,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v407 < 0 )
              v10(v407, v406, dword_452168, 64);
            v408 = v995;
            v409 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
            __asm { fnclex }
            if ( v409 < 0 )
              v10(v409, v408, dword_452178, 124);
            __vbaFreeObjList(2, &object, &v995);
            v410 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
            v411 = __vbaObjSet(&object, v410);
            v412 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v411 + 64))(
                     v411,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v412 < 0 )
              v10(v412, v411, dword_452168, 64);
            v413 = v995;
            v414 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
            __asm { fnclex }
            if ( v414 < 0 )
              v10(v414, v413, dword_452178, 124);
            __vbaFreeObjList(2, &object, &v995);
            v415 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
            v416 = __vbaObjSet(&object, v415);
            v417 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v416 + 64))(
                     v416,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v417 < 0 )
              v10(v417, v416, dword_452168, 64);
            v418 = v995;
            v419 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
            __asm { fnclex }
            if ( v419 < 0 )
              v10(v419, v418, dword_452178, 124);
            __vbaFreeObjList(2, &object, &v995);
            LODWORD(v987) = -13;
            right[0] = 32770;
            if ( __vbaVarTstLt(right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) != 0 )
            {
              v420 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
              v421 = (int *)__vbaObjSet(&object, v420);
              v422 = *v421;
              v982 = v421;
              v423 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v422 + 64))(
                       v421,
                       i,
                       (unsigned int)&v995);
              __asm { fnclex }
              if ( v423 < 0 )
                v10(v423, v982, dword_452168, 64);
              v981 = v995;
              v424 = (*(int (__cdecl **)(void *, _DWORD))(*(_DWORD *)v995 + 156))(v995, 0);
              __asm { fnclex }
              if ( v424 < 0 )
                goto LABEL_441;
              goto LABEL_442;
            }
            v425 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
            v426 = (int *)__vbaObjSet(&object, v425);
            v427 = *v426;
            v982 = v426;
            v428 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v427 + 64))(
                     v426,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v428 < 0 )
              v10(v428, v982, dword_452168, 64);
            v429 = *(_DWORD *)v995;
            v981 = v995;
            v430 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v429 + 128))(v995, (unsigned int)&v983);
            __asm { fnclex }
            if ( v430 < 0 )
              v10(v430, v981, dword_452178, 128);
            v980 = v983;
            __vbaFreeObjList(2, &object, &v995);
            if ( (_WORD)v980 != 0 )
            {
              v431 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
              v432 = (int *)__vbaObjSet(&object, v431);
              v433 = *v432;
              v982 = v432;
              v434 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v433 + 64))(
                       v432,
                       i,
                       (unsigned int)&v995);
              __asm { fnclex }
              if ( v434 < 0 )
                v10(v434, v982, dword_452168, 64);
              v981 = v995;
              v424 = (*(int (__cdecl **)(void *, int))(*(_DWORD *)v995 + 156))(v995, -1);
              __asm { fnclex }
              if ( v424 < 0 )
LABEL_441:
                v10(v424, v981, dword_4507F0, 156);
LABEL_442:
              __vbaFreeObjList(2, &object, &v995);
            }
            v435 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
            v436 = (int *)__vbaObjSet(&object, v435);
            v437 = *v436;
            v982 = v436;
            v438 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v437 + 64))(
                     v436,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v438 < 0 )
              v10(v438, v982, dword_452168, 64);
            v981 = v995;
            v439 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x80000008);
            __asm { fnclex }
            if ( v439 < 0 )
              v10(v439, v981, dword_4507F0, 108);
            __vbaFreeObjList(2, &object, &v995);
            goto LABEL_448;
          }
          v232 = (void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4312));
          v976 = 16 * i;
          if ( __vbaR8ErrVar(v232) < -6.0 )
          {
            v233 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
            v234 = __vbaObjSet(&object, v233);
            v235 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v234 + 64))(
                     v234,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v235 < 0 )
              v10(v235, v234, dword_452168, 64);
            v236 = v995;
            v237 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)L" On");
            __asm { fnclex }
            if ( v237 < 0 )
              v10(v237, v236, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
            v238 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
            v239 = __vbaObjSet(&object, v238);
            v240 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v239 + 64))(
                     v239,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v240 < 0 )
              v10(v240, v239, dword_452168, 64);
            v241 = v995;
            v242 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
            __asm { fnclex }
            if ( v242 < 0 )
              v10(v242, v241, dword_452178, 124);
            __vbaFreeObjList(2, &object, &v995);
            v243 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
            v244 = __vbaObjSet(&object, v243);
            v245 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v244 + 64))(
                     v244,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v245 < 0 )
              v10(v245, v244, dword_452168, 64);
            v246 = v995;
            v247 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
            __asm { fnclex }
            if ( v247 < 0 )
              v10(v247, v246, dword_452178, 124);
            __vbaFreeObjList(2, &object, &v995);
            if ( __vbaR8ErrVar((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) < -13.0 )
            {
              v248 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
              v249 = __vbaObjSet(&object, v248);
              v250 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v249 + 64))(
                       v249,
                       i,
                       (unsigned int)&v995);
              __asm { fnclex }
              if ( v250 < 0 )
                v10(v250, v249, dword_452168, 64);
              v251 = v995;
              v252 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
              __asm { fnclex }
              if ( v252 < 0 )
                v10(v252, v251, dword_452178, 124);
              __vbaFreeObjList(2, &object, &v995);
              v253 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
              v254 = __vbaObjSet(&object, v253);
              v255 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v254 + 64))(
                       v254,
                       i,
                       (unsigned int)&v995);
              __asm { fnclex }
              if ( v255 < 0 )
                v10(v255, v254, dword_452168, 64);
              v256 = v995;
              v257 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0);
              __asm { fnclex }
              if ( v257 < 0 )
                goto LABEL_272;
              goto LABEL_273;
            }
            v258 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
            v259 = __vbaObjSet(&object, v258);
            v260 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v259 + 64))(
                     v259,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v260 < 0 )
              v10(v260, v259, dword_452168, 64);
            v261 = v995;
            v262 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
            __asm { fnclex }
            if ( v262 < 0 )
              v10(v262, v261, dword_452178, 124);
            __vbaFreeObjList(2, &object, &v995);
            v263 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
            v264 = __vbaObjSet(&object, v263);
            v265 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v264 + 64))(
                     v264,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v265 < 0 )
              v10(v265, v264, dword_452168, 64);
            v266 = v995;
            v267 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 128))(
                     v995,
                     (unsigned int)&v983);
            __asm { fnclex }
            if ( v267 < 0 )
              v10(v267, v266, dword_452178, 128);
            v268 = v983;
            __vbaFreeObjList(2, &object, &v995);
            if ( v268 != 0 )
            {
              v269 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
              v270 = __vbaObjSet(&object, v269);
              v271 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v270 + 64))(
                       v270,
                       i,
                       (unsigned int)&v995);
              __asm { fnclex }
              if ( v271 < 0 )
                v10(v271, v270, dword_452168, 64);
              v256 = v995;
              v257 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0xFFFFFFFF);
              __asm { fnclex }
              if ( v257 < 0 )
LABEL_272:
                v10(v257, v256, dword_4507F0, 156);
LABEL_273:
              __vbaFreeObjList(2, &object, &v995);
            }
            v272 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
            v273 = __vbaObjSet(&object, v272);
            v274 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v273 + 64))(
                     v273,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v274 < 0 )
              v10(v274, v273, dword_452168, 64);
            v275 = v995;
            v276 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x8000u);
            __asm { fnclex }
            if ( v276 < 0 )
              v10(v276, v275, dword_4507F0, 108);
            __vbaFreeObjList(2, &object, &v995);
            goto LABEL_315;
          }
          v277 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
          v278 = __vbaObjSet(&object, v277);
          v279 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v278 + 64))(
                   v278,
                   i,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v279 < 0 )
            v10(v279, v278, dword_452168, 64);
          v280 = v995;
          v281 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                   v995,
                   (unsigned int)L" Off");
          __asm { fnclex }
          if ( v281 < 0 )
            v10(v281, v280, dword_4507F0, 84);
          __vbaFreeObjList(2, &object, &v995);
          v282 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
          v283 = __vbaObjSet(&object, v282);
          v284 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v283 + 64))(
                   v283,
                   i,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v284 < 0 )
            v10(v284, v283, dword_452168, 64);
          v285 = v995;
          v286 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
          __asm { fnclex }
          if ( v286 < 0 )
            v10(v286, v285, dword_452178, 124);
          __vbaFreeObjList(2, &object, &v995);
          v287 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
          v288 = __vbaObjSet(&object, v287);
          v289 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v288 + 64))(
                   v288,
                   i,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v289 < 0 )
            v10(v289, v288, dword_452168, 64);
          v290 = v995;
          v291 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
          __asm { fnclex }
          if ( v291 < 0 )
            v10(v291, v290, dword_452178, 124);
          __vbaFreeObjList(2, &object, &v995);
          v292 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
          v293 = __vbaObjSet(&object, v292);
          v294 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v293 + 64))(
                   v293,
                   i,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v294 < 0 )
            v10(v294, v293, dword_452168, 64);
          v295 = v995;
          v296 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
          __asm { fnclex }
          if ( v296 < 0 )
            v10(v296, v295, dword_452178, 124);
          __vbaFreeObjList(2, &object, &v995);
          LODWORD(v987) = -13;
          right[0] = 32770;
          if ( __vbaVarTstLt(right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) != 0 )
            break;
          v302 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
          v303 = (int *)__vbaObjSet(&object, v302);
          v304 = *v303;
          v982 = v303;
          v305 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v304 + 64))(
                   v303,
                   i,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v305 < 0 )
            v10(v305, v982, dword_452168, 64);
          v306 = *(_DWORD *)v995;
          v981 = v995;
          v307 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v306 + 128))(v995, (unsigned int)&v983);
          __asm { fnclex }
          if ( v307 < 0 )
            v10(v307, v981, dword_452178, 128);
          v980 = v983;
          __vbaFreeObjList(2, &object, &v995);
          if ( (_WORD)v980 != 0 )
          {
            v308 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
            v309 = (int *)__vbaObjSet(&object, v308);
            v310 = *v309;
            v982 = v309;
            v311 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v310 + 64))(
                     v309,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v311 < 0 )
              v10(v311, v982, dword_452168, 64);
            v981 = v995;
            v301 = (*(int (__cdecl **)(void *, int))(*(_DWORD *)v995 + 156))(v995, -1);
            __asm { fnclex }
            if ( v301 < 0 )
              goto LABEL_308;
LABEL_309:
            __vbaFreeObjList(2, &object, &v995);
          }
          v312 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
          v313 = (int *)__vbaObjSet(&object, v312);
          v314 = *v313;
          v982 = v313;
          v315 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v314 + 64))(
                   v313,
                   i,
                   (unsigned int)&v995);
          __asm { fnclex }
          if ( v315 < 0 )
            v10(v315, v982, dword_452168, 64);
          v981 = v995;
          v316 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x80000008);
          __asm { fnclex }
          if ( v316 < 0 )
            v10(v316, v981, dword_4507F0, 108);
          __vbaFreeObjList(2, &object, &v995);
LABEL_315:
          v317 = v976;
          LODWORD(v987) = -1;
          right[0] = 32770;
          v985 = -11;
          v984[0] = 32770;
          v950 = __vbaVarCmpEq(value, right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312)));
          v318 = __vbaVarCmpEq(source, v984, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v319 = __vbaVarOr(left, v318, v950);
          if ( __vbaBoolVarNull(v319) != 0 )
          {
            v320 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
            v321 = (int *)__vbaObjSet(&object, v320);
            v322 = *v321;
            v982 = v321;
            v323 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v322 + 64))(
                     v321,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v323 < 0 )
              v10(v323, v982, dword_452168, 64);
            v981 = v995;
            v324 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)&off_45A9D0);
            __asm { fnclex }
            if ( v324 < 0 )
              v10(v324, v981, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
          }
          LODWORD(v987) = -2;
          right[0] = 32770;
          v985 = -12;
          v984[0] = 32770;
          v951 = __vbaVarCmpEq(value, right, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v325 = __vbaVarCmpEq(source, v984, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v326 = __vbaVarOr(left, v325, v951);
          if ( __vbaBoolVarNull(v326) != 0 )
          {
            v327 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
            v328 = (int *)__vbaObjSet(&object, v327);
            v329 = *v328;
            v982 = v328;
            v330 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v329 + 64))(
                     v328,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v330 < 0 )
              v10(v330, v982, dword_452168, 64);
            v981 = v995;
            v331 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)&off_45C144);
            __asm { fnclex }
            if ( v331 < 0 )
              v10(v331, v981, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
          }
          LODWORD(v987) = -3;
          right[0] = 32770;
          v985 = -13;
          v984[0] = 32770;
          v952 = __vbaVarCmpEq(value, right, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v332 = __vbaVarCmpEq(source, v984, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v333 = __vbaVarOr(left, v332, v952);
          if ( __vbaBoolVarNull(v333) != 0 )
          {
            v334 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
            v335 = (int *)__vbaObjSet(&object, v334);
            v336 = *v335;
            v982 = v335;
            v337 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v336 + 64))(
                     v335,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v337 < 0 )
              v10(v337, v982, dword_452168, 64);
            v981 = v995;
            v338 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)&off_45C15C);
            __asm { fnclex }
            if ( v338 < 0 )
              v10(v338, v981, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
          }
          LODWORD(v987) = -4;
          right[0] = 32770;
          v985 = -14;
          v984[0] = 32770;
          v953 = __vbaVarCmpEq(value, right, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v339 = __vbaVarCmpEq(source, v984, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v340 = __vbaVarOr(left, v339, v953);
          if ( __vbaBoolVarNull(v340) != 0 )
          {
            v341 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
            v342 = __vbaObjSet(&object, v341);
            v343 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v342 + 64))(
                     v342,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v343 < 0 )
              v10(v343, v342, dword_452168, 64);
            v344 = v995;
            v345 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)&off_45951C);
            __asm { fnclex }
            if ( v345 < 0 )
              v10(v345, v344, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
            v317 = v976;
          }
          LODWORD(v987) = -5;
          right[0] = 32770;
          v985 = -15;
          v984[0] = 32770;
          v954 = __vbaVarCmpEq(value, right, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v346 = __vbaVarCmpEq(source, v984, (void *)(v317 + *(_DWORD *)(raw_slot_0 + 4312)));
          v347 = __vbaVarOr(left, v346, v954);
          if ( __vbaBoolVarNull(v347) != 0 )
          {
            v348 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
            v349 = __vbaObjSet(&object, v348);
            v350 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v349 + 64))(
                     v349,
                     i,
                     (unsigned int)&v995);
            __asm { fnclex }
            if ( v350 < 0 )
              v10(v350, v349, dword_452168, 64);
            v351 = v995;
            v352 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
                     v995,
                     (unsigned int)&off_459534);
            __asm { fnclex }
            if ( v352 < 0 )
              v10(v352, v351, dword_4507F0, 84);
            __vbaFreeObjList(2, &object, &v995);
          }
          v215 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
        }
        v297 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
        v298 = (int *)__vbaObjSet(&object, v297);
        v299 = *v298;
        v982 = v298;
        v300 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v299 + 64))(
                 v298,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v300 < 0 )
          v10(v300, v982, dword_452168, 64);
        v981 = v995;
        v301 = (*(int (__cdecl **)(void *, _DWORD))(*(_DWORD *)v995 + 156))(v995, 0);
        __asm { fnclex }
        if ( v301 >= 0 )
          goto LABEL_309;
LABEL_308:
        v10(v301, v981, dword_4507F0, 156);
        goto LABEL_309;
      }
      LODWORD(v987) = 2;
      right[0] = 2;
      v109 = __vbaVarDiv(value, right, (void *)(raw_slot_0 + 1796));
    }
    __vbaVarMove((void *)(raw_slot_0 + 1796), v109);
    goto LABEL_115;
  }
  if ( __vbaStrCmp(&off_454F90, out) != 0 )
  {
    __vbaStrCmp(&off_454FA0, out);
    v11 = raw_slot_0;
    v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
    goto LABEL_782;
  }
  v11 = raw_slot_0;
  v600 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
  __vbaVarCopy((void *)(raw_slot_0 + 68), (void *)(raw_slot_0 + 84));
  for ( i = 1; ; ++i )
  {
    v601 = v998;
    if ( i > v998 )
      break;
    v602 = 16 * i;
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 472) + 16 * i - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4692) + 16 * i - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 1116) + v602 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4720) + v602 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 360) + v602 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4748) + v602 - 16));
  }
  v603 = *(_DWORD *)(raw_slot_0 + 452);
  i = 1;
  *(_DWORD *)(raw_slot_0 + 448) = v603;
  *(_DWORD *)(raw_slot_0 + 1444) = *(_DWORD *)(raw_slot_0 + 1484);
  *(_DWORD *)(raw_slot_0 + 1448) = *(_DWORD *)(raw_slot_0 + 1488);
  *(_DWORD *)(raw_slot_0 + 1452) = *(_DWORD *)(raw_slot_0 + 1492);
  *(_DWORD *)(raw_slot_0 + 1456) = *(_DWORD *)(raw_slot_0 + 1496);
  *(_DWORD *)(raw_slot_0 + 1460) = *(_DWORD *)(raw_slot_0 + 1500);
  *(_DWORD *)(raw_slot_0 + 1464) = *(_DWORD *)(raw_slot_0 + 1504);
  *(_DWORD *)(raw_slot_0 + 1468) = *(_DWORD *)(raw_slot_0 + 1508);
  *(_DWORD *)(raw_slot_0 + 1472) = *(_DWORD *)(raw_slot_0 + 1512);
  *(_DWORD *)(raw_slot_0 + 1476) = *(_DWORD *)(raw_slot_0 + 1516);
  *(_DWORD *)(raw_slot_0 + 1480) = *(_DWORD *)(raw_slot_0 + 1520);
  *(_DWORD *)(raw_slot_0 + 1524) = *(_DWORD *)(raw_slot_0 + 1556);
  *(_DWORD *)(raw_slot_0 + 1528) = *(_DWORD *)(raw_slot_0 + 1560);
  *(_DWORD *)(raw_slot_0 + 1532) = *(_DWORD *)(raw_slot_0 + 1564);
  *(_DWORD *)(raw_slot_0 + 1536) = *(_DWORD *)(raw_slot_0 + 1568);
  *(_DWORD *)(raw_slot_0 + 1540) = *(_DWORD *)(raw_slot_0 + 1572);
  *(_DWORD *)(raw_slot_0 + 1544) = *(_DWORD *)(raw_slot_0 + 1576);
  *(_DWORD *)(raw_slot_0 + 1548) = *(_DWORD *)(raw_slot_0 + 1580);
  *(_DWORD *)(raw_slot_0 + 1552) = *(_DWORD *)(raw_slot_0 + 1584);
  while ( i <= v601 )
  {
    v604 = 16 * i;
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2768) + 16 * i - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3048) + 16 * i - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2796) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3076) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2824) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3104) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2852) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3132) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2880) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3160) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2964) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3244) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2992) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3272) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 3020) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3300) + v604 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 2936) + v604 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 3216) + v604 - 16));
    v601 = v998;
    ++i;
  }
  __vbaVarCopy(*(void **)(raw_slot_0 + 2908), *(void **)(raw_slot_0 + 3188));
  __vbaVarCopy((void *)(*(_DWORD *)(raw_slot_0 + 2908) + 16), (void *)(*(_DWORD *)(raw_slot_0 + 3188) + 16));
  if ( v601 == 3 )
  {
    __vbaVarCopy((void *)(*(_DWORD *)(raw_slot_0 + 2908) + 32), (void *)(*(_DWORD *)(raw_slot_0 + 3188) + 32));
    __vbaVarCopy((void *)(*(_DWORD *)(raw_slot_0 + 2908) + 48), (void *)(*(_DWORD *)(raw_slot_0 + 3188) + 48));
  }
  __vbaVarCopy((void *)(raw_slot_0 + 980), (void *)(raw_slot_0 + 996));
  __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 4), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 4));
  __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 8), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 8));
  __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 12), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 12));
  __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 16), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 16));
  __vbaStrCopy((void **)(*(_DWORD *)(raw_slot_0 + 504) + 20), *(void **)(*(_DWORD *)(raw_slot_0 + 532) + 20));
  __vbaVarCopy(*(void **)(raw_slot_0 + 4116), *(void **)(raw_slot_0 + 4636));
  __vbaVarCopy((void *)(*(_DWORD *)(raw_slot_0 + 4116) + 16), (void *)(*(_DWORD *)(raw_slot_0 + 4636) + 16));
  for ( i = 1; i <= v998; ++i )
  {
    v605 = 16 * i;
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 3920) + 16 * i - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4384) + 16 * i - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 3948) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4496) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 4004) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4412) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 4060) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4524) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 4032) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4440) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 4088) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4552) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 4144) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4468) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 4172) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4580) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 3892) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4608) + v605 - 16));
    __vbaVarCopy(
      (void *)(*(_DWORD *)(raw_slot_0 + 3976) + v605 - 16),
      (void *)(*(_DWORD *)(raw_slot_0 + 4664) + v605 - 16));
  }
  *(_WORD *)(raw_slot_0 + 148) = *(_WORD *)(raw_slot_0 + 150);
  *(_WORD *)(raw_slot_0 + 152) = *(_WORD *)(raw_slot_0 + 154);
  *(_WORD *)(raw_slot_0 + 156) = *(_WORD *)(raw_slot_0 + 158);
  if ( *(_WORD *)(raw_slot_0 + 148) != 0 )
  {
    v606 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 908))((void *)raw_slot_0);
    v607 = __vbaObjSet(&object, v606);
    v608 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v607 + 124))(v607, 0);
    __asm { fnclex }
    if ( v608 >= 0 )
    {
      v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
    }
    else
    {
      v960 = v607;
      v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
      __vbaHresultCheckObj(v608, v960, dword_452178, 124);
    }
    __vbaFreeObj(&object);
    v609 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 1196))((void *)raw_slot_0);
    v610 = (int *)__vbaObjSet(&object, v609);
    v611 = *v610;
    v982 = v610;
    v612 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v611 + 84))(v610, (unsigned int)L"S2  Auto ");
    __asm { fnclex }
    if ( v612 < 0 )
LABEL_636:
      v10(v612, v982, dword_4507F0, 84);
  }
  else
  {
    v613 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 908))((void *)raw_slot_0);
    v614 = __vbaObjSet(&object, v613);
    v615 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v614 + 124))(v614, 0xFFFFFFFF);
    __asm { fnclex }
    if ( v615 >= 0 )
    {
      v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
    }
    else
    {
      v961 = v614;
      v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
      __vbaHresultCheckObj(v615, v961, dword_452178, 124);
    }
    __vbaFreeObj(&object);
    v616 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 1196))((void *)raw_slot_0);
    v617 = (int *)__vbaObjSet(&object, v616);
    v618 = *v617;
    v982 = v617;
    v612 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v618 + 84))(v617, (unsigned int)L"S2  Manual ");
    __asm { fnclex }
    if ( v612 < 0 )
      goto LABEL_636;
  }
  __vbaFreeObj(&object);
  if ( *(int *)(raw_slot_0 + 1208) <= 2 )
    goto LABEL_648;
  v619 = *(_DWORD *)raw_slot_0;
  if ( *(_WORD *)(raw_slot_0 + 152) != 0 )
  {
    v620 = (void *)(*(unsigned int (__stdcall **)(void *))(v619 + 916))((void *)raw_slot_0);
    v621 = (int *)__vbaObjSet(&object, v620);
    v622 = *v621;
    v982 = v621;
    v623 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v622 + 124))(v621, 0);
    __asm { fnclex }
    if ( v623 < 0 )
      v10(v623, v982, dword_452178, 124);
    __vbaFreeObj(&object);
    v624 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 1192))((void *)raw_slot_0);
    v625 = (int *)__vbaObjSet(&object, v624);
    v626 = *v625;
    v982 = v625;
    v627 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v626 + 84))(v625, (unsigned int)L"S3  Auto ");
    __asm { fnclex }
    if ( v627 >= 0 )
      goto LABEL_647;
  }
  else
  {
    v628 = (void *)(*(unsigned int (__stdcall **)(void *))(v619 + 916))((void *)raw_slot_0);
    v629 = (int *)__vbaObjSet(&object, v628);
    v630 = *v629;
    v982 = v629;
    v631 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v630 + 124))(v629, 0xFFFFFFFF);
    __asm { fnclex }
    if ( v631 < 0 )
      v10(v631, v982, dword_452178, 124);
    __vbaFreeObj(&object);
    v632 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 1192))((void *)raw_slot_0);
    v633 = (int *)__vbaObjSet(&object, v632);
    v634 = *v633;
    v982 = v633;
    v627 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v634 + 84))(v633, (unsigned int)L"S3  Manual ");
    __asm { fnclex }
    if ( v627 >= 0 )
      goto LABEL_647;
  }
  v10(v627, v982, dword_4507F0, 84);
LABEL_647:
  __vbaFreeObj(&object);
LABEL_648:
  if ( *(int *)(raw_slot_0 + 1208) > 3 )
  {
    v635 = *(_DWORD *)raw_slot_0;
    if ( *(_WORD *)(raw_slot_0 + 156) != 0 )
    {
      v636 = (void *)(*(unsigned int (__stdcall **)(void *))(v635 + 888))((void *)raw_slot_0);
      v637 = (int *)__vbaObjSet(&object, v636);
      v638 = *v637;
      v982 = v637;
      v639 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v638 + 124))(v637, 0);
      __asm { fnclex }
      if ( v639 < 0 )
        v10(v639, v982, dword_452178, 124);
      __vbaFreeObj(&object);
      v640 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 1120))((void *)raw_slot_0);
      v641 = (int *)__vbaObjSet(&object, v640);
      v642 = *v641;
      v982 = v641;
      v643 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v642 + 84))(v641, (unsigned int)L"S4  Auto ");
      __asm { fnclex }
      if ( v643 >= 0 )
        goto LABEL_658;
    }
    else
    {
      v644 = (void *)(*(unsigned int (__stdcall **)(void *))(v635 + 888))((void *)raw_slot_0);
      v645 = (int *)__vbaObjSet(&object, v644);
      v646 = *v645;
      v982 = v645;
      v647 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v646 + 124))(v645, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v647 < 0 )
        v10(v647, v982, dword_452178, 124);
      __vbaFreeObj(&object);
      v648 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 1120))((void *)raw_slot_0);
      v649 = (int *)__vbaObjSet(&object, v648);
      v650 = *v649;
      v982 = v649;
      v643 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v650 + 84))(v649, (unsigned int)L"S4  Manual ");
      __asm { fnclex }
      if ( v643 >= 0 )
        goto LABEL_658;
    }
    v10(v643, v982, dword_4507F0, 84);
LABEL_658:
    __vbaFreeObj(&object);
  }
  for ( i = 1; i <= 4 * v998; ++i )
  {
    v651 = (void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4776));
    v652 = (void *)(16 * i + *(_DWORD *)(raw_slot_0 + 4228));
    v976 = 16 * i;
    v600(v652, v651);
    v600((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4284)), (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4832)));
    v600((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4256)), (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4804)));
    v600((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312)), (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4860)));
    v653 = __vbaR8ErrVar((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312)));
    v654 = *(_DWORD *)raw_slot_0;
    if ( v653 < -6.0 )
    {
      v655 = (void *)(*(unsigned int (__stdcall **)(void *))(v654 + 928))((void *)raw_slot_0);
      v656 = __vbaObjSet(&object, v655);
      v657 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v656 + 64))(
               v656,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v657 < 0 )
        v10(v657, v656, dword_452168, 64);
      v658 = v995;
      v659 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(v995, (unsigned int)L" On");
      __asm { fnclex }
      if ( v659 < 0 )
        v10(v659, v658, dword_4507F0, 84);
      __vbaFreeObjList(2, &object, &v995);
      v660 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
      v661 = __vbaObjSet(&object, v660);
      v662 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v661 + 64))(
               v661,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v662 < 0 )
        v10(v662, v661, dword_452168, 64);
      v663 = v995;
      v664 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v664 < 0 )
        v10(v664, v663, dword_452178, 124);
      __vbaFreeObjList(2, &object, &v995);
      v665 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
      v666 = __vbaObjSet(&object, v665);
      v667 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v666 + 64))(
               v666,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v667 < 0 )
        v10(v667, v666, dword_452168, 64);
      v668 = v995;
      v669 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v669 < 0 )
        v10(v669, v668, dword_452178, 124);
      __vbaFreeObjList(2, &object, &v995);
      if ( __vbaR8ErrVar((void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) < -13.0 )
      {
        v670 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
        v671 = __vbaObjSet(&object, v670);
        v672 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v671 + 64))(
                 v671,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v672 < 0 )
          v10(v672, v671, dword_452168, 64);
        v673 = v995;
        v674 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
        __asm { fnclex }
        if ( v674 < 0 )
          v10(v674, v673, dword_452178, 124);
        __vbaFreeObjList(2, &object, &v995);
        v675 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
        v676 = __vbaObjSet(&object, v675);
        v677 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v676 + 64))(
                 v676,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v677 < 0 )
          v10(v677, v676, dword_452168, 64);
        v678 = v995;
        v679 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0);
        __asm { fnclex }
        if ( v679 < 0 )
          goto LABEL_695;
        goto LABEL_696;
      }
      v680 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
      v681 = __vbaObjSet(&object, v680);
      v682 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v681 + 64))(
               v681,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v682 < 0 )
        v10(v682, v681, dword_452168, 64);
      v683 = v995;
      v684 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v684 < 0 )
        v10(v684, v683, dword_452178, 124);
      __vbaFreeObjList(2, &object, &v995);
      v685 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
      v686 = __vbaObjSet(&object, v685);
      v687 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v686 + 64))(
               v686,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v687 < 0 )
        v10(v687, v686, dword_452168, 64);
      v688 = v995;
      v689 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 128))(v995, (unsigned int)&v983);
      __asm { fnclex }
      if ( v689 < 0 )
        v10(v689, v688, dword_452178, 128);
      v690 = v983;
      __vbaFreeObjList(2, &object, &v995);
      if ( v690 != 0 )
      {
        v691 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
        v692 = __vbaObjSet(&object, v691);
        v693 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v692 + 64))(
                 v692,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v693 < 0 )
          v10(v693, v692, dword_452168, 64);
        v678 = v995;
        v679 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0xFFFFFFFF);
        __asm { fnclex }
        if ( v679 < 0 )
LABEL_695:
          v10(v679, v678, dword_4507F0, 156);
LABEL_696:
        __vbaFreeObjList(2, &object, &v995);
      }
      v694 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
      v695 = __vbaObjSet(&object, v694);
      v696 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v695 + 64))(
               v695,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v696 < 0 )
        v10(v696, v695, dword_452168, 64);
      v697 = v995;
      v698 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x8000u);
      __asm { fnclex }
      if ( v698 < 0 )
        goto LABEL_736;
      goto LABEL_737;
    }
    v699 = (void *)(*(unsigned int (__stdcall **)(void *))(v654 + 928))((void *)raw_slot_0);
    v700 = __vbaObjSet(&object, v699);
    v701 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v700 + 64))(
             v700,
             i,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v701 < 0 )
      v10(v701, v700, dword_452168, 64);
    v702 = v995;
    v703 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(v995, (unsigned int)L" Off");
    __asm { fnclex }
    if ( v703 < 0 )
      v10(v703, v702, dword_4507F0, 84);
    __vbaFreeObjList(2, &object, &v995);
    v704 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 796))((void *)raw_slot_0);
    v705 = __vbaObjSet(&object, v704);
    v706 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v705 + 64))(
             v705,
             i,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v706 < 0 )
      v10(v706, v705, dword_452168, 64);
    v707 = v995;
    v708 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
    __asm { fnclex }
    if ( v708 < 0 )
      v10(v708, v707, dword_452178, 124);
    __vbaFreeObjList(2, &object, &v995);
    v709 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 792))((void *)raw_slot_0);
    v710 = __vbaObjSet(&object, v709);
    v711 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v710 + 64))(
             v710,
             i,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v711 < 0 )
      v10(v711, v710, dword_452168, 64);
    v712 = v995;
    v713 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
    __asm { fnclex }
    if ( v713 < 0 )
      v10(v713, v712, dword_452178, 124);
    __vbaFreeObjList(2, &object, &v995);
    v714 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
    v715 = __vbaObjSet(&object, v714);
    v716 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v715 + 64))(
             v715,
             i,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v716 < 0 )
      v10(v716, v715, dword_452168, 64);
    v717 = v995;
    v718 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
    __asm { fnclex }
    if ( v718 < 0 )
      v10(v718, v717, dword_452178, 124);
    __vbaFreeObjList(2, &object, &v995);
    LODWORD(v987) = -13;
    right[0] = 32770;
    if ( __vbaVarTstLt(right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312))) != 0 )
    {
      v719 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
      v720 = __vbaObjSet(&object, v719);
      v721 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v720 + 64))(
               v720,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v721 < 0 )
        v10(v721, v720, dword_452168, 64);
      v722 = v995;
      v723 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0);
      __asm { fnclex }
      if ( v723 < 0 )
        v10(v723, v722, dword_4507F0, 156);
LABEL_732:
      __vbaFreeObjList(2, &object, &v995);
      goto LABEL_733;
    }
    v724 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 788))((void *)raw_slot_0);
    v725 = __vbaObjSet(&object, v724);
    v726 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v725 + 64))(
             v725,
             i,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v726 < 0 )
      v10(v726, v725, dword_452168, 64);
    v727 = v995;
    v728 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 128))(v995, (unsigned int)&v983);
    __asm { fnclex }
    if ( v728 < 0 )
      v10(v728, v727, dword_452178, 128);
    v729 = v983;
    __vbaFreeObjList(2, &object, &v995);
    if ( v729 != 0 )
    {
      v730 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 936))((void *)raw_slot_0);
      v731 = __vbaObjSet(&object, v730);
      v732 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v731 + 64))(
               v731,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v732 < 0 )
        v10(v732, v731, dword_452168, 64);
      v733 = v995;
      v734 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 156))(v995, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v734 < 0 )
        v10(v734, v733, dword_4507F0, 156);
      goto LABEL_732;
    }
LABEL_733:
    v735 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 928))((void *)raw_slot_0);
    v736 = __vbaObjSet(&object, v735);
    v737 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v736 + 64))(
             v736,
             i,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v737 < 0 )
      v10(v737, v736, dword_452168, 64);
    v697 = v995;
    v698 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(v995, 0x80000008);
    __asm { fnclex }
    if ( v698 < 0 )
LABEL_736:
      v10(v698, v697, dword_4507F0, 108);
LABEL_737:
    __vbaFreeObjList(2, &object, &v995);
    v738 = v976;
    LODWORD(v987) = -1;
    right[0] = 32770;
    v985 = -11;
    v984[0] = 32770;
    v967 = __vbaVarCmpEq(value, right, (void *)(v976 + *(_DWORD *)(raw_slot_0 + 4312)));
    v739 = __vbaVarCmpEq(source, v984, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v740 = __vbaVarOr(left, v739, v967);
    if ( __vbaBoolVarNull(v740) != 0 )
    {
      v741 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
      v742 = (int *)__vbaObjSet(&object, v741);
      v743 = *v742;
      v982 = v742;
      v744 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v743 + 64))(
               v742,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v744 < 0 )
        v10(v744, v982, dword_452168, 64);
      v981 = v995;
      v745 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
               v995,
               (unsigned int)&off_45A9D0);
      __asm { fnclex }
      if ( v745 < 0 )
        v10(v745, v981, dword_4507F0, 84);
      __vbaFreeObjList(2, &object, &v995);
    }
    LODWORD(v987) = -2;
    right[0] = 32770;
    v985 = -12;
    v984[0] = 32770;
    v968 = __vbaVarCmpEq(value, right, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v746 = __vbaVarCmpEq(source, v984, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v747 = __vbaVarOr(left, v746, v968);
    if ( __vbaBoolVarNull(v747) != 0 )
    {
      v748 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
      v749 = (int *)__vbaObjSet(&object, v748);
      v750 = *v749;
      v982 = v749;
      v751 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v750 + 64))(
               v749,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v751 < 0 )
        v10(v751, v982, dword_452168, 64);
      v981 = v995;
      v752 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
               v995,
               (unsigned int)&off_45C144);
      __asm { fnclex }
      if ( v752 < 0 )
        v10(v752, v981, dword_4507F0, 84);
      __vbaFreeObjList(2, &object, &v995);
    }
    LODWORD(v987) = -3;
    right[0] = 32770;
    v985 = -13;
    v984[0] = 32770;
    v969 = __vbaVarCmpEq(value, right, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v753 = __vbaVarCmpEq(source, v984, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v754 = __vbaVarOr(left, v753, v969);
    if ( __vbaBoolVarNull(v754) != 0 )
    {
      v755 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
      v756 = (int *)__vbaObjSet(&object, v755);
      v757 = *v756;
      v982 = v756;
      v758 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v757 + 64))(
               v756,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v758 < 0 )
        v10(v758, v982, dword_452168, 64);
      v981 = v995;
      v759 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
               v995,
               (unsigned int)&off_45C15C);
      __asm { fnclex }
      if ( v759 < 0 )
        v10(v759, v981, dword_4507F0, 84);
      __vbaFreeObjList(2, &object, &v995);
    }
    LODWORD(v987) = -4;
    right[0] = 32770;
    v985 = -14;
    v984[0] = 32770;
    v970 = __vbaVarCmpEq(value, right, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v760 = __vbaVarCmpEq(source, v984, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v761 = __vbaVarOr(left, v760, v970);
    if ( __vbaBoolVarNull(v761) != 0 )
    {
      v762 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
      v763 = __vbaObjSet(&object, v762);
      v764 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v763 + 64))(
               v763,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v764 < 0 )
        v10(v764, v763, dword_452168, 64);
      v765 = v995;
      v766 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
               v995,
               (unsigned int)&off_45951C);
      __asm { fnclex }
      if ( v766 < 0 )
        v10(v766, v765, dword_4507F0, 84);
      __vbaFreeObjList(2, &object, &v995);
      v738 = v976;
    }
    LODWORD(v987) = -5;
    right[0] = 32770;
    v985 = -15;
    v984[0] = 32770;
    v971 = __vbaVarCmpEq(value, right, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v767 = __vbaVarCmpEq(source, v984, (void *)(v738 + *(_DWORD *)(raw_slot_0 + 4312)));
    v768 = __vbaVarOr(left, v767, v971);
    if ( __vbaBoolVarNull(v768) != 0 )
    {
      v769 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 932))((void *)raw_slot_0);
      v770 = __vbaObjSet(&object, v769);
      v771 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v770 + 64))(
               v770,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v771 < 0 )
        v10(v771, v770, dword_452168, 64);
      v772 = v995;
      v773 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
               v995,
               (unsigned int)&off_459534);
      __asm { fnclex }
      if ( v773 < 0 )
        v10(v773, v772, dword_4507F0, 84);
      __vbaFreeObjList(2, &object, &v995);
    }
    v600 = (void (__fastcall *)(void *, void *))__vbaVarCopy;
  }
  (*(void (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 3004))((void *)raw_slot_0);
  v774 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 780))((void *)raw_slot_0);
  v775 = __vbaObjSet(&object, v774);
  v776 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v775 + 168))(v775, (unsigned int)&string);
  __asm { fnclex }
  if ( v776 < 0 )
    v10(v776, v775, dword_4541B4, 168);
  v777 = -(__vbaStrCmp(&off_484DA4, string) == 0);
  __vbaFreeStr(&string);
  __vbaFreeObj(&object);
  if ( (_WORD)v777 != 0 )
  {
    v994 = 1;
    value[0] = 2;
    (*(void (__cdecl **)(unsigned int, _DWORD *))(*(_DWORD *)raw_slot_0 + 3100))(raw_slot_0, value);
    __vbaFreeVar(value);
  }
  v778 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 780))((void *)raw_slot_0);
  v779 = __vbaObjSet(&object, v778);
  v780 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v779 + 168))(v779, (unsigned int)&string);
  __asm { fnclex }
  if ( v780 < 0 )
    v10(v780, v779, dword_4541B4, 168);
  v781 = -(__vbaStrCmp(&off_484DDC, string) == 0);
  __vbaFreeStr(&string);
  __vbaFreeObj(&object);
  if ( (_WORD)v781 != 0 )
  {
    v994 = 2;
    value[0] = 2;
    (*(void (__cdecl **)(unsigned int, _DWORD *))(*(_DWORD *)raw_slot_0 + 3100))(raw_slot_0, value);
    __vbaFreeVar(value);
  }
  v782 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)raw_slot_0 + 780))((void *)raw_slot_0);
  v783 = __vbaObjSet(&object, v782);
  v784 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v783 + 168))(v783, (unsigned int)&string);
  __asm { fnclex }
  if ( v784 < 0 )
    v10(v784, v783, dword_4541B4, 168);
  v785 = -(__vbaStrCmp(&off_484E08, string) == 0);
  __vbaFreeStr(&string);
  __vbaFreeObj(&object);
  if ( (_WORD)v785 != 0 )
  {
    v994 = 3;
    value[0] = 2;
    (*(void (__cdecl **)(unsigned int, _DWORD *))(*(_DWORD *)raw_slot_0 + 3100))(raw_slot_0, value);
    __vbaFreeVar(value);
  }
  LODWORD(v987) = &off_484DD0;
  right[0] = 8;
  __vbaVarDup(value, right);
  (*(void (__stdcall **)(void *, unsigned int))(*(_DWORD *)raw_slot_0 + 3096))((void *)raw_slot_0, (unsigned int)value);
  __vbaFreeVar(value);
  LODWORD(v987) = &off_484E54;
  right[0] = 8;
  __vbaVarDup(value, right);
  (*(void (__stdcall **)(void *, unsigned int))(*(_DWORD *)raw_slot_0 + 3096))((void *)raw_slot_0, (unsigned int)value);
  __vbaFreeVar(value);
LABEL_782:
  rtcDoEvents();
  v786 = __vbaObjSet;
  i = 1;
  while ( 2 )
  {
    if ( i <= v998 )
    {
      v787 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 892))((void *)v11);
      v788 = v786(&object, v787);
      v789 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v788 + 64))(
               v788,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v789 < 0 )
        v10(v789, v788, dword_452168, 64);
      v790 = v995;
      v791 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v791 < 0 )
        v10(v791, v790, dword_452178, 124);
      __vbaFreeObjList(2, &object, &v995);
      v792 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1124))((void *)v11);
      v793 = __vbaObjSet(&object, v792);
      v794 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v793 + 64))(
               v793,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v794 < 0 )
        v10(v794, v793, dword_452168, 64);
      v795 = (int *)v995;
      v981 = v995;
      LODWORD(v987) = L"0.00";
      right[0] = 8;
      __vbaVarDup(value, right);
      v796 = 16 * i;
      rtcVarFromFormatVar(source, (void *)(*(_DWORD *)(v11 + 472) + 16 * i - 16), value, 1, 1);
      v797 = *v795;
      v798 = __vbaStrVarVal(&string, source);
      v974 = v797;
      v799 = v981;
      v800 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v974 + 84))(v981, (unsigned int)v798);
      __asm { fnclex }
      if ( v800 < 0 )
        __vbaHresultCheckObj(v800, v799, dword_4507F0, 84);
      __vbaFreeStr(&string);
      __vbaFreeObjList(2, &object, &v995);
      __vbaFreeVarList(2, value, source);
      right[0] = 2;
      LODWORD(v987) = 10;
      v985 = 10;
      v984[0] = 2;
      v801 = __vbaVarDiv(value, right, (void *)(*(_DWORD *)(v11 + 472) + v796 - 16));
      v802 = __vbaVarInt(source, v801);
      v803 = __vbaVarMul(left, v984, v802);
      __vbaVarMove((void *)(v796 + *(_DWORD *)(v11 + 4980) - 16), v803);
      v804 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 892))((void *)v11);
      v805 = __vbaObjSet(&object, v804);
      v806 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v805 + 64))(
               v805,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v806 < 0 )
        __vbaHresultCheckObj(v806, v805, dword_452168, 64);
      v807 = (int *)v995;
      v981 = v995;
      v985 = (int)&dword_4521A8;
      v984[0] = 8;
      __vbaVarDup(format, v984);
      LODWORD(v987) = 10;
      right[0] = 2;
      v808 = __vbaVarSub(
               value,
               (void *)(v796 + *(_DWORD *)(v11 + 4980) - 16),
               (void *)(*(_DWORD *)(v11 + 472) + v796 - 16));
      v809 = __vbaVarMul(source, right, v808);
      __vbaVarMove(left, v809);
      rtcVarFromFormatVar(v988, left, format, 1, 1);
      v810 = *v807;
      LOWORD(v811) = __vbaI2Var(v988);
      v812 = v810;
      v813 = v981;
      v814 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v812 + 188))(v981, v811);
      __asm { fnclex }
      if ( v814 < 0 )
        __vbaHresultCheckObj(v814, v813, dword_452178, 188);
      __vbaFreeObjList(2, &object, &v995);
      __vbaFreeVarList(3, left, format, v988);
      v815 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 896))((void *)v11);
      v816 = __vbaObjSet(&object, v815);
      v817 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v816 + 64))(
               v816,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v817 < 0 )
        __vbaHresultCheckObj(v817, v816, dword_452168, 64);
      v818 = v995;
      v819 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
      __asm { fnclex }
      if ( v819 < 0 )
        __vbaHresultCheckObj(v819, v818, dword_452178, 124);
      __vbaFreeObjList(2, &object, &v995);
      v820 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
      v821 = __vbaObjSet(&object, v820);
      v822 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v821 + 64))(
               v821,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v822 < 0 )
        __vbaHresultCheckObj(v822, v821, dword_452168, 64);
      v823 = v995;
      v824 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(
               v995,
               (unsigned int)&loc_ED4C22);
      __asm { fnclex }
      if ( v824 < 0 )
        __vbaHresultCheckObj(v824, v823, dword_4507F0, 108);
      __vbaFreeObjList(2, &object, &v995);
      v825 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
      v826 = __vbaObjSet(&object, v825);
      v827 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v826 + 64))(
               v826,
               i,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v827 < 0 )
        __vbaHresultCheckObj(v827, v826, dword_452168, 64);
      v828 = (int *)v995;
      v981 = v995;
      LODWORD(v987) = L"0.00";
      right[0] = 8;
      __vbaVarDup(value, right);
      rtcVarFromFormatVar(source, (void *)(v796 + *(_DWORD *)(v11 + 1116) - 16), value, 1, 1);
      v829 = *v828;
      v830 = __vbaStrVarVal(&string, source);
      v973 = v829;
      v831 = v981;
      v832 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v973 + 84))(v981, (unsigned int)v830);
      __asm { fnclex }
      if ( v832 < 0 )
        __vbaHresultCheckObj(v832, v831, dword_4507F0, 84);
      __vbaFreeStr(&string);
      __vbaFreeObjList(2, &object, &v995);
      __vbaFreeVarList(2, value, source);
      right[0] = 2;
      LODWORD(v987) = 10;
      v985 = 10;
      v984[0] = 2;
      v833 = __vbaVarDiv(value, right, (void *)(v796 + *(_DWORD *)(v11 + 1116) - 16));
      v834 = __vbaVarInt(source, v833);
      v835 = __vbaVarMul(left, v984, v834);
      __vbaVarMove((void *)(*(_DWORD *)(v11 + 5008) + v796 - 16), v835);
      v987 = -9999.9;
      right[0] = 32773;
      if ( __vbaVarTstLt(right, (void *)(v796 + *(_DWORD *)(v11 + 1116) - 16)) != 0 )
      {
        v836 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 896))((void *)v11);
        v837 = __vbaObjSet(&object, v836);
        v838 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v837 + 64))(
                 v837,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v838 < 0 )
          __vbaHresultCheckObj(v838, v837, dword_452168, 64);
        v839 = v995;
        v840 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 188))(v995, 0);
        __asm { fnclex }
        if ( v840 < 0 )
          goto LABEL_817;
        goto LABEL_818;
      }
      v987 = 99999.89999999999;
      right[0] = 32773;
      v841 = __vbaVarTstGt(right, (void *)(v796 + *(_DWORD *)(v11 + 1116) - 16));
      v842 = *(_DWORD *)v11;
      if ( v841 != 0 )
      {
        v843 = (void *)(*(unsigned int (__stdcall **)(void *))(v842 + 896))((void *)v11);
        v844 = __vbaObjSet(&object, v843);
        v845 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v844 + 64))(
                 v844,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v845 < 0 )
          __vbaHresultCheckObj(v845, v844, dword_452168, 64);
        v839 = v995;
        v840 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 188))(v995, 0x63u);
        __asm { fnclex }
        if ( v840 < 0 )
LABEL_817:
          __vbaHresultCheckObj(v840, v839, dword_452178, 188);
LABEL_818:
        __vbaFreeObjList(2, &object, &v995);
      }
      else
      {
        v846 = (void *)(*(unsigned int (__stdcall **)(void *))(v842 + 896))((void *)v11);
        v847 = __vbaObjSet(&object, v846);
        v848 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v847 + 64))(
                 v847,
                 i,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v848 < 0 )
          __vbaHresultCheckObj(v848, v847, dword_452168, 64);
        v849 = (int *)v995;
        v985 = (int)&dword_4521A8;
        v984[0] = 8;
        __vbaVarDup(format, v984);
        LODWORD(v987) = 10;
        right[0] = 2;
        v850 = __vbaVarSub(
                 value,
                 (void *)(*(_DWORD *)(v11 + 5008) + v796 - 16),
                 (void *)(v796 + *(_DWORD *)(v11 + 1116) - 16));
        v851 = __vbaVarMul(source, right, v850);
        __vbaVarMove(left, v851);
        rtcVarFromFormatVar(v988, left, format, 1, 1);
        v852 = *v849;
        LOWORD(v853) = __vbaI2Var(v988);
        v854 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v852 + 188))(v849, v853);
        __asm { fnclex }
        if ( v854 < 0 )
          __vbaHresultCheckObj(v854, v849, dword_452178, 188);
        __vbaFreeObjList(2, &object, &v995);
        __vbaFreeVarList(3, left, format, v988);
      }
      v786 = __vbaObjSet;
      v10 = (void (__stdcall *)(int, void *, void *, int))__vbaHresultCheckObj;
      ++i;
      continue;
    }
    break;
  }
  v855 = *(_DWORD *)(v11 + 448);
  if ( v855 == 2 )
  {
    v856 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 896))((void *)v11);
    v857 = (int *)v786(&object, v856);
    v858 = *v857;
    v982 = v857;
    v859 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v858 + 64))(
             v857,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v859 < 0 )
      v10(v859, v982, dword_452168, 64);
    v981 = v995;
    v860 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
    __asm { fnclex }
    if ( v860 < 0 )
      v10(v860, v981, dword_452178, 124);
    __vbaFreeObjList(2, &object, &v995);
    v861 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
    v862 = (int *)v786(&object, v861);
    v863 = *v862;
    v982 = v862;
    v864 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v863 + 64))(
             v862,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v864 < 0 )
      v10(v864, v982, dword_452168, 64);
    v981 = v995;
    v865 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(
             v995,
             (unsigned int)&loc_FF00FA + 5);
    __asm { fnclex }
    if ( v865 < 0 )
      v10(v865, v981, dword_4507F0, 108);
    __vbaFreeObjList(2, &object, &v995);
    v866 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1136))((void *)v11);
    v867 = (int *)v786(&object, v866);
    v868 = *v867;
    v982 = v867;
    v869 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v868 + 64))(
             v867,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v869 < 0 )
      v10(v869, v982, dword_452168, 64);
    v981 = v995;
    v870 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(
             v995,
             (unsigned int)L"Vel  Amplifier  Nd");
    __asm { fnclex }
    if ( v870 < 0 )
      v10(v870, v981, dword_4507F0, 84);
    __vbaFreeObjList(2, &object, &v995);
    v871 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
    v872 = v786(&object, v871);
    v873 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v872 + 64))(
             v872,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v873 < 0 )
      v10(v873, v872, dword_452168, 64);
    v874 = v995;
    v875 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(v995, (unsigned int)&off_4859B8);
    goto LABEL_841;
  }
  v876 = *(_DWORD *)v11;
  if ( v855 != 3 )
  {
    v895 = (void *)(*(unsigned int (__stdcall **)(void *))(v876 + 896))((void *)v11);
    v896 = (int *)v786(&object, v895);
    v897 = *v896;
    v982 = v896;
    v898 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v897 + 64))(
             v896,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v898 < 0 )
      v10(v898, v982, dword_452168, 64);
    v981 = v995;
    v899 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0xFFFFFFFF);
    __asm { fnclex }
    if ( v899 < 0 )
      v10(v899, v981, dword_452178, 124);
    __vbaFreeObjList(2, &object, &v995);
    v900 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
    v901 = (int *)v786(&object, v900);
    v902 = *v901;
    v982 = v901;
    v903 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v902 + 64))(
             v901,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v903 < 0 )
      v10(v903, v982, dword_452168, 64);
    v981 = v995;
    v904 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(
             v995,
             (unsigned int)&loc_ED4C22);
    __asm { fnclex }
    if ( v904 < 0 )
      v10(v904, v981, dword_4507F0, 108);
    __vbaFreeObjList(2, &object, &v995);
    v905 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1136))((void *)v11);
    v906 = (int *)v786(&object, v905);
    v907 = *v906;
    v982 = v906;
    v908 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v907 + 64))(
             v906,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v908 < 0 )
      v10(v908, v982, dword_452168, 64);
    v981 = v995;
    v909 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(v995, (unsigned int)&off_485A3C);
    __asm { fnclex }
    if ( v909 < 0 )
      v10(v909, v981, dword_4507F0, 84);
    __vbaFreeObjList(2, &object, &v995);
    v910 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
    v911 = v786(&object, v910);
    v912 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v911 + 64))(
             v911,
             1u,
             (unsigned int)&v995);
    __asm { fnclex }
    if ( v912 < 0 )
      v10(v912, v911, dword_452168, 64);
    v913 = (int *)v995;
    v981 = v995;
    LODWORD(v987) = L"0.00";
    right[0] = 8;
    __vbaVarDup(value, right);
    rtcVarFromFormatVar(source, *(void **)(v11 + 1116), value, 1, 1);
    v914 = *v913;
    v915 = __vbaStrVarVal(&string, source);
    v916 = v914;
    v917 = v981;
    v918 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v916 + 84))(v981, (unsigned int)v915);
    __asm { fnclex }
    if ( v918 < 0 )
      v10(v918, v917, dword_4507F0, 84);
    __vbaFreeStr(&string);
    __vbaFreeObjList(2, &object, &v995);
    __vbaFreeVarList(2, value, source);
    LODWORD(v987) = 10;
    right[0] = 2;
    v985 = 10;
    v984[0] = 2;
    v919 = __vbaVarDiv(value, right, *(void **)(v11 + 1116));
    v920 = __vbaVarInt(source, v919);
    v921 = __vbaVarMul(left, v984, v920);
    __vbaVarMove(*(void **)(v11 + 5008), v921);
    v987 = -9999.9;
    right[0] = 32773;
    if ( __vbaVarTstLt(right, *(void **)(v11 + 1116)) != 0 )
    {
      v922 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 896))((void *)v11);
      v923 = __vbaObjSet(&object, v922);
      v924 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v923 + 64))(
               v923,
               1u,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v924 < 0 )
        v10(v924, v923, dword_452168, 64);
      v925 = v995;
      v926 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 188))(v995, 0);
      __asm { fnclex }
      if ( v926 >= 0 )
        goto LABEL_843;
    }
    else
    {
      v987 = 99999.89999999999;
      right[0] = 32773;
      if ( __vbaVarTstGt(right, *(void **)(v11 + 1116)) == 0 )
      {
        v930 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 896))((void *)v11);
        v931 = __vbaObjSet(&object, v930);
        v932 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v931 + 64))(
                 v931,
                 1u,
                 (unsigned int)&v995);
        __asm { fnclex }
        if ( v932 < 0 )
          v10(v932, v931, dword_452168, 64);
        v933 = (int *)v995;
        v981 = v995;
        v985 = (int)&dword_4521A8;
        v984[0] = 8;
        __vbaVarDup(format, v984);
        LODWORD(v987) = 10;
        right[0] = 2;
        v934 = __vbaVarSub(value, *(void **)(v11 + 5008), *(void **)(v11 + 1116));
        v935 = __vbaVarMul(source, right, v934);
        __vbaVarMove(left, v935);
        rtcVarFromFormatVar(v988, left, format, 1, 1);
        v936 = *v933;
        LOWORD(v937) = __vbaI2Var(v988);
        v938 = v936;
        v939 = v981;
        v940 = (*(unsigned int (__stdcall **)(void *, unsigned int))(v938 + 188))(v981, v937);
        __asm { fnclex }
        if ( v940 < 0 )
          v10(v940, v939, dword_452178, 188);
        __vbaFreeObjList(2, &object, &v995);
        __vbaFreeVarList(3, left, format, v988);
        goto LABEL_892;
      }
      v927 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 896))((void *)v11);
      v928 = __vbaObjSet(&object, v927);
      v929 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v928 + 64))(
               v928,
               1u,
               (unsigned int)&v995);
      __asm { fnclex }
      if ( v929 < 0 )
        v10(v929, v928, dword_452168, 64);
      v925 = v995;
      v926 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 188))(v995, 0x63u);
      __asm { fnclex }
      if ( v926 >= 0 )
        goto LABEL_843;
    }
    v10(v926, v925, dword_452178, 188);
    goto LABEL_843;
  }
  v877 = (void *)(*(unsigned int (__stdcall **)(void *))(v876 + 896))((void *)v11);
  v878 = (int *)v786(&object, v877);
  v879 = *v878;
  v982 = v878;
  v880 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v879 + 64))(v878, 1u, (unsigned int)&v995);
  __asm { fnclex }
  if ( v880 < 0 )
    v10(v880, v982, dword_452168, 64);
  v981 = v995;
  v881 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 124))(v995, 0);
  __asm { fnclex }
  if ( v881 < 0 )
    v10(v881, v981, dword_452178, 124);
  __vbaFreeObjList(2, &object, &v995);
  v882 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
  v883 = (int *)v786(&object, v882);
  v884 = *v883;
  v982 = v883;
  v885 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v884 + 64))(v883, 1u, (unsigned int)&v995);
  __asm { fnclex }
  if ( v885 < 0 )
    v10(v885, v982, dword_452168, 64);
  v981 = v995;
  v886 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 108))(
           v995,
           (unsigned int)&loc_FF00FA + 5);
  __asm { fnclex }
  if ( v886 < 0 )
    v10(v886, v981, dword_4507F0, 108);
  __vbaFreeObjList(2, &object, &v995);
  v887 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1136))((void *)v11);
  v888 = (int *)v786(&object, v887);
  v889 = *v888;
  v982 = v888;
  v890 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(v889 + 64))(v888, 1u, (unsigned int)&v995);
  __asm { fnclex }
  if ( v890 < 0 )
    v10(v890, v982, dword_452168, 64);
  v981 = v995;
  v891 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(v995, (unsigned int)&off_4859E0);
  __asm { fnclex }
  if ( v891 < 0 )
    v10(v891, v981, dword_4507F0, 84);
  __vbaFreeObjList(2, &object, &v995);
  v892 = (void *)(*(unsigned int (__stdcall **)(void *))(*(_DWORD *)v11 + 1128))((void *)v11);
  v893 = v786(&object, v892);
  v894 = (*(unsigned int (__stdcall **)(void *, unsigned int, unsigned int))(*(_DWORD *)v893 + 64))(
           v893,
           1u,
           (unsigned int)&v995);
  __asm { fnclex }
  if ( v894 < 0 )
    v10(v894, v893, dword_452168, 64);
  v874 = v995;
  v875 = (*(unsigned int (__stdcall **)(void *, unsigned int))(*(_DWORD *)v995 + 84))(v995, (unsigned int)&off_485A0C);
LABEL_841:
  __asm { fnclex }
  if ( v875 < 0 )
    v10(v875, v874, dword_4507F0, 84);
LABEL_843:
  __vbaFreeObjList(2, &object, &v995);
LABEL_892:
  __vbaVarCopy((void *)(v11 + 84), (void *)(v11 + 68));
  for ( i = 1; i <= v998; ++i )
  {
    v941 = 16 * i;
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4692) + 16 * i - 16), (void *)(*(_DWORD *)(v11 + 472) + 16 * i - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4720) + v941 - 16), (void *)(*(_DWORD *)(v11 + 1116) + v941 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4748) + v941 - 16), (void *)(*(_DWORD *)(v11 + 360) + v941 - 16));
  }
  v942 = *(_DWORD *)(v11 + 448);
  i = 1;
  *(_DWORD *)(v11 + 452) = v942;
  *(_DWORD *)(v11 + 1484) = *(_DWORD *)(v11 + 1444);
  *(_DWORD *)(v11 + 1488) = *(_DWORD *)(v11 + 1448);
  *(_DWORD *)(v11 + 1492) = *(_DWORD *)(v11 + 1452);
  *(_DWORD *)(v11 + 1496) = *(_DWORD *)(v11 + 1456);
  *(_DWORD *)(v11 + 1500) = *(_DWORD *)(v11 + 1460);
  *(_DWORD *)(v11 + 1504) = *(_DWORD *)(v11 + 1464);
  *(_DWORD *)(v11 + 1508) = *(_DWORD *)(v11 + 1468);
  *(_DWORD *)(v11 + 1512) = *(_DWORD *)(v11 + 1472);
  *(_DWORD *)(v11 + 1516) = *(_DWORD *)(v11 + 1476);
  *(_DWORD *)(v11 + 1520) = *(_DWORD *)(v11 + 1480);
  *(_DWORD *)(v11 + 1556) = *(_DWORD *)(v11 + 1524);
  *(_DWORD *)(v11 + 1560) = *(_DWORD *)(v11 + 1528);
  *(_DWORD *)(v11 + 1564) = *(_DWORD *)(v11 + 1532);
  *(_DWORD *)(v11 + 1568) = *(_DWORD *)(v11 + 1536);
  *(_DWORD *)(v11 + 1572) = *(_DWORD *)(v11 + 1540);
  *(_DWORD *)(v11 + 1576) = *(_DWORD *)(v11 + 1544);
  *(_DWORD *)(v11 + 1580) = *(_DWORD *)(v11 + 1548);
  *(_DWORD *)(v11 + 1584) = *(_DWORD *)(v11 + 1552);
  while ( 1 )
  {
    v943 = v998;
    if ( i > v998 )
      break;
    v944 = 16 * i;
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3048) + 16 * i - 16), (void *)(*(_DWORD *)(v11 + 2768) + 16 * i - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3076) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2796) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3104) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2824) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3132) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2852) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3160) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2880) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3244) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2964) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3272) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2992) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3300) + v944 - 16), (void *)(*(_DWORD *)(v11 + 3020) + v944 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3216) + v944 - 16), (void *)(*(_DWORD *)(v11 + 2936) + v944 - 16));
    ++i;
  }
  __vbaVarCopy(*(void **)(v11 + 3188), *(void **)(v11 + 2908));
  __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3188) + 16), (void *)(*(_DWORD *)(v11 + 2908) + 16));
  if ( v943 == 3 )
  {
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3188) + 32), (void *)(*(_DWORD *)(v11 + 2908) + 32));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 3188) + 48), (void *)(*(_DWORD *)(v11 + 2908) + 48));
  }
  __vbaVarCopy((void *)(v11 + 996), (void *)(v11 + 980));
  __vbaStrCopy((void **)(*(_DWORD *)(v11 + 532) + 4), *(void **)(*(_DWORD *)(v11 + 504) + 4));
  __vbaStrCopy((void **)(*(_DWORD *)(v11 + 532) + 8), *(void **)(*(_DWORD *)(v11 + 504) + 8));
  __vbaStrCopy((void **)(*(_DWORD *)(v11 + 532) + 12), *(void **)(*(_DWORD *)(v11 + 504) + 12));
  __vbaStrCopy((void **)(*(_DWORD *)(v11 + 532) + 16), *(void **)(*(_DWORD *)(v11 + 504) + 16));
  __vbaStrCopy((void **)(*(_DWORD *)(v11 + 532) + 20), *(void **)(*(_DWORD *)(v11 + 504) + 20));
  __vbaVarCopy(*(void **)(v11 + 4636), *(void **)(v11 + 4116));
  __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4636) + 16), (void *)(*(_DWORD *)(v11 + 4116) + 16));
  for ( i = 1; ; ++i )
  {
    v945 = v998;
    if ( i > v998 )
      break;
    v946 = 16 * i;
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4384) + 16 * i - 16), (void *)(*(_DWORD *)(v11 + 3920) + 16 * i - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4496) + v946 - 16), (void *)(*(_DWORD *)(v11 + 3948) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4412) + v946 - 16), (void *)(*(_DWORD *)(v11 + 4004) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4524) + v946 - 16), (void *)(*(_DWORD *)(v11 + 4060) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4440) + v946 - 16), (void *)(*(_DWORD *)(v11 + 4032) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4552) + v946 - 16), (void *)(*(_DWORD *)(v11 + 4088) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4468) + v946 - 16), (void *)(*(_DWORD *)(v11 + 4144) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4580) + v946 - 16), (void *)(*(_DWORD *)(v11 + 4172) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4608) + v946 - 16), (void *)(*(_DWORD *)(v11 + 3892) + v946 - 16));
    __vbaVarCopy((void *)(*(_DWORD *)(v11 + 4664) + v946 - 16), (void *)(*(_DWORD *)(v11 + 3976) + v946 - 16));
  }
  v947 = *(_WORD *)(v11 + 148);
  i = 1;
  *(_WORD *)(v11 + 150) = v947;
  *(_WORD *)(v11 + 154) = *(_WORD *)(v11 + 152);
  *(_WORD *)(v11 + 158) = *(_WORD *)(v11 + 156);
  v977 = 4 * v945;
  while ( i <= v977 )
  {
    v948 = 16 * i;
    __vbaVarCopy((void *)(16 * i + *(_DWORD *)(v11 + 4776)), (void *)(16 * i + *(_DWORD *)(v11 + 4228)));
    __vbaVarCopy((void *)(v948 + *(_DWORD *)(v11 + 4832)), (void *)(v948 + *(_DWORD *)(v11 + 4284)));
    __vbaVarCopy((void *)(v948 + *(_DWORD *)(v11 + 4804)), (void *)(v948 + *(_DWORD *)(v11 + 4256)));
    __vbaVarCopy((void *)(v948 + *(_DWORD *)(v11 + 4860)), (void *)(v948 + *(_DWORD *)(v11 + 4312)));
    ++i;
  }
  __vbaFreeStr(&out);
  return result;
}

