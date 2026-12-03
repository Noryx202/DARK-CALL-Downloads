// Developed by cilism and enviuz

// Credits:
// Elbasedd - His "bot sauce" helped with bot ranks.
// RyGuy2Cool - Inspired me to actually study GSC.
// The Community - For inspiring me to make a GSC that solves a problem everyone has wanted a fix to.
// Testers! - Eeffoc, AKAJay, Vanguard, AceAdxm, JoelCantCode, Laura, and everyone who played it.

// =====================================================================================
//  CONFIG — MOD DE BOTS AMÉLIORÉ (aim, niveaux de difficulté, types de bots)
//  Ajouté par-dessus le mod d'origine de cilism et enviuz. Toutes les valeurs réglables
//  sont ici. Original sauvegardé dans backup_originaux/iw10.gsc.
// =====================================================================================
bot_mod_config()
{
    // -------------------------------------------------------------------------------
    // 1. NIVEAU DE DIFFICULTÉ  <<< LA SEULE VALEUR À CHANGER >>>
    //    0 = Recrue | 1 = Normal | 2 = Vétéran | 3 = Élite
    // -------------------------------------------------------------------------------
    level.botmod_difficulte = 1;

    // Optionnel : changer le niveau en jeu depuis la console, sans éditer ce fichier.
    //    bot_niveau 0..3  -> remplace la valeur ci-dessus (pour les bots qui réapparaissent)
    //    bot_niveau -1    -> utilise la valeur ci-dessus (par défaut)
    setdvarifuninitialized( "bot_niveau", -1 );

    // -------------------------------------------------------------------------------
    // 2. AIM GLOBAL
    // -------------------------------------------------------------------------------
    // Amélioration légère de l'aim (0.12 = 12 %) : réduit l'imprécision et le temps de réaction.
    level.botmod_bonus_aim = 0.12;
    // Variation propre à chaque bot (0.10 = +/- 10 %) pour que tous ne visent pas pareil.
    level.botmod_variation_bot = 0.10;
    // Garde-fous « humains » : imprécision minimale et temps de réaction minimal (ms).
    // Les bots ne sont jamais parfaits, même en Élite.
    level.botmod_imprecision_plancher = 0.06;
    level.botmod_reaction_plancher = 60;
    // 1 = les anciens dvars vpn_lobby et realistic_bot_difficulty gardent la priorité s'ils
    //     sont activés (comportement d'origine). 0 = toujours utiliser les niveaux ci-dessous.
    level.botmod_respecter_anciens_modes = 1;

    // -------------------------------------------------------------------------------
    // 3. NIVEAUX (noms modifiables)
    //    bot_mod_niveau( nom, préréglage moteur, imprécision min, imprécision max,
    //                    réaction ms, vitesse de visée, vitesse de visée ADS,
    //                    distance de tir à la hanche, % de chance de chasser, intervalle de traque s )
    //    Les imprécisions et la réaction sont ensuite réduites par level.botmod_bonus_aim.
    //    « Normal » = profil réaliste d'origine du mod (0.25 / 0.50, vitesse 10) + bonus.
    // -------------------------------------------------------------------------------
    level.botmod_niv = [];
    level.botmod_niv[0] = bot_mod_niveau( "Recrue",  "regular",  1.20, 2.00, 320,  5,  5,  50,  40, 1.5 );
    level.botmod_niv[1] = bot_mod_niveau( "Normal",  "hardened", 0.25, 0.50, 220, 10, 10,  50, 100, 1.0 );
    level.botmod_niv[2] = bot_mod_niveau( "Veteran", "veteran",  0.17, 0.36, 150, 11, 11, 100, 100, 0.75 );
    level.botmod_niv[3] = bot_mod_niveau( "Elite",   "veteran",  0.10, 0.25,  95, 12, 12, 150, 100, 0.5 );

    // -------------------------------------------------------------------------------
    // 4. TYPES DE BOTS (tirage aléatoire pondéré, gardé pendant toute la partie)
    //    bot_mod_type( nom, poids %, comportement hors combat, mode de chasse,
    //                  rayon de chasse, distance « trop proche » (riposte directe),
    //                  multiplicateur de réaction, multiplicateur d'imprécision,
    //                  tir à la hanche (-1 = celui du niveau), sprint en chasse (0/1),
    //                  sauts et accroupis en tirant (0/1), rayon de réanimation )
    //    Comportements hors combat : "camper", "sniper", "rush", "escorte", "contourne", "aucun"
    //    Modes de chasse : "direct" (fonce), "garde" (tient l'angle), "contourne" (prend de côté)
    // -------------------------------------------------------------------------------
    level.botmod_types = [];
    level.botmod_types[level.botmod_types.size] = bot_mod_type( "Campeur",   15, "camper",    "garde",     2500,  700, 0.90, 1.00,  -1, 0, 0, 3000 );
    level.botmod_types[level.botmod_types.size] = bot_mod_type( "Rusher",    20, "rush",      "direct",  999999,    0, 0.95, 1.10, 300, 1, 1, 3000 );
    level.botmod_types[level.botmod_types.size] = bot_mod_type( "Sniper",    10, "sniper",    "garde",     7000,  600, 1.00, 0.85,  25, 0, 0, 2500 );
    level.botmod_types[level.botmod_types.size] = bot_mod_type( "Flanker",   15, "contourne", "contourne", 999999,  0, 1.00, 1.00,  -1, 1, 1, 3000 );
    level.botmod_types[level.botmod_types.size] = bot_mod_type( "Support",   15, "escorte",   "direct",    3500,    0, 1.00, 1.00,  -1, 1, 1, 8000 );
    level.botmod_types[level.botmod_types.size] = bot_mod_type( "Equilibre", 25, "aucun",     "direct",  999999,    0, 1.00, 1.00,  -1, 1, 1, 4000 );

    // Armes cohérentes avec le type (morceaux de nom d'arme cherchés dans les listes d'origine du mod).
    // Liste vide = arme aléatoire comme avant. Aucune arme n'est ajoutée : on filtre les listes existantes.
    bot_mod_type_armes( "Campeur", [ "_ar_", "_mg_" ], [] );
    bot_mod_type_armes( "Rusher",  [ "_sm_" ], [] );
    bot_mod_type_armes( "Sniper",  [ "_sn_" ], [ "_sm_" ] );
    bot_mod_type_armes( "Flanker", [ "_sm_", "_ar_" ], [] );
    bot_mod_type_armes( "Support", [ "_ar_", "_mg_" ], [] );
    // % de chance qu'un bot prenne une arme de son type (le reste du temps : aléatoire comme avant).
    level.botmod_chance_arme_type = 85;

    // Forcer un type pour les nouveaux bots (pour tester), nom exact sans accent :
    //    bot_type_force Campeur | Rusher | Sniper | Flanker | Support | Equilibre   (vide = tirage normal)
    setdvarifuninitialized( "bot_type_force", "" );

    // -------------------------------------------------------------------------------
    // 5. RÉGLAGES DES COMPORTEMENTS
    // -------------------------------------------------------------------------------
    // Campeur : distance du poste (autour de sa position) et durée sur un poste (s).
    level.botmod_camp_dist_min = 300;
    level.botmod_camp_dist_max = 1200;
    level.botmod_camp_duree_min = 40;
    level.botmod_camp_duree_max = 90;
    // Sniper : distance du poste, durée max sur un poste (s), tirs avant de changer de position.
    level.botmod_sniper_dist_min = 800;
    level.botmod_sniper_dist_max = 2500;
    level.botmod_sniper_duree_max = 45;
    level.botmod_sniper_tirs_avant_bouger = 4;
    // Flanker : décalage latéral (unités) quand il contourne, et distance où il attaque direct.
    level.botmod_flank_decalage = 900;
    level.botmod_flank_distance_attaque = 1000;
    // Support : distance à laquelle il rejoint un coéquipier, et distance max de recherche.
    level.botmod_support_distance_suivi = 500;
    level.botmod_support_recherche_max = 6000;
    // Période (s) de mise à jour des comportements hors combat (plus haut = moins de calculs).
    level.botmod_periode_comportement = 2.0;
    // 1 = affiche le type de chaque bot dans le coin de l'écran à son apparition (débogage).
    setdvarifuninitialized( "bot_type_debug", 0 );
}

bot_mod_niveau( var_nom, var_base, var_min, var_max, var_reaction, var_vitesse, var_vitesse_ads, var_hanche, var_chasse, var_intervalle )
{
    var_n = spawnstruct();
    var_n.nom = var_nom;
    var_n.base = var_base;
    var_n.min_inacc = var_min;
    var_n.max_inacc = var_max;
    var_n.reaction = var_reaction;
    var_n.vitesse = var_vitesse;
    var_n.vitesse_ads = var_vitesse_ads;
    var_n.hanche = var_hanche;
    var_n.chasse_chance = var_chasse;
    var_n.intervalle = var_intervalle;
    return var_n;
}

bot_mod_type( var_nom, var_poids, var_comportement, var_chasse, var_rayon, var_proche, var_mult_reaction, var_mult_inacc, var_hanche, var_sprint, var_saut_tir, var_rayon_reanimation )
{
    var_t = spawnstruct();
    var_t.nom = var_nom;
    var_t.poids = var_poids;
    var_t.comportement = var_comportement;
    var_t.mode_chasse = var_chasse;
    var_t.rayon_chasse = var_rayon;
    var_t.distance_proche = var_proche;
    var_t.mult_reaction = var_mult_reaction;
    var_t.mult_inacc = var_mult_inacc;
    var_t.hanche = var_hanche;
    var_t.sprint = var_sprint;
    var_t.saut_tir = var_saut_tir;
    var_t.rayon_reanimation = var_rayon_reanimation;
    var_t.armes_principales = [];
    var_t.armes_secondaires = [];
    return var_t;
}

bot_mod_type_armes( var_nom, var_principales, var_secondaires )
{
    foreach ( var_t in level.botmod_types )
    {
        if ( var_t.nom == var_nom )
        {
            var_t.armes_principales = var_principales;
            var_t.armes_secondaires = var_secondaires;
        }
    }
}
// ================================ FIN DE LA CONFIG ===================================


init()
{
    bot_mod_config(); // [MOD] charge le bloc CONFIG (en haut du fichier)
    ch6ogw31x8ijz5un1f7sn = "i";
    l3uiemuj532n4v6upip = "y";
    s3kd5ckiwndeaunsogm2g = "s";
    b524wbar4hgl9cctxn0s = "a";
    dqlbjp82wxq4pgr8 = "a";
    n4dng2zvc0vftnfrx9f0jw = "t";
    ynj9pgnn1rwf8h5jytoamm = "o";
    mny6gzcuj0i8t0hqq6q28vwl = "n";
    omyc91lbtj4fkt16mhiy = "r";
    iev21pfvxut15ry2d7ksln9y = "u";
    cuwk59yw4lth03dbadjqe21a = "r";
    go1jlonvrunyb8pp1j9n = "r";
    k47bj19er5rr4u2l = "i";
    a48ojl5vctyfx6n05b1 = "k";
    r4akthugo9zrtxswaro18 = "n";
    v51p5cxnbtmqhsfoc9w = "t";
    hgdxq6xrwq0coioeug18eh = "o";
    txfx0ry4isxvcszlk638a = "a";
    tsbfqiyh0c1p09qyif = "b";
    nigfsbhky6kgovcr = "o";
    x3p1v3w05ykcb1dsys = "b";
    lwlv5qqb5p6c4kuxcdi = "y";
    xb8o9i17m9tadt7uj = "p";
    psx5ocwoo5frzn82a = "o";
    skkzpqwc5z5lnsyo68 = "y";
    lmndixrg8z3fsk0id4rcf5 = "e";
    qxp4i236cj3xblkjc = "a";
    dqfcz2qo00l78hg4if2n = "o";
    tivu3m16p29481qta1n = "p";
    kxmgl6eqyhfxke1wr19ue9tq = "a";
    eiki5ioyqp20ysbeqvihl4 = "m";
    dlt1o6g38b8bm53ek2k = "l";
    qqvq32mutc56sdf16qijmtt = "t";
    rl2nlwoduj7e6kmg = "o";
    lcvvx9luio0ce9us = "l";
    uwt8amyjtgxjhnc234lg = "s";
    t9cts3zlrr2sgvq099 = "i";
    hpukmnfe892o1gv7ib9 = "e";
    k2ghzdbmzf3lydeh = "l";
    ilnhobgwaj7082ru = "m";
    ql5i59eq3bef87t7b = "s";
    nyt6gorih2fdle405q6yhhv = "p";
    h3dtcl9pegaidrq5rt = "a";
    w958a0amgs4p5p6ouvyn9m = "s";
    labt68v7tyrepds99pgysy43 = "a";
    h1sz2r52vmyndknzts5 = "e";
    l8bvtp0s4g71xbkwlp9euz0 = "_";
    f8u3u0aj5uyghkubog = "s";
    cixn7zrcgqv1ekgj0eniu = "_";
    riavadgycqaxu5k0gcxl3op = "_";
    o6x7krkxjhrkh4k5lx5sms = "g";
    stin17gnb85bjn1gd2bffw = "a";
    jlijnnhwl4f5vd26 = "o";
    f8dc7ye5nmgqcmm0i3 = "i";
    wsilx2ft1czkzr8qw82mokw = "g";
    gs66loxowztloi5h9ka1m = "r";
    hkntzwbfkmay4hgyi = "o";
    bbr7ndfx4cc2xvmgc = "r";
    na0o5rchjfrvdjh8kqcb = "v";
    y68kxq9qqmezsrh1yagyjy = "t";
    pvgoc9ms4labbq0xdhl59sq = "l";
    x3cw5u4b28kpmw05vx4 = "_";
    ewtair5s3x42xhrj3krp35n = "s";
    wap4x1dk8re5jtbx6tcgnlw3 = "_";
    rr4z4rtiaat807emp2o59qx = "p";
    mrfct844onai5v2p0tk8 = "a";
    mdakw3072vnhrr8gy = "m";
    s5o2hweyin5wu9jgtw = "r";
    b3nyp3jgnxn9gesneifhl2 = "o";
    xhlpvycs46fqo47r9h1u1f = "o";
    kvrlwy884mh4y6evbmvi7lnn = "b";
    c8rxthzvpdu2tpojst7j7 = "u";
    zsd6lhyamxvvwxa0e2q4mh7 = "a";
    pjq86732nksavxrfan33g = "b";
    f46655qdwgmed83mnic3zg = "s";
    w8r2rwy78m3ll6iyq1i3n7 = "d";
    aufhxmwazgy6htol22 = "g";
    txzlsoxl7kk14u3a = "g";
    jwppueh90lrfewmsdjd3 = "i";
    ruiix4mfl20920u6jenr = "b";
    ma0ud6ar8y8n5rfrtk = "l";
    w9cklnhdvc58s4arf = "r";
    uvz0kkoawcdcsnbskra6nd7b = "b";
    vbkx4w7ulkeyd4xo9zc = "e";
    wjzx5an20b0a27r9kk4j = "e";
    pq8t6akw94lirkweld = "o";
    mme05wkzmdrxn01mdnw = "t";
    a0isc1om1l4y21hafxse609 = "o";
    ieecf78t814549w4cib6tlrs = "o";
    o74k6ewytr37kpbswsh8t = "l";
    y3kqunb9vqsoxnqjj61nyy7 = "e";
    n2ddqfchp3hq6jttgjxdhs7q = "_";
    mx0f1xk8x8n7dof41nwy0k = "l";
    wtq2fanynbh6q8zi0z73sjc = "e";
    iaba8ony00kor5eb5s6aox = "l";
    jb1q2s9ih3aafar45 = "o";
    ga4sdypr19jwgylo = "n";
    lv59k2ndvfr4763nqdq0hb = "i";
    ylpnm459pnjqvzzwfqs7l = "b";
    tn4j5341ftwsaatuvozni84 = "a";
    jp7vt968llxb6qn8ydqby1s = "f";
    z22ibuchnakvk686doea3i0 = "b";
    v3odkagqv7kgzlcjku6si = "m";
    t7jsvq83b09jklhxvzxzmq = "s";
    drctu2pl7vd8hd2zxub9a4a = "i";
    p68gxpepq06039xgbz = "_";
    mxsj8fvj5xntlzpz6 = "b";
    ivqcjb0r4srh40cr71 = "t";
    spz9xi23tuk9ifjew9 = "l";
    okecsfzb0zqe181by4s0r02 = "n";
    r2bylhxderdevobpzzi01p = "i";
    ly9shy9b34lhtzmqrv4 = "a";
    a0ihdcltfga5pp1r99x = "f";
    fjvpp86egqyg4owkzx4c = "i";
    oz9gbvalxtnw748mz = "g";
    mjbuiqgi4qvp5qm7 = "c";
    uu79qasl1rbd4iy2np = "s";
    koagcr3e9c2pqb5d3dn7g = "t";
    salk9rtzvsng3noc = "s";
    x7ctub5qzcdovjgb = "g";
    oalyjob8yjprsa51x = "d";
    ij76oh8kmdqye935pl = "o";
    pzbf9p06n7amciw6cbx = "l";
    ntejbrri5enwqpjk7g1 = "i";
    czwxomgm68yzd2o9e4z9i = "t";
    ub9zh7etlpbxxaubsplt4z = "o";
    d7f07sb1m3raf6iigdf7 = "l";
    v7x3d9uw80if8uwv0h7yj21 = "r";
    hjppeblueyy6klemkwkzpp = "v";
    x224jorbnuq646mdmhlsbe = "_";
    f2q5fp8rdc6bdot8bwhryr4m = "n";
    ntg1lnmp9ncbj6073a0i9vl5 = "e";
    e4yjfusy0ua9q5ci = "b";
    q54z8nh5fuss47akr21l7iok = "i";
    olqzfves6uv1w3tqh = "s";
    ffm9g3hlgmtlqrlc17of0om = "v";
    wu0zd1p1468et0omnvmg = "g";
    x8rq1ycly8qht5ck8lskrkc8 = "a";
    cpnnoz4hej65tjimkzi6mx = "s";
    zii10zksgee5ujuxnxbil = "i";
    oga7kht8skcr925jngzsw01o = "_";
    cea43airk5e99cwtfwy = "v";
    wojib9de4m4qpvmitb0t = "e";
    cop8tug314vqe4qmp = "f";
    ybyxunwoixm7n4ho1 = "c";
    cx9fyg1kak1l2npdyn9r = "b";
    uf8xazqirgwvvtiu05lq5v = "k";
    mpax96uegab3foiyo = "o";
    tgdthof0z8k52u4vc726 = "s";
    fnqwsqa4776dtjqz = "p";
    t462e279kzb3h24a = "h";
    tm1huiw5cikpwtcj88t3j8b = "e";
    ewqpzox4u9jor8a308tck = "s";
    wt15bcg881p31co4bcqyy2nk = "p";
    s4v054p9c6fc6yktx = "e";
    dg4127ev0sv239sdxvz = "r";
    s4kvh9y48dhuhbemx = "n";
    lig48dilvx0fmb5r = "_";
    uru6wshj8qy1f44kp = "_";
    rskfw86ngdg5om8m7t = "g";
    lfs6nj70q7tdgjvd = "f";
    muwvp9byqo99l79w8uhg8827 = "m";
    uyva16bowec947evf7 = "i";
    lhx3ym78dobgl0gnq = "_";
    d4s7nvusseh5svle7tf8is = "t";
    g18aauav15j7fw6ayrpf8be = "o";
    zaovh3jswt4gl9789mqej = "o";
    j4p41h7v5kbn1o7pb5olvia = "o";
    quhjnki19uih5j9ium2 = "d";
    d3j4qbb625aptlwxrzzj = "u";
    dhqgx1mxu2q9dvduwl = "n";
    pbr37fotvbj072ib9bn = "a";
    pigkstvq9k3h8wxc = "e";
    nb4c3459zhjdlu5fzu5symtw = "j";
    czqf79no58ws74o228 = "e";
    zt0i3d4bl472i36ts048 = "a";
    km9p4b5hn7hi6u2g = "b";
    fmklwc8i1tsahnklmjwq = "l";
    lifgcn8fd188t3tuhwup9sob = "o";
    whwsvitbdu86o444 = "b";
    zzwx42rrpepoh79k = "g";
    d20rot9k9z6zn15324 = "t";
    u7eas00bnackqeaecif2 = "n";
    g9djg1nb43o92cw0cr = "f";
    e20j34axmspp8gic6 = "b";
    z9jzq9bvyyl1f62wuuvsh = "n";
    ddpu5cua9uswpf4yta = "_";
    nkco1rhb3rjlnvaheu = "b";
    m0cusq0kmu6v2u88xhlu = "a";
    mlw6zzp965pr382tgkkb = "_";
    z4vzjch46w475r9y77p9r = "j";
    ooa8srgzx8q0npfypu = "n";
    ircc9sasmlabtb11asa4qth = "e";
    kiqfw27905kyxqm65anmc = "o";
    lyjibovysuyob2mvnpl = "s";
    jdr7xye54aecr511sm8fi = "_";
    auh129qerick8xffsijnv = "r";
    hp97tlm7ao8b7h8j8ibr8e = "o";
    re2uvuddy41g7vxnmt8 = "v";
    djkzigje6kusgs7u = "r";
    pkd0zxisn6yovmej48kax = "t";
    trwh1secbfbxpm9qgi = "s";
    lkz75f0sgyl2ls13 = "c";
    u4yu5q3qtohu76bbelo2g = "y";
    nch1ff3tryv9teyor6p = "c";
    gwwx2x05wi6t8qwcysg = "t";
    ywptt0ffkcvmu4xl7boe7 = "a";
    cqu3d1xmzbmd2zq87 = "i";
    d1rulz4g8rbq817s = "_";
    hrmqk21egh4oloayu7bdstac = "i";
    bs5luvj8ltdzdyngyjyk = "n";
    orxbgwgzr5o31mykkvcste = "o";
    m5stvtaolp7x0t50vwtgewa = "c";
    hc55a3n7htr9gisvlswqkn9 = "n";
    c7zlxmts8hb0hx0c80u9c2 = "l";
    bufyxgip6hjwh6a2s = "_";
    lb1etgodv9gvim6pcv9fagf = "u";
    avbz29xivk8u27dwb2kg2lp2 = "t";
    m9w9y3labostl6x6 = "b";
    scpbdt5swcc2urudbq39xy = "b";
    i1c96vzv79as7ze4mgohdz = "u";
    upf1cry70x6p9ep7dg1qx73y = "e";
    l46b6iuu44q3c55lpjqfk = "t";
    ni4pwt0ah1fdoc233nzf6kvy = "s";
    tu86u59r61om9z4g = "i";
    z5fm6qz3w1jw6bq2qme = "h";
    wl7as6i0jitnzdvr = "u";
    de664frmtgmekuzvht0rorkb = "t";
    dz7qgh0zgc0gx9498m7 = "y";
    gelkbr0yj53owii939k0 = "_";
    xzdar4tad8fbml3x = "h";
    zu65plz7so4o2xfun = "c";
    btunztteb9bs1rz35lc7n5 = "e";
    gnig5xms1d2ofjruauv7z9h3 = "c";
    ptsbzv1vhkv44z6pgx = "l";
    plcgcqdq7qpurh626ner = "n";
    yxarkgnlmn7g4cs4gl = "u";
    iuh0lv73uxq24wvn5u = "t";
    unnz1qlo22s9k71v = "d";
    v2twaj7lxs7wmtey1byr5e2 = "t";
    kgmmj7hyqz8cthrc = "r";


    setdvarifuninitialized( auh129qerick8xffsijnv + ircc9sasmlabtb11asa4qth + ywptt0ffkcvmu4xl7boe7 + k2ghzdbmzf3lydeh + tu86u59r61om9z4g + trwh1secbfbxpm9qgi + d20rot9k9z6zn15324 + t9cts3zlrr2sgvq099 + m5stvtaolp7x0t50vwtgewa + n2ddqfchp3hq6jttgjxdhs7q + km9p4b5hn7hi6u2g + xhlpvycs46fqo47r9h1u1f + n4dng2zvc0vftnfrx9f0jw + oga7kht8skcr925jngzsw01o + unnz1qlo22s9k71v + r2bylhxderdevobpzzi01p + jp7vt968llxb6qn8ydqby1s + lfs6nj70q7tdgjvd + q54z8nh5fuss47akr21l7iok + lkz75f0sgyl2ls13 + lb1etgodv9gvim6pcv9fagf + spz9xi23tuk9ifjew9 + v2twaj7lxs7wmtey1byr5e2 + skkzpqwc5z5lnsyo68, 0 );
    setdvarifuninitialized( xb8o9i17m9tadt7uj + o74k6ewytr37kpbswsh8t + mrfct844onai5v2p0tk8 + l3uiemuj532n4v6upip + ntg1lnmp9ncbj6073a0i9vl5 + go1jlonvrunyb8pp1j9n + gelkbr0yj53owii939k0 + dg4127ev0sv239sdxvz + b524wbar4hgl9cctxn0s + bs5luvj8ltdzdyngyjyk + a48ojl5vctyfx6n05b1, 1055 );
    setdvarifuninitialized( fnqwsqa4776dtjqz + iaba8ony00kor5eb5s6aox + labt68v7tyrepds99pgysy43 + lwlv5qqb5p6c4kuxcdi + wjzx5an20b0a27r9kk4j + gs66loxowztloi5h9ka1m + cixn7zrcgqv1ekgj0eniu + nyt6gorih2fdle405q6yhhv + s5o2hweyin5wu9jgtw + h1sz2r52vmyndknzts5 + uwt8amyjtgxjhnc234lg + koagcr3e9c2pqb5d3dn7g + fjvpp86egqyg4owkzx4c + txzlsoxl7kk14u3a + vbkx4w7ulkeyd4xo9zc, 29 );
    setdvarifuninitialized( upf1cry70x6p9ep7dg1qx73y + plcgcqdq7qpurh626ner + h3dtcl9pegaidrq5rt + e4yjfusy0ua9q5ci + dlt1o6g38b8bm53ek2k + pigkstvq9k3h8wxc + t7jsvq83b09jklhxvzxzmq + uf8xazqirgwvvtiu05lq5v + cqu3d1xmzbmd2zq87 + z9jzq9bvyyl1f62wuuvsh + mjbuiqgi4qvp5qm7 + z5fm6qz3w1jw6bq2qme + zt0i3d4bl472i36ts048 + okecsfzb0zqe181by4s0r02 + zzwx42rrpepoh79k + btunztteb9bs1rz35lc7n5, 1 );
    setdvarifuninitialized( e20j34axmspp8gic6 + hp97tlm7ao8b7h8j8ibr8e + iuh0lv73uxq24wvn5u + riavadgycqaxu5k0gcxl3op + z4vzjch46w475r9y77p9r + yxarkgnlmn7g4cs4gl + v3odkagqv7kgzlcjku6si + tivu3m16p29481qta1n + l8bvtp0s4g71xbkwlp9euz0 + uu79qasl1rbd4iy2np + xzdar4tad8fbml3x + ieecf78t814549w4cib6tlrs + a0isc1om1l4y21hafxse609 + pkd0zxisn6yovmej48kax, 1 );
    setdvarifuninitialized( na0o5rchjfrvdjh8kqcb + rr4z4rtiaat807emp2o59qx + ga4sdypr19jwgylo + uru6wshj8qy1f44kp + mx0f1xk8x8n7dof41nwy0k + g18aauav15j7fw6ayrpf8be + kvrlwy884mh4y6evbmvi7lnn + x3p1v3w05ykcb1dsys + u4yu5q3qtohu76bbelo2g, 0 );
    setdvarifuninitialized( w958a0amgs4p5p6ouvyn9m + kiqfw27905kyxqm65anmc + ma0ud6ar8y8n5rfrtk + ij76oh8kmdqye935pl + cea43airk5e99cwtfwy + lyjibovysuyob2mvnpl + czwxomgm68yzd2o9e4z9i + lmndixrg8z3fsk0id4rcf5 + kxmgl6eqyhfxke1wr19ue9tq + ilnhobgwaj7082ru + ewqpzox4u9jor8a308tck, 0 );
    setdvarifuninitialized( dqlbjp82wxq4pgr8 + wu0zd1p1468et0omnvmg + aufhxmwazgy6htol22 + cuwk59yw4lth03dbadjqe21a + wojib9de4m4qpvmitb0t + tgdthof0z8k52u4vc726 + ni4pwt0ah1fdoc233nzf6kvy + hrmqk21egh4oloayu7bdstac + hjppeblueyy6klemkwkzpp + tm1huiw5cikpwtcj88t3j8b + ddpu5cua9uswpf4yta + cx9fyg1kak1l2npdyn9r + orxbgwgzr5o31mykkvcste + avbz29xivk8u27dwb2kg2lp2 + f46655qdwgmed83mnic3zg, 1 );
    setdvarifuninitialized( stin17gnb85bjn1gd2bffw + o6x7krkxjhrkh4k5lx5sms + rskfw86ngdg5om8m7t + w9cklnhdvc58s4arf + s4v054p9c6fc6yktx + s3kd5ckiwndeaunsogm2g + salk9rtzvsng3noc + ntejbrri5enwqpjk7g1 + ffm9g3hlgmtlqrlc17of0om + y3kqunb9vqsoxnqjj61nyy7 + x224jorbnuq646mdmhlsbe + lv59k2ndvfr4763nqdq0hb + mny6gzcuj0i8t0hqq6q28vwl + v51p5cxnbtmqhsfoc9w + czqf79no58ws74o228 + djkzigje6kusgs7u + re2uvuddy41g7vxnmt8 + x8rq1ycly8qht5ck8lskrkc8 + ptsbzv1vhkv44z6pgx, 0 );
    setdvarifuninitialized( tn4j5341ftwsaatuvozni84 + x7ctub5qzcdovjgb + oz9gbvalxtnw748mz + omyc91lbtj4fkt16mhiy + jlijnnhwl4f5vd26 + jdr7xye54aecr511sm8fi + w8r2rwy78m3ll6iyq1i3n7 + hpukmnfe892o1gv7ib9 + mxsj8fvj5xntlzpz6 + i1c96vzv79as7ze4mgohdz + wsilx2ft1czkzr8qw82mokw, 0 );
    setdvarifuninitialized( pjq86732nksavxrfan33g + lifgcn8fd188t3tuhwup9sob + qqvq32mutc56sdf16qijmtt + mlw6zzp965pr382tgkkb + nch1ff3tryv9teyor6p + txfx0ry4isxvcszlk638a + iev21pfvxut15ry2d7ksln9y + d4s7nvusseh5svle7tf8is + ch6ogw31x8ijz5un1f7sn + psx5ocwoo5frzn82a + hc55a3n7htr9gisvlswqkn9, 1 );
    setdvarifuninitialized( ruiix4mfl20920u6jenr + j4p41h7v5kbn1o7pb5olvia + y68kxq9qqmezsrh1yagyjy + wap4x1dk8re5jtbx6tcgnlw3 + k47bj19er5rr4u2l + r4akthugo9zrtxswaro18 + g9djg1nb43o92cw0cr + f8dc7ye5nmgqcmm0i3 + pzbf9p06n7amciw6cbx + p68gxpepq06039xgbz + gnig5xms1d2ofjruauv7z9h3 + m0cusq0kmu6v2u88xhlu + d3j4qbb625aptlwxrzzj + gwwx2x05wi6t8qwcysg + drctu2pl7vd8hd2zxub9a4a + mpax96uegab3foiyo + dhqgx1mxu2q9dvduwl, 1 );
    setdvarifuninitialized( kgmmj7hyqz8cthrc + qxp4i236cj3xblkjc + s4kvh9y48dhuhbemx + quhjnki19uih5j9ium2 + hgdxq6xrwq0coioeug18eh + eiki5ioyqp20ysbeqvihl4 + m9w9y3labostl6x6 + zaovh3jswt4gl9789mqej + mme05wkzmdrxn01mdnw + uvz0kkoawcdcsnbskra6nd7b + ub9zh7etlpbxxaubsplt4z + cpnnoz4hej65tjimkzi6mx + olqzfves6uv1w3tqh, 1 );
    setdvarifuninitialized( fmklwc8i1tsahnklmjwq + pq8t6akw94lirkweld + whwsvitbdu86o444 + nkco1rhb3rjlnvaheu + dz7qgh0zgc0gx9498m7 + lig48dilvx0fmb5r + pbr37fotvbj072ib9bn + c8rxthzvpdu2tpojst7j7 + de664frmtgmekuzvht0rorkb + jb1q2s9ih3aafar45 + cop8tug314vqe4qmp + jwppueh90lrfewmsdjd3 + lcvvx9luio0ce9us + c7zlxmts8hb0hx0c80u9c2, 0);
    setdvar( tsbfqiyh0c1p09qyif + bbr7ndfx4cc2xvmgc + lhx3ym78dobgl0gnq + zii10zksgee5ujuxnxbil + ooa8srgzx8q0npfypu + a0ihdcltfga5pp1r99x + uyva16bowec947evf7 + pvgoc9ms4labbq0xdhl59sq + x3cw5u4b28kpmw05vx4 + ylpnm459pnjqvzzwfqs7l + dqfcz2qo00l78hg4if2n + ivqcjb0r4srh40cr71 + d1rulz4g8rbq817s + f8u3u0aj5uyghkubog + ynj9pgnn1rwf8h5jytoamm + d7f07sb1m3raf6iigdf7 + nigfsbhky6kgovcr + nb4c3459zhjdlu5fzu5symtw + wl7as6i0jitnzdvr + muwvp9byqo99l79w8uhg8827 + wt15bcg881p31co4bcqyy2nk + bufyxgip6hjwh6a2s + zu65plz7so4o2xfun + t462e279kzb3h24a + zsd6lhyamxvvwxa0e2q4mh7 + u7eas00bnackqeaecif2 + ybyxunwoixm7n4ho1 + wtq2fanynbh6q8zi0z73sjc, 1 );

    if ( getdvarint ( v7x3d9uw80if8uwv0h7yj21 + ly9shy9b34lhtzmqrv4 + f2q5fp8rdc6bdot8bwhryr4m + oalyjob8yjprsa51x + b3nyp3jgnxn9gesneifhl2 + mdakw3072vnhrr8gy + z22ibuchnakvk686doea3i0 + rl2nlwoduj7e6kmg + l46b6iuu44q3c55lpjqfk + scpbdt5swcc2urudbq39xy + hkntzwbfkmay4hgyi + ewtair5s3x42xhrj3krp35n + ql5i59eq3bef87t7b, 1 ) == 1 )
    {
        level thread assign_bot_boss();
    }
    
    level.bot_loadouts_active = 0;
    level thread onplayerconnected_botlogic();
    level thread watch_for_endgame();
    level thread custom_loadout_watcher();
    level thread watch_solo_vs_teams();
    level thread bot_lobby_autofill();
}

onplayerconnected_botlogic()
{    iu9b62f109fv420za15rhtz = "c";
    jl56dpm193o1n5tvqy = "d";
    jwdjcg7ff1ap9fh0xmik = "o";
    k9bddxc0zs0gns54j5xn = "e";
    e3j9lr6v08vsxv03gh0r7x = "e";
    nf78rh3nm1cptn5x0ok5ff = "a";
    n6jt7th9orce96w61ij5yh = "c";
    lckd3w76g4b51kyg = "e";
    qra8fl1algf00mvf1 = "d";
    pbpty79k9m9gnpj6w = "m";
    du5bi3j0ivls4q671t12 = "t";
    ixovx0iuk3z57vtfvqmyd9 = "n";
    jiuqhbt1b6gpxft1t1xacqk = "e";
    oar9h0jz00aas03qli = "_";
    jhgjz0lxbgi3y5y9v1 = "e";
    geqici03p0ve53sfwt0n39d = "n";
    yfj9tfx4zgs3q16m = "g";
    odwzpab4j2ncidvd2b0p = "d";
    yhmvvfofbgrwa2sgbvif = "n";


    level endon( yfj9tfx4zgs3q16m + nf78rh3nm1cptn5x0ok5ff + pbpty79k9m9gnpj6w + lckd3w76g4b51kyg + oar9h0jz00aas03qli + k9bddxc0zs0gns54j5xn + ixovx0iuk3z57vtfvqmyd9 + odwzpab4j2ncidvd2b0p + jhgjz0lxbgi3y5y9v1 + qra8fl1algf00mvf1 );

    for (;;)
    {
        level waittill( n6jt7th9orce96w61ij5yh + jwdjcg7ff1ap9fh0xmik + yhmvvfofbgrwa2sgbvif + geqici03p0ve53sfwt0n39d + e3j9lr6v08vsxv03gh0r7x + iu9b62f109fv420za15rhtz + du5bi3j0ivls4q671t12 + jiuqhbt1b6gpxft1t1xacqk + jl56dpm193o1n5tvqy, player );
        player thread watch_regular_spawns();
        player thread watch_infil_jumps();
    }
}

watch_regular_spawns()
{    n5gi18s8qqa26srsw = "g";
    g6kjjusbssu6yqrgs = "c";
    ulh85r1t2z4jwlmm61f6o8f = "d";
    mntnq13nn2f3jbqaddj3l0i7 = "m";
    ntrm85gci2t07bqhyeejxs = "e";
    lykmkab1b7xnlsnfqzmw = "d";
    z0i6s6u0xmye402xiy2 = "t";
    q4avv9mvl9jlq1adl = "c";
    zuxnsr3idq7bha61w = "i";
    lpi0dlq4x3ivs7mrxlb9g = "n";
    w10wlvlduuc38vow3ylfkat = "a";
    v9x5i3amf664vrea2fnv = "n";
    dipt7417qqwa17azm2l3om = "o";
    h8rbrj3x5ptlpwg2kemcw = "n";
    ljiey8ybolmc6hfbjb9j18vi = "e";
    xr4nltutgbfuyy20kp9dddt = "_";
    hi31i5yh0bnv907003tt8 = "e";
    rb47r61llmw29fqj4 = "s";
    hwtfcapdrc8d9it7ht = "e";
    huhjgkutmhgzcmaj1fzy6x = "d";


    self endon( lykmkab1b7xnlsnfqzmw + zuxnsr3idq7bha61w + rb47r61llmw29fqj4 + q4avv9mvl9jlq1adl + dipt7417qqwa17azm2l3om + h8rbrj3x5ptlpwg2kemcw + lpi0dlq4x3ivs7mrxlb9g + ntrm85gci2t07bqhyeejxs + g6kjjusbssu6yqrgs + z0i6s6u0xmye402xiy2 );
    level endon( n5gi18s8qqa26srsw + w10wlvlduuc38vow3ylfkat + mntnq13nn2f3jbqaddj3l0i7 + ljiey8ybolmc6hfbjb9j18vi + xr4nltutgbfuyy20kp9dddt + hi31i5yh0bnv907003tt8 + v9x5i3amf664vrea2fnv + ulh85r1t2z4jwlmm61f6o8f + hwtfcapdrc8d9it7ht + huhjgkutmhgzcmaj1fzy6x );

    if ( isbot( self ) && !isdefined( self.pers_fake_rank ) )
    {
        self.pers_fake_rank = randomintrange( 14, 755 );
        self.pers_fake_prestige = randomintrange( 1, 27 );
    }    

    for (;;)
    {
        self waittill( "spawned_player" );
            self botsetstance( "stand" );
            self botclearscriptgoal();
            self.is_currently_tracking = 0;
            self.is_currently_reviving = 0;

        if ( isbot( self ) )
        {
            self bot_mod_assign_type(); // [MOD] type tiré une fois (avant le loadout)
            self thread force_sweat_rank();
            self thread bot_jump_shoot_tracker();
            self thread bot_aggro_tracker();
            self thread bot_caution_on_respawn();
            self thread sweaty_bot_skins();
            self thread stuckbotfix();
            self thread bot_constant_loops();
            self thread smart_bot_weapon_drop();
            self thread bot_mod_type_behavior(); // [MOD] comportement selon le type
            self thread bot_mod_track_attacker(); // [MOD] riposte au dernier attaquant
            if ( is_wz_mode() )
            {
                self thread bot_regen_tracker(); 
                self thread apply_armor_delayed();
                self thread bot_gas_survival_tracker();
                self thread bot_stim_survival_tracker();
                self thread bot_medic_tracker();
            }
            if ( istrue( self.is_bot_boss ) )
            {
                self scripts\mp\bots\bots_util::bot_set_difficulty( "veteran" );
            }
            else
            {   
                if( level.botmod_respecter_anciens_modes == 1 && getdvarint( "vpn_lobby", 0 ) == 1 ) // [MOD]
                {
                    self scripts\mp\bots\bots_util::bot_set_difficulty( "regular" );
                    self botsetdifficultysetting( "minInaccuracy", 1.5 );
                    self botsetdifficultysetting( "maxInaccuracy", 2.5 );
                    self botsetdifficultysetting( "reactionTime", 250 );
                    self botsetdifficultysetting( "yawSpeed", 4);
                    self botsetdifficultysetting( "pitchSpeed", 4 );
                    self botsetdifficultysetting( "yawSpeedAds", 4 );
                    self botsetdifficultysetting( "pitchSpeedAds", 4 );
                    self botsetdifficultysetting( "meleeReactAllowed", 0 );
                    self botsetdifficultysetting( "throwKnifeChance", 0.01 );
                    self botsetdifficultysetting( "minTimeBetweenBursts", 0 );
                    self botsetdifficultysetting( "maxTimeBetweenBursts", 0 ); 
                }
                else if ( level.botmod_respecter_anciens_modes == 1 && getdvarint ( "realistic_bot_difficulty", 0 ) == 1 ) // [MOD]
                {
                    self scripts\mp\bots\bots_util::bot_set_difficulty( "hardened" );
                    self botsetdifficultysetting( "minInaccuracy", 0.25 );
                    self botsetdifficultysetting( "maxInaccuracy", 0.50 );
                    self botsetdifficultysetting( "fireFromHipDist", 50 );
                    self botsetdifficultysetting( "yawSpeed", 10 );
                    self botsetdifficultysetting( "pitchSpeed", 10 );
                    self botsetdifficultysetting( "yawSpeedAds", 10 );
                    self botsetdifficultysetting( "pitchSpeedAds", 10 );
                    self botsetdifficultysetting( "meleeReactAllowed", 0 );
                    self botsetdifficultysetting( "throwKnifeChance", 0.01 );
                    self botsetdifficultysetting( "minTimeBetweenBursts", 0 );
                    self botsetdifficultysetting( "maxTimeBetweenBursts", 0 ); 
                }
                else
                {
                    // [MOD] Profil par défaut remplacé : niveau de difficulté + type + aim légèrement amélioré.
                    // (les 4 réglages d'origine couteau / mêlée / rafales sont repris dans bot_mod_apply_profile)
                    self bot_mod_apply_profile();
                }
                
            }
        }
        else
        {
            // [MOD] Désactivé : si un autre mod définit level.enableAnnouncer, cette fonction lançait
            // spawn_bots( 200 ) dans une boucle SANS wait -> gel / plantage du jeu.
            // self thread QSipETGTgjVdLcMWudOVYhkXTIpOGWDx();
            self thread max_player_rank();
        }
    }
}

get_player_limit()
{    k68mqg3bbvdoaw868061h84k = "m";
    btvbvkt4rg1ijdpd4tqgh3c = "e";
    mq01z04i91tpq7hr5 = "c";
    hdcqhdwobp3p3wm2w1nrtix5 = "n";
    qo6bozcelir21r9j23u = "a";
    bvlulwq0fivhotnafh840cph = "m";
    s2j44cwkbli6iyfa = "s";
    vkjminvzbn49jyjsulsfm24g = "p";
    lj66fpaz9evtewmz7kta = "e";
    layot9tpjzdsxxazv = "e";
    l893a788zfrhymb7 = "m";
    fvj08v8jcsslmxiy9vq8l2 = "p";
    o03qjgbnzojy0qjfs2 = "a";
    btoalgwdkdcg6wf44 = "4";
    gjh69bllip2p6yisty7a = "_";
    bipi57h5m6mzchzy0pbbg2ab = "p";
    gwa65xcb9f43wbsdmhquahh = "a";


    var_mapname = getdvar( k68mqg3bbvdoaw868061h84k + gwa65xcb9f43wbsdmhquahh + fvj08v8jcsslmxiy9vq8l2 + hdcqhdwobp3p3wm2w1nrtix5 + qo6bozcelir21r9j23u + bvlulwq0fivhotnafh840cph + lj66fpaz9evtewmz7kta, "" );
    if ( var_mapname != l893a788zfrhymb7 + vkjminvzbn49jyjsulsfm24g + gjh69bllip2p6yisty7a + btvbvkt4rg1ijdpd4tqgh3c + s2j44cwkbli6iyfa + mq01z04i91tpq7hr5 + o03qjgbnzojy0qjfs2 + bipi57h5m6mzchzy0pbbg2ab + layot9tpjzdsxxazv + btoalgwdkdcg6wf44 )
    {
        return 0; 
    }
    var_gametype = getdvar( "scr_br_gametype", "" );
    
    if ( var_gametype != "rebirth" && var_gametype != "rebirth_reverse" )
    {
        return 0;
    }
    var_team_size = getdvarint( "scr_br_teamsize", 0 );
    if ( var_team_size == 0 )
    {
        if ( isdefined( level.maxteamsize ) )
        {
            var_team_size = level.maxteamsize;
        }
        else
        {
            var_team_size = 4;
        }
    }
    if ( var_team_size == 1 || var_team_size == 2 )
    {
        return 46; 
    }
    else if ( var_team_size == 3 )
    {
        return 45; 
    }
    else if ( var_team_size == 4 )
    {
        return 40; 
    }

    return 40; 
}

bot_lobby_autofill()
{    cxegk6p3oojhgl49cyyew = "a";
    wtnut0cl43mgs13xqs = "e";
    df12gtaos6j9h7i3l8wfl = "y";
    t0f5czmi08lv53qq1sk496l6 = "b";
    o0ld3hf4mssab9i82ukb = "l";
    ls0eweknecmbc8e2fpb = "l";
    jfp13z3bp267ohcvm = "i";
    r9z3fjrzifhooquvk4 = "e";
    vyjz8j5gi6kdpia6i70a0z0p = "t";
    hmkub3d7t2iutip9u = "g";
    ube93qwnja3zj2fcct9hi = "b";
    qiwdrnimiqlx7zz8pqaykbqo = "_";
    hd5b5kfe3vpth6wbn5ia3 = "f";
    gapozbo4qbrzytuk = "a";
    u4473njxa5snub0bbugfux = "l";
    mk907h5me106k8ql32o9ek = "o";
    wjvo8vkzw25js43skzo = "u";
    f2p8fm6k70z0f4dd55cv = "n";
    kyqzwtvpgmg6e0ed = "o";
    ggh6z8nnpxp9dpmb5002fc = "d";
    v0cml7df8zi5vii4og5 = "_";
    m4ymxkam0je06phe1ou8usp = "d";
    lks72uizhle246u0bz83b = "m";
    dfrxd9il803ohh6953ums7 = "e";


    level endon( hmkub3d7t2iutip9u + gapozbo4qbrzytuk + lks72uizhle246u0bz83b + wtnut0cl43mgs13xqs + qiwdrnimiqlx7zz8pqaykbqo + r9z3fjrzifhooquvk4 + f2p8fm6k70z0f4dd55cv + m4ymxkam0je06phe1ou8usp + dfrxd9il803ohh6953ums7 + ggh6z8nnpxp9dpmb5002fc );
    
    wait 10.0;

    if ( getdvarint( u4473njxa5snub0bbugfux + mk907h5me106k8ql32o9ek + ube93qwnja3zj2fcct9hi + t0f5czmi08lv53qq1sk496l6 + df12gtaos6j9h7i3l8wfl + v0cml7df8zi5vii4og5 + cxegk6p3oojhgl49cyyew + wjvo8vkzw25js43skzo + vyjz8j5gi6kdpia6i70a0z0p + kyqzwtvpgmg6e0ed + hd5b5kfe3vpth6wbn5ia3 + jfp13z3bp267ohcvm + o0ld3hf4mssab9i82ukb + ls0eweknecmbc8e2fpb, 0) == 0)
    {
        return;
    }

    if ( is_plunder_mode() )
    {
        return; 
    }

    for (;;)
    {
        wait 3.0;
        var_target_size = get_player_limit();
        if ( var_target_size == 0 )
        {
            var_target_size = 150;
        }
        
        var_bots = [];
        var_human_count = 0;
        foreach ( player in level.players )
        {
            if ( !isdefined( player ) ) continue;

            if ( isbot( player ) )
            {
                var_bots[ var_bots.size ] = player;
            }
            else
            {
                var_human_count++;
            }
        }
        var_total_players = var_human_count + var_bots.size;
        if ( var_total_players < var_target_size )
        {
            var_needed = var_target_size - var_total_players;
            
            level thread scripts\mp\bots\bots::spawn_bots( var_needed, "autoassign", undefined, undefined, undefined, "Veteran" );
            
            wait 5.0;
        }
        else if ( var_total_players > var_target_size && var_bots.size > 0 )
        {
            var_excess = var_total_players - var_target_size;
            
            for ( i = 0; i < var_excess; i++ )
            {
                if ( isdefined( var_bots[i] ) )
                {
                    kick( var_bots[i] getentitynumber(), "EXE/PLAYERKICKED" );
                }
            }
        }
    }
}

bot_constant_loops()
{    j6dmiyd7haninf560os = "d";
    b5wq1dsxicwodbq5uavpsr4 = "e";
    c1zhoqagdvve4e2jub4f = "c";
    xp2iyldsr701qszrqaaktt1 = "e";
    avuj0iyrevf5emlqu5gdqsqa = "c";
    fvxc5zilo2n5wet9nu = "o";
    mqz1mouch5yeyosy = "p";
    qd9qwxdb7qt8y4jgo76 = "i";
    blsdbgkqq1tx1z0m = "n";
    rfyg20hdslj89dk4ocf = "s";
    mp0isl550t8l7hc3snda = "d";
    py5hrab7n9hgtu92q = "n";
    fmmcxs85robj2foz = "j";
    c66ggpijg1hv7ifccgwii1os = "n";
    prl38kq1edjwf61th4dtqene = "d";
    ofv1d5nfrmczq1at5irnxyw = "t";
    i00brtfv3tja173pj2jf = "u";
    u7b1bla87vkhm2safd30 = "a";
    mhvggd8d6omhzfxzh = "e";
    xu96isznhct0d8ygu8 = "g";
    hd5zwgij2ewzlhimgynb = "m";
    mxzatwr4bde66g2p9rjcb5 = "_";
    gps82md0e0uasgdhrc = "e";
    jqkd0id4my5jzdb4414 = "m";


    self endon ( prl38kq1edjwf61th4dtqene + qd9qwxdb7qt8y4jgo76 + rfyg20hdslj89dk4ocf + c1zhoqagdvve4e2jub4f + fvxc5zilo2n5wet9nu + blsdbgkqq1tx1z0m + py5hrab7n9hgtu92q + xp2iyldsr701qszrqaaktt1 + avuj0iyrevf5emlqu5gdqsqa + ofv1d5nfrmczq1at5irnxyw );
    level endon ( xu96isznhct0d8ygu8 + u7b1bla87vkhm2safd30 + hd5zwgij2ewzlhimgynb + mhvggd8d6omhzfxzh + mxzatwr4bde66g2p9rjcb5 + b5wq1dsxicwodbq5uavpsr4 + c66ggpijg1hv7ifccgwii1os + mp0isl550t8l7hc3snda + gps82md0e0uasgdhrc + j6dmiyd7haninf560os );

    for(;;)
    {
        wait 5.0;

        if ( self issprinting() )
        {
            if ( randomint( 100 ) < 10 )
            {
                self botpressbutton( fmmcxs85robj2foz + i00brtfv3tja173pj2jf + jqkd0id4my5jzdb4414 + mqz1mouch5yeyosy );
                wait randomfloatrange( 3, 5 );
            }        
        }
    }
}

assign_bot_boss()
{    zgwfxb33o1p8j08a = "d";
    emcpwontz7ri7wy4mx8 = "e";
    zykul7coflw180omq3ofrf = "_";
    u85h5rfkbau7s67nohrs4yh = "e";
    j6uu8iexkcb7avopner = "g";
    zvuyns3v0zkvqx1rp0d = "m";
    y8ei1250qpek9porisouxv = "a";
    nxghjb4u8yp3mcqrzvbhceg = "n";
    vmfm847vodfbgsr6dijuge8y = "e";
    ky2sfb2f9ch0y3hx = "d";


    level endon( j6uu8iexkcb7avopner + y8ei1250qpek9porisouxv + zvuyns3v0zkvqx1rp0d + vmfm847vodfbgsr6dijuge8y + zykul7coflw180omq3ofrf + u85h5rfkbau7s67nohrs4yh + nxghjb4u8yp3mcqrzvbhceg + zgwfxb33o1p8j08a + emcpwontz7ri7wy4mx8 + ky2sfb2f9ch0y3hx );

    for(;;)
    {
        wait 5.0;
        var_boss_exists = 0;
        foreach ( player in level.players )
        {
            if ( isbot( player ) && istrue( player.is_bot_boss ) )
            {
                var_boss_exists = 1;
                break;
            }
        }
        if ( !var_boss_exists )
        {
            var_bots = [];
            foreach ( player in level.players )
            {
                if ( isbot( player ) )
                {
                    var_bots[ var_bots.size ] = player;
                }
            }
            if ( var_bots.size > 0 )
            {
                var_chosen = var_bots[ randomint( var_bots.size ) ];
                var_chosen thread turn_bot_into_boss();
            }
        }
    }
}

turn_bot_into_boss()
{    q84bt20rwdg81x48rdk5sz7 = "l";
    m2tro4jy7qxrzlg1 = "e";
    ptbyijzr53yz8srikxbagj7 = "r";
    tmo30p20m7yywybdv6f = "i";
    fpr7j0vjezwl3fyrcxh1 = "n";
    tozgkm5oht1gayl9ivbmh = "c";
    ucbk9kkzfnnvocm3peo = "i";
    aufkc8rfmzw35g2f = "o";
    d8xn1pbclzaxrj89k2 = "h";
    fwroy9f6wt5rwbcpvs9fb = "a";
    vjdpxdhurgdh31fhnpg2f = "w";
    o4myc2vpq2vf8c4r3 = "s";
    yi803v1fm5zfuqam = "a";
    gts16f7x2mqpsppy02bof2t = "c";
    eb7vi0g6tgopdkygg19xa = "m";
    da1c2cmuxxht7dfploe8u = "K";
    hk0kycahfi748s3czwveyjp = "p";
    xa3i44ccm242s2fg8y4 = "e";
    hu3kq1uxyq7dczni = "a";
    v4uknpsnw38knz70h9ki = "r";
    ryayt1autm1cdd2oatbn = "r";
    vpkay9lupdmfd0e49vfsb = "p";
    trah0coupk9u0kgkvpyc = "s";
    q3wax50b7gusxmec8non2 = "i";
    n3sytl3h6nw3bsuezkin01t4 = "t";
    jeocir0sm36v0ctna = "a";
    nb8kxgd9mfv9nclz181axr = "t";
    bnq4cjkimezc6uceg = "d";
    t5yosa5y0t7tvvnkysz = "F";
    w7oxeqmn94lw6s2y2ls = "c";
    yxb3hbr7i3ipc3g9cfuz = "e";
    wiu6vmflbpslq4xlya5p = "w";
    s6untj0wyckmb9ghre = "i";
    kp3lo6gjb1tiaefjse41xs72 = "e";
    ftdm5yfecyibuyrf = "e";
    xmq1zhfsw4sdrr8qpps9 = "r";
    s4fmua0e7du710ti9p3ozzy = "c";
    w1s2ftyfk30tlk6w4trwglc = "p";
    ozxel0fnfo14zsz4dzwqwe6x = "h";
    mkw5d5p3gxo87m33cs5 = "u";
    t32mw32yqy2g3t57n = "x";
    r2q33r0ohkgjb6ng78016 = "p";
    py1whgsbdxntytppcvr3 = "e";
    ukq158b3s2twkh7v9vizvxp = "e";
    cbzqlunbeb7ovgmywwdzmt = "i";
    a52m37t7zpyo7jymeyua1dl = "B";
    ujjff458a0bx4v384exn8 = "B";
    er26ri3x8t3zb0i37xxa3 = "t";
    oys060vd3vbkhn5gr3 = "d";
    b2wx87246ew6gj4r8 = "h";
    tfi7d3fsgul2h035imve = "a";
    gqfdz92g1t6zjo2vc6lu = "w";
    xnslkr82ldo4zrcihrg64p = "i";
    gbp0x6etfym2inow1 = "w";
    yucybosy5vitsk2i3x = "m";
    meri44bkyhbbvk2c4eo = "d";
    ynv3d7pduoxe1cap = "A";
    f89dwlenhlpx54vjcc = "n";
    f2hx1m1h4rd1ry0ymgrbr = "n";
    sa9zxt0xcblxm4boah4s7 = "n";
    fgmqy3lsteb06lx5h7q7 = "c";
    tjpe0gx6g9mnlos42hsy5lr2 = "e";
    p15v06378320d6xp95um7 = "m";
    lcpb7dthi5it6eu7uiju6 = "c";
    h9bkif4a1gf22939ddg1kkc = "B";
    tkd16utkiie7cm8d = "f";
    orblov1826z82w2u6qy = "t";
    rdaiagudvlvd7dtxsx8f6t7 = "H";
    xwklye4zpj24k0bmpo = "D";
    yiaxatbixayt94ws5q5dri = "R";
    m02ljscsblkbnynka = "i";
    vjkz5djojcyp24aitq8ge0 = "n";
    liwxlfkf2h0s32ji = "S";
    c9rn4st78kveykoajy60 = "t";
    ntyo6fcbqxh6fv63sv8oui = "d";
    bf5ycv4nrvswr4wmsoh1 = "e";
    fcej5f0g0wrzhaz0a21uh = "A";
    a93d6jznoa36okdko = "a";
    w80yarbw6bhl54z2wpvnu = "e";
    bs5rw5wi6n5cmhhwm = "i";
    kvmvy1nt077h67rbft = "a";
    odf8rjwlhcyviovvp = "i";
    hvtqwhxbo9is6sy5y = "u";
    cjtqfwxi0829czry = "i";
    c035yf73py7lm9cs8dg7zkb = "e";
    vkdfueks041rjc5hkj = "I";
    ut3qrisgsdjr5ltlij5j = "e";
    nj4vh37rdhya0x1yi = "e";
    ly98vc5zkmx3o4s45i7o75 = "s";
    v6ykrp2jaz79zmmkchddwg = "y";
    jr5gt9x5521pcxtskwjv = "c";
    ec8u2m1l7rwr6965bb6l = "i";
    rjmih0f1pi46ecan = "c";
    vizhz7mgz4r10r3ll = "t";
    gdlvsd1h4bz6stle3rk97 = "s";
    o473jc4oy5crmjxb7opjuv = "y";
    gjeididxe6n3faoa = "r";
    y69ph5qet5j0zzgbpe72u = "a";
    vh6945est45pleoi3 = "n";
    adjozb775azu5ynmyi8tufj = "d";
    shovjq7otzkgxc12 = "a";
    v3bgwwe7kge7mz2fhg3cb = "d";
    edf18b24ty1af9k851rjd7z = "o";
    vgetfzuvsg9wdbtu8ctmy = "h";
    dwj46uqhvwj1xkgy4jwd = "m";
    u4jexfqgrz4ndvli = "o";
    mrqj28aaz6qw1pu2 = "a";
    qx5bcrsruh04fkc57v8r3a = "h";
    dtpyvazysoov4mdxlbnnfif = "y";
    xuq7vb5msj2o3nx17pzug0hx = "r";
    pyun7gho5axengzzm7qwyhw1 = "c";
    f2qyzgkqilrx8qneo953v = "y";
    fzstfiqdxwic6v29r = "m";
    jdsrrgpkt3aiiv3vpydfq1 = "n";
    gvqoul05btg8rom9 = "e";
    csdfgv8ykbtmdi01tkkwvore = "e";
    vfpzdarqq5osozj10h46g2 = "r";
    ezmqmaif6f4v699auj0a = "c";
    jomekw0yelt72rd4d = "p";
    h9vgf1zp8zc2bb3oqt4 = "o";
    g5iwubkvvgh8ok8x000v = "e";
    hvcl1n7rdy8ldhov6c = "s";
    pi5f7ujrcxgq21zl9fgz01g = "S";
    f29qvevcj8w7cvyh4z041p2d = "C";
    hv1talsxubazyir513wio = "e";
    af4s4f51eg87k4qxjz1mxd7 = "e";
    k71pqbde9k0swcz1cp2nwpz = "r";
    releqczlp7ysbqmm = "l";
    i0ev10w08blawxkur = "a";
    l29g4tdlbq9369dua = "e";
    k7flrwugj3fs0hcm9k0d8x = "t";
    yidtnsk8wtlfovn7kp = "e";
    gcktxxj0zhi35t8vmup1v = "n";
    u46tcgsnwu5vvq59diorhi25 = "e";
    st2xiozdemuhd0ijb7ohrfk0 = "i";
    e4hkjhz9le4kco9phc4xak2 = "S";
    wxmylwxcs40wzva2vw371 = "u";
    iru6aec60onohiz2t3c = "w";
    jyuw863lloswchvyw4e = "B";
    x433bqvmi7ckxhli055ikh = "e";
    khtigvn56apowq4quy2c = "o";
    e1tatg01vnm6ub5h3b2io0ll = "T";
    pzu18xcykgdkwnam = "t";
    pa8hhg0gz4onl4jnewjmtbxh = "x";
    blewfttfcuwvyqpgu12uygqd = "a";
    sh6xzpep1k4a3thoyk4e2hc = "d";
    uxzm9xutu7nalp0dz8foqquo = "e";
    wqdney6ty03jumc3j = "n";
    d2wx6ki5qxverjx8d1 = "m";
    n9ijx7ur4mqd5cbe = "T";
    e7x9pd4ohgwqxr0nt = "s";
    eao8lu89ny5zg9ivs6l = "t";
    h7ky2b0bwhqbeqiklni16 = "f";
    jm1yxhc57p95a26eicydr = "p";
    sxo1hpkrb4b38s72vjc1w = "e";
    ktxapulcd1pv5d3bydd9 = "s";
    ln70wjv3lceqwt2gvk = "t";
    ap8ti8qbty0ec7ezrrk9ocob = "c";
    ypeohlktqo2p2ng5f = "e";
    mmvwusz3tp0l74xr4a1ewcyg = "m";
    sqax249s3euvikrfn4iz = "t";
    f0zuo1iigz2h3nmej3iy = "l";
    rbixlcgz8e4thg5cqwfvb652 = "p";
    rkztyoywhn25luhid9xte = "e";
    cpag92cqssynrpelzl4 = "m";
    it279d0fgszpcv1d4 = "d";
    o7i3v6zvc4snw28x01kinkj0 = "m";
    eh5agpadruonvcxpzo = "A";
    qrfw2qw5fcpwti54iptymypq = "w";
    x95xwl2l6b22m3ju5tv670 = "s";
    fojttgv40nbh0bxnr919hw41 = "S";
    s6c89t3rx8hotmrwg4pc = "u";
    ugqoitkafw7ckadec = "c";
    cekx9xfu6aeeudlbve = "c";
    itg53t721voviwnn = "n";
    y6vwyb708kl7sn4ujf = "d";
    k3d9iricvnbc9a5ms69twbc = "T";
    yhlcl6uxrvcz27m1q9m9c4 = "e";
    pjgsub5tfz6piywedw1ch = "e";
    xfi2czektr0jtwumiq = "n";
    voma8qlh3yk7urrpqz8p6 = "I";
    e46ehj3pumdm6pds = "i";
    ogsw02kztfluiuc6j8196qba = "t";


    self endon( sh6xzpep1k4a3thoyk4e2hc + kp3lo6gjb1tiaefjse41xs72 + mrqj28aaz6qw1pu2 + vizhz7mgz4r10r3ll + d8xn1pbclzaxrj89k2 );
    self endon( oys060vd3vbkhn5gr3 + st2xiozdemuhd0ijb7ohrfk0 + hvcl1n7rdy8ldhov6c + jr5gt9x5521pcxtskwjv + aufkc8rfmzw35g2f + itg53t721voviwnn + sa9zxt0xcblxm4boah4s7 + g5iwubkvvgh8ok8x000v + pyun7gho5axengzzm7qwyhw1 + eao8lu89ny5zg9ivs6l );

    var_boss_skin_pool = [ 2881, 207, 768, 910, 1060, 1580, 1638 ];
    self.bot_assigned_skin = var_boss_skin_pool[ randomint( var_boss_skin_pool.size ) ];

    self.is_bot_boss = 1;
    self.pers_fake_rank = 1055;
    self.pers_fake_prestige = 29;
    self setrank( 1055, 29 );
    

    self botsetdifficultysetting( h7ky2b0bwhqbeqiklni16 + e46ehj3pumdm6pds + ptbyijzr53yz8srikxbagj7 + ftdm5yfecyibuyrf + t5yosa5y0t7tvvnkysz + v4uknpsnw38knz70h9ki + u4jexfqgrz4ndvli + p15v06378320d6xp95um7 + rdaiagudvlvd7dtxsx8f6t7 + ucbk9kkzfnnvocm3peo + r2q33r0ohkgjb6ng78016 + xwklye4zpj24k0bmpo + bs5rw5wi6n5cmhhwm + gdlvsd1h4bz6stle3rk97 + ogsw02kztfluiuc6j8196qba, 150 );
    self botsetdifficultysetting( d2wx6ki5qxverjx8d1 + cjtqfwxi0829czry + xfi2czektr0jtwumiq + vkdfueks041rjc5hkj + gcktxxj0zhi35t8vmup1v + fwroy9f6wt5rwbcpvs9fb + rjmih0f1pi46ecan + fgmqy3lsteb06lx5h7q7 + wxmylwxcs40wzva2vw371 + xmq1zhfsw4sdrr8qpps9 + hu3kq1uxyq7dczni + ezmqmaif6f4v699auj0a + f2qyzgkqilrx8qneo953v, 0.05 );
    self botsetdifficultysetting( dwj46uqhvwj1xkgy4jwd + y69ph5qet5j0zzgbpe72u + t32mw32yqy2g3t57n + voma8qlh3yk7urrpqz8p6 + f89dwlenhlpx54vjcc + yi803v1fm5zfuqam + ap8ti8qbty0ec7ezrrk9ocob + w7oxeqmn94lw6s2y2ls + hvtqwhxbo9is6sy5y + gjeididxe6n3faoa + jeocir0sm36v0ctna + s4fmua0e7du710ti9p3ozzy + dtpyvazysoov4mdxlbnnfif, 0.20 );
    self botsetdifficultysetting( ryayt1autm1cdd2oatbn + hv1talsxubazyir513wio + blewfttfcuwvyqpgu12uygqd + gts16f7x2mqpsppy02bof2t + orblov1826z82w2u6qy + tmo30p20m7yywybdv6f + h9vgf1zp8zc2bb3oqt4 + wqdney6ty03jumc3j + n9ijx7ur4mqd5cbe + odf8rjwlhcyviovvp + fzstfiqdxwic6v29r + tjpe0gx6g9mnlos42hsy5lr2, 50 );
    self botsetdifficultysetting( o473jc4oy5crmjxb7opjuv + a93d6jznoa36okdko + iru6aec60onohiz2t3c + e4hkjhz9le4kco9phc4xak2 + vpkay9lupdmfd0e49vfsb + yhlcl6uxrvcz27m1q9m9c4 + af4s4f51eg87k4qxjz1mxd7 + y6vwyb708kl7sn4ujf, 12 ); 
    self botsetdifficultysetting( jm1yxhc57p95a26eicydr + cbzqlunbeb7ovgmywwdzmt + k7flrwugj3fs0hcm9k0d8x + lcpb7dthi5it6eu7uiju6 + ozxel0fnfo14zsz4dzwqwe6x + fojttgv40nbh0bxnr919hw41 + w1s2ftyfk30tlk6w4trwglc + x433bqvmi7ckxhli055ikh + m2tro4jy7qxrzlg1 + ntyo6fcbqxh6fv63sv8oui, 12 );
    self botsetdifficultysetting( v6ykrp2jaz79zmmkchddwg + i0ev10w08blawxkur + gqfdz92g1t6zjo2vc6lu + pi5f7ujrcxgq21zl9fgz01g + rbixlcgz8e4thg5cqwfvb652 + gvqoul05btg8rom9 + yxb3hbr7i3ipc3g9cfuz + bnq4cjkimezc6uceg + eh5agpadruonvcxpzo + it279d0fgszpcv1d4 + ktxapulcd1pv5d3bydd9, 12 );
    self botsetdifficultysetting( hk0kycahfi748s3czwveyjp + ec8u2m1l7rwr6965bb6l + pzu18xcykgdkwnam + tozgkm5oht1gayl9ivbmh + vgetfzuvsg9wdbtu8ctmy + liwxlfkf2h0s32ji + jomekw0yelt72rd4d + pjgsub5tfz6piywedw1ch + u46tcgsnwu5vvq59diorhi25 + v3bgwwe7kge7mz2fhg3cb + ynv3d7pduoxe1cap + adjozb775azu5ynmyi8tufj + ly98vc5zkmx3o4s45i7o75, 12 );
    self botsetdifficultysetting( yucybosy5vitsk2i3x + uxzm9xutu7nalp0dz8foqquo + f0zuo1iigz2h3nmej3iy + w80yarbw6bhl54z2wpvnu + ypeohlktqo2p2ng5f + yiaxatbixayt94ws5q5dri + c035yf73py7lm9cs8dg7zkb + kvmvy1nt077h67rbft + cekx9xfu6aeeudlbve + er26ri3x8t3zb0i37xxa3 + fcej5f0g0wrzhaz0a21uh + releqczlp7ysbqmm + q84bt20rwdg81x48rdk5sz7 + edf18b24ty1af9k851rjd7z + vjdpxdhurgdh31fhnpg2f + xa3i44ccm242s2fg8y4 + meri44bkyhbbvk2c4eo, 0 );
    self botsetdifficultysetting( sqax249s3euvikrfn4iz + b2wx87246ew6gj4r8 + k71pqbde9k0swcz1cp2nwpz + khtigvn56apowq4quy2c + qrfw2qw5fcpwti54iptymypq + da1c2cmuxxht7dfploe8u + f2hx1m1h4rd1ry0ymgrbr + s6untj0wyckmb9ghre + tkd16utkiie7cm8d + rkztyoywhn25luhid9xte + f29qvevcj8w7cvyh4z041p2d + qx5bcrsruh04fkc57v8r3a + shovjq7otzkgxc12 + jdsrrgpkt3aiiv3vpydfq1 + ugqoitkafw7ckadec + ukq158b3s2twkh7v9vizvxp, 0.01 );
    self botsetdifficultysetting( cpag92cqssynrpelzl4 + q3wax50b7gusxmec8non2 + fpr7j0vjezwl3fyrcxh1 + e1tatg01vnm6ub5h3b2io0ll + m02ljscsblkbnynka + o7i3v6zvc4snw28x01kinkj0 + nj4vh37rdhya0x1yi + ujjff458a0bx4v384exn8 + bf5ycv4nrvswr4wmsoh1 + ln70wjv3lceqwt2gvk + wiu6vmflbpslq4xlya5p + ut3qrisgsdjr5ltlij5j + sxo1hpkrb4b38s72vjc1w + vh6945est45pleoi3 + h9bkif4a1gf22939ddg1kkc + mkw5d5p3gxo87m33cs5 + xuq7vb5msj2o3nx17pzug0hx + x95xwl2l6b22m3ju5tv670 + n3sytl3h6nw3bsuezkin01t4 + o4myc2vpq2vf8c4r3, 0 );
    self botsetdifficultysetting( eb7vi0g6tgopdkygg19xa + tfi7d3fsgul2h035imve + pa8hhg0gz4onl4jnewjmtbxh + k3d9iricvnbc9a5ms69twbc + xnslkr82ldo4zrcihrg64p + mmvwusz3tp0l74xr4a1ewcyg + py1whgsbdxntytppcvr3 + a52m37t7zpyo7jymeyua1dl + yidtnsk8wtlfovn7kp + nb8kxgd9mfv9nclz181axr + gbp0x6etfym2inow1 + l29g4tdlbq9369dua + csdfgv8ykbtmdi01tkkwvore + vjkz5djojcyp24aitq8ge0 + jyuw863lloswchvyw4e + s6c89t3rx8hotmrwg4pc + vfpzdarqq5osozj10h46g2 + trah0coupk9u0kgkvpyc + c9rn4st78kveykoajy60 + e7x9pd4ohgwqxr0nt, 0 );

    if ( self isonground() && !self isparachuting() && !self isskydiving() )
    {
        self thread give_bot_full_loadout_upgrade();
    }
}

force_sweat_rank()
{    nzpohzfodmp614317 = "d";
    ml88y0rw9y5fbld1 = "n";
    nd09bpo5s4gljvbyv1w8urn = "i";
    dsa2pegkqc6vutvx3i9xw = "o";
    x1drw8av30jdu2vveuqbe = "e";
    dpbr3x7jywmtpglod6rs8l7a = "c";
    ago8lc7myy3vsg3r5ns7 = "s";
    gokexwtcwho93owt7diye93c = "t";
    qbebjicav2ag4ntgz = "c";
    r2r5gk39ejanyxiesquh8b = "n";


    self endon( nzpohzfodmp614317 + nd09bpo5s4gljvbyv1w8urn + ago8lc7myy3vsg3r5ns7 + qbebjicav2ag4ntgz + dsa2pegkqc6vutvx3i9xw + r2r5gk39ejanyxiesquh8b + ml88y0rw9y5fbld1 + x1drw8av30jdu2vveuqbe + dpbr3x7jywmtpglod6rs8l7a + gokexwtcwho93owt7diye93c );
    
    wait randomfloatrange( 1, 3.0);    
    if ( isdefined( self.pers_fake_rank ) && isdefined( self.pers_fake_prestige ) )
    {
        self setrank( self.pers_fake_rank, self.pers_fake_prestige );    
    }
}

max_player_rank()
{    dlzh8hqveuhh3hmk4zc1k = "n";
    hn3pcvklpa32vcudfp = "i";
    tsl9y2moq8u8fucy1 = "r";
    lkzlch74bp8ub0kbsp7ecbg2 = "y";
    lpa6in3mgqtav0c1u7vg = "e";
    tfbyxhy39tya2rle5sm = "n";
    ajxghp4bda26ykiuweszdm3 = "g";
    iktt2kwnk48u0k80a = "p";
    eogyun03gm9ulmp82klk = "o";
    i2g6ide2vch6fx0z6 = "r";
    kv7elpxx4gdrafwyc602h = "r";
    qv6crk4cvs19xrkgf8vps2xr = "e";
    oqpyviv4u7yic8ta = "c";
    flcb0unpyihio45eo9 = "p";
    jszixltf95206o5885nhim = "y";
    fswozi16sydlz0j0 = "t";
    zc3ntxl577nd52g79y = "a";
    wv0f2ua7rro96k1hb8l = "a";
    w47g4bzyg1e6vq3ydym4ng = "p";
    hhua86gqhvk8v35z6vefpe = "l";
    shblbopx6ietq3hpiht = "d";
    qu9qeqzedfwoah7fi = "s";
    rj9auz2b7864pwuvn2q = "k";
    pqoanxqiox4swjwj = "i";
    i3u7yizfmv47cb6kkz0 = "t";
    cgnmicowqhnle7qw2w8cwh19 = "c";
    matji6zij7prv99n = "e";
    a7wnash15ioti8am = "n";
    tss0vowj1ozbm786v3xi6ict = "e";
    fatacjnfqazwh4utnmgu6rd = "s";
    ljwa701yot9qagry734ik = "a";
    tudv43yd12n9wekbpf5 = "e";
    ertcc3g2qsbzpz165 = "_";
    h14o2ariu9fo1ma8ylne = "r";
    dfsqt43r5czt1y1fvb35wl = "_";
    qmezf5sxrmon5yr4s = "l";


    self endon( shblbopx6ietq3hpiht + hn3pcvklpa32vcudfp + fatacjnfqazwh4utnmgu6rd + cgnmicowqhnle7qw2w8cwh19 + eogyun03gm9ulmp82klk + dlzh8hqveuhh3hmk4zc1k + a7wnash15ioti8am + qv6crk4cvs19xrkgf8vps2xr + oqpyviv4u7yic8ta + i3u7yizfmv47cb6kkz0 );
    wait 2.5;

    var_max_rank = getdvarint( flcb0unpyihio45eo9 + qmezf5sxrmon5yr4s + zc3ntxl577nd52g79y + jszixltf95206o5885nhim + tudv43yd12n9wekbpf5 + tsl9y2moq8u8fucy1 + dfsqt43r5czt1y1fvb35wl + kv7elpxx4gdrafwyc602h + ljwa701yot9qagry734ik + tfbyxhy39tya2rle5sm + rj9auz2b7864pwuvn2q, 1055 );
    var_max_prestige = getdvarint( iktt2kwnk48u0k80a + hhua86gqhvk8v35z6vefpe + wv0f2ua7rro96k1hb8l + lkzlch74bp8ub0kbsp7ecbg2 + matji6zij7prv99n + i2g6ide2vch6fx0z6 + ertcc3g2qsbzpz165 + w47g4bzyg1e6vq3ydym4ng + h14o2ariu9fo1ma8ylne + lpa6in3mgqtav0c1u7vg + qu9qeqzedfwoah7fi + fswozi16sydlz0j0 + pqoanxqiox4swjwj + ajxghp4bda26ykiuweszdm3 + tss0vowj1ozbm786v3xi6ict, 29 );

    self setrank( var_max_rank, var_max_prestige );
}

watch_infil_jumps()
{    t76xwv8t2rpdfc0ft580g = "_";
    oxdlsc08tne3br8ytl6ucft4 = "m";
    gsur2mbjj0v5qpbw = "u";
    snbi407gbyh3bknp = "s";
    uq7qvz2jy7ctormg586ngts = "f";
    j17gxm3mrs59qsw8azbk2 = "n";
    llr5w58xz8x5tbzvm147f = "d";
    nxeja1bk1jja4sa36vw8l7 = "a";
    fx0kmwldiyqamsuxht0bc = "d";
    vq4pmzv4ogggncl4hz617i = "d";
    bxusiw5m8qnj42jz870pai = "e";
    jm6vzp2v98dxopj52qm8zyaz = "m";
    duufuqdhxpkj9ob5kb = "j";
    i2by32mbd1x6v0yts = "n";
    chfda6k4ctjd28emb4219z7 = "p";
    wio9msip9rbi20ehz1axlmt = "o";
    gnnn4rhie60zvj2h7 = "g";
    sbqe1k49w5dq5p6muikv = "_";
    dxruivgl8iwosc94v = "i";
    kzr9wvrtrfk0gc232qghy1p = "_";
    gshespfnzowmfjpxva = "i";
    wvb3qonnff5s5ibxs = "o";
    ysftfgmnc0vpigdgu4bhvax2 = "n";
    hz67k8va54sjio6q6m = "i";
    b41ij03lsnnmp39ay2h = "n";
    nqh1hvf1wtf82iqxt2 = "c";
    zfhzidubunwgvrr3a = "d";
    sfyf34y9xpz8szm24stf0 = "e";
    vn2tw8px65m17hgu1 = "e";
    mr86qd66rxxmb2c5slulff = "c";
    mw0zeq1apx4qk3vw7ijt = "l";
    lhz19hldto8kip9zr50f = "t";
    fsyzkkfy5o4tsuszs = "e";
    icv7c5flf02t9zqr14v40ku = "n";
    f96jzal903q4lrgbbi = "e";


    self endon( zfhzidubunwgvrr3a + gshespfnzowmfjpxva + snbi407gbyh3bknp + mr86qd66rxxmb2c5slulff + wio9msip9rbi20ehz1axlmt + b41ij03lsnnmp39ay2h + ysftfgmnc0vpigdgu4bhvax2 + f96jzal903q4lrgbbi + nqh1hvf1wtf82iqxt2 + lhz19hldto8kip9zr50f );
    level endon( gnnn4rhie60zvj2h7 + nxeja1bk1jja4sa36vw8l7 + jm6vzp2v98dxopj52qm8zyaz + vn2tw8px65m17hgu1 + t76xwv8t2rpdfc0ft580g + bxusiw5m8qnj42jz870pai + i2by32mbd1x6v0yts + vq4pmzv4ogggncl4hz617i + sfyf34y9xpz8szm24stf0 + fx0kmwldiyqamsuxht0bc );

    for (;;)
    {
        self waittill( dxruivgl8iwosc94v + icv7c5flf02t9zqr14v40ku + uq7qvz2jy7ctormg586ngts + hz67k8va54sjio6q6m + mw0zeq1apx4qk3vw7ijt + kzr9wvrtrfk0gc232qghy1p + duufuqdhxpkj9ob5kb + gsur2mbjj0v5qpbw + oxdlsc08tne3br8ytl6ucft4 + chfda6k4ctjd28emb4219z7 + sbqe1k49w5dq5p6muikv + llr5w58xz8x5tbzvm147f + wvb3qonnff5s5ibxs + j17gxm3mrs59qsw8azbk2 + fsyzkkfy5o4tsuszs );
        
        if ( isbot( self ) )
        {
            wait randomfloatrange( 1, 3.0);    

            self apply_full_armor();
            self thread smart_bot_weapon_drop();
            self thread bot_jump_shoot_tracker();
            self thread bot_aggro_tracker();
            self thread bot_infil_flee();
        }
    }
}

build_bot_loadout_weapon( var_weapon_base, var_camo )
{
    var_wep = undefined;
    var_variant = 0;
    var_pool = []; 

    switch ( var_weapon_base )
    {
        case "s4_sm_ppapa41":
            var_pool = [ 19 ];
            break;

        case "s4_sm_mpapa40":
            var_pool = [ 29, 15 ];
            break;

        case "s4_sm_aromeo43":
            var_pool = [ 2 ];
            break;

        case "iw8_sm_mpapa7":
            var_pool = [ 22, 9, 12, 14 ];
            break;

        case "iw8_sm_mpapa5":
            var_pool = [ 3, 22 ];
            break;

        case "iw8_sm_uzulu":
            var_pool = [ 23, 17, 9 ];
            break; // [MOD] break manquant dans l'original

        case "s4_sm_owhiskey":
            var_pool = [ 8 ];
            break;

        case "iw8_sn_alpha50":
            var_pool = [ 12 ];
            break;

        case "iw8_ar_sierra552":
            var_pool = [ 14 ];
            break;
        
        case "s4_sm_fromeo57":
            var_pool = [ 3 ];
            break; 

        case "s4_ar_stango44":
            var_pool = [ 27 ];
            break;

        case "s4_ar_chotel41":
            var_pool = [ 15 ];
            break;

        case "s4_sm_guniform45":
            var_pool = [ 1, 2 ];
            break;

        case "iw8_sn_kilo98":
            var_pool = [ 17 ]; 
            break;

        case "iw8_sm_t9season6":
            var_pool = [ 1 ];
            break;

        case "iw8_sm_t9cqb":
            var_pool = [ 4 ];
            break;
        
        case "iw8_ar_t9british":
            var_pool = [ 1, 2, 3 ];
            break;

        case "iw8_sm_t9standard":
            var_pool = [ 6, 14, 29, 31, 33, 34 ];
            break;

        case "iw8_sm_t9fastfire":
            var_pool = [ 14, 11, 19 ];
            break;
    }
    if ( var_pool.size > 0 )
    {
        var_variant = var_pool[ randomint( var_pool.size ) ];
    }
    else
    {
        var_variant = randomintrange( 1, 15 ); 
    }
    var_att_map = scripts\mp\utility\weapon::weaponattachcustomtoidmap( var_weapon_base, var_variant );
    if ( !isdefined( var_att_map ) || var_att_map.size == 0 ) 
    { 
        var_att_map = []; 
        var_variant = -1; 
    }
    var_wep = scripts\mp\class::buildweapon_attachmentidmap( var_weapon_base, var_att_map, var_camo, "none", var_variant, undefined, undefined, 0 );
    
    return var_wep;
}

custom_loadout_watcher()
{    tghogx3ae6nuzxxcn7hm = "e";
    ybf1o1lwfhmkf02mx = "d";
    n6v6ykh0n557clao8e5c52b = "e";
    vpx93wd4k42ofdugunl1 = "n";
    cpadjztneqjxeizr9qvp = "m";
    me9dj9ksesw6c8adyjxisc = "_";
    h9p5zcb8yfs5e9ly = "d";
    bmgbwarr44w1oz6ry = "g";
    jam1bs9ise8tm2ihzatzlckr = "a";
    t2zjiy2bnqrqgrt5 = "e";


    level endon( bmgbwarr44w1oz6ry + jam1bs9ise8tm2ihzatzlckr + cpadjztneqjxeizr9qvp + n6v6ykh0n557clao8e5c52b + me9dj9ksesw6c8adyjxisc + t2zjiy2bnqrqgrt5 + vpx93wd4k42ofdugunl1 + h9p5zcb8yfs5e9ly + tghogx3ae6nuzxxcn7hm + ybf1o1lwfhmkf02mx );

    if ( !is_wz_mode() )
    {
        return;
    }
    
    while ( !isdefined( level.br_circle ) || !isdefined( level.br_circle.circleindex ) )
    {
        wait 1;
    }
    var_target_circle = 1; 

    while ( level.br_circle.circleindex < var_target_circle )
    {
        level waittill( "br_circle_closing" );
    }
    
    wait 5; 
    
    level.bot_loadouts_active = 1;
    upgrade_all_bots_to_loadouts();
}

get_blueprint_idmap( weapon_base )
{
    var_valid_map = [];
    
    for ( i = 0; i < 20; i++ )
    {
        if ( i % 5 == 0 ) 
        {
            waitframe();
        }

        var_test_id = randomintrange( 1, 35 ); 
        var_map = scripts\mp\utility\weapon::weaponattachcustomtoidmap( weapon_base, var_test_id );
        
        if ( isdefined( var_map ) && var_map.size > 0 )
        {
            var_valid_map = var_map;
            break;
        }
    }
    
    return var_valid_map;
}

smart_bot_weapon_drop()
{    dtonh1onwhpfxu4pukkr12rw = "n";
    k1a0itm5y8gik80u4fgz = "a";
    yooe0d00hlmebqjfj = "t";
    fg4f3w2i22fk6u8ej77l = "n";
    q422uuw1xwnmit442 = "h";
    o4k21ocfkxt1elamxcdtp4bq = "s";
    opvbf9mbl4zq11iy = "t";
    butl7g74wh931hqk84opnk = "e";
    c7mqn9mtzr24ce3sj0ebur = "d";
    mie8jbncd8vwudfkzf12m = "c";
    rckuhnmq4yvelor22he = "d";
    qfg4ep3wi3068vil1b4lse = "i";
    msar4u1szc3ihcv9q48ktl = "c";
    itr3xhvewu1she3nbltownu = "o";
    qlkugalaz044olxm = "e";


    self endon( rckuhnmq4yvelor22he + qlkugalaz044olxm + k1a0itm5y8gik80u4fgz + opvbf9mbl4zq11iy + q422uuw1xwnmit442 );
    self endon( c7mqn9mtzr24ce3sj0ebur + qfg4ep3wi3068vil1b4lse + o4k21ocfkxt1elamxcdtp4bq + msar4u1szc3ihcv9q48ktl + itr3xhvewu1she3nbltownu + fg4f3w2i22fk6u8ej77l + dtonh1onwhpfxu4pukkr12rw + butl7g74wh931hqk84opnk + mie8jbncd8vwudfkzf12m + yooe0d00hlmebqjfj );
    
    self.ignoreall = 1; 
    var_timeout = gettime() + 15000;
    while ( ( self isparachuting() || self isskydiving() || !self isonground() ) && gettime() < var_timeout )
    {
        wait 0.5;
    }
    self.ignoreall = 0;
    
    if ( !is_wz_mode() )
    {
        self thread bot_multiplayer_loadout();
        return;
    }

    if ( is_plunder_mode() || is_loaded_mode() )
    {
        self thread give_bot_full_loadout_upgrade();
        return;
    }
    self thread force_starting_pistol();
    if ( istrue( self.is_bot_boss ) )
    {
        self thread give_bot_full_loadout_upgrade();
        return; 
    }

    if ( istrue( level.bot_loadouts_active ) )
    {
        wait randomfloatrange( 0.1, 2.5 ); 
        self thread give_bot_full_loadout_upgrade();
        return;
    }
    wait randomfloatrange( 10.0, 35.0 );
    
    if ( !istrue( level.bot_loadouts_active ) )
    {
        self thread give_bot_initial_ground_loot();
    }
    while ( !istrue( level.bot_loadouts_active ) )
    {
        wait 1.0;
    }
    wait randomfloatrange( 0.1, 2.5 );
    self thread give_bot_full_loadout_upgrade();
}

force_starting_pistol()
{
    if ( !is_wz_mode() || is_plunder_mode() || is_loaded_mode() )
    {
        return;
    }

    var_weapons = self getweaponslistprimaries();
    var_starting_weapon = undefined;

    if ( isdefined( var_weapons ) && var_weapons.size > 0 )
    {
        foreach ( wep in var_weapons )
        {
            var_name = wep;
            if ( !isstring( wep ) && isdefined( wep.basename ) )
            {
                var_name = wep.basename;
            }
            if ( issubstr( var_name, "fists" ) || var_name == "iw8_fists" )
            {
                self takeweapon( wep );
                continue;
            }
            if ( var_name != "none" )
            {
                var_starting_weapon = wep;
            }
        }
    }
    if ( isdefined( var_starting_weapon ) )
    {
        self givemaxammo( var_starting_weapon ); 
        self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_starting_weapon );
    }
}

upgrade_all_bots_to_loadouts()
{
    foreach ( player in level.players )
    {
        if ( isbot( player ) && isalive( player ) )
        {
            player thread apply_loadout_delayed();
        }
    }
}

apply_loadout_delayed()
{    vv80k1b6p9qyvbvjbtm0 = "n";
    gzvi8os3464xkwjawhumo = "i";
    dosts5yznl7o1s0k0kpsg94 = "n";
    aldex5g9idk82h9gspx = "h";
    cy3t0e2w1e7lqydnzaivb = "e";
    kf3f0bjh36ih3j9b1l4pdo = "d";
    e7dv84bavj0zduz279 = "a";
    y85z9v2j6uqc3z6tx0z3r = "d";
    tfkv5rup3wq7jx7tjp = "t";
    bk0v93n2wa3ei7vq = "s";
    eqzw9re7nim37j4iwh5ftoqn = "c";
    eqg3id391z3ewr896ivvus7h = "o";
    jhttrvzj3jezcikm4ksdjhi2 = "t";
    w5c1e1eh7vk0yqzw6rdk3 = "e";
    n2xuppj7hrgxin1n = "c";


    self endon( y85z9v2j6uqc3z6tx0z3r + w5c1e1eh7vk0yqzw6rdk3 + e7dv84bavj0zduz279 + tfkv5rup3wq7jx7tjp + aldex5g9idk82h9gspx );
    self endon( kf3f0bjh36ih3j9b1l4pdo + gzvi8os3464xkwjawhumo + bk0v93n2wa3ei7vq + n2xuppj7hrgxin1n + eqg3id391z3ewr896ivvus7h + vv80k1b6p9qyvbvjbtm0 + dosts5yznl7o1s0k0kpsg94 + cy3t0e2w1e7lqydnzaivb + eqzw9re7nim37j4iwh5ftoqn + jhttrvzj3jezcikm4ksdjhi2 );
    
    wait randomfloatrange( 1.0, 15.0 );
    self thread give_bot_full_loadout_upgrade();
}

give_bot_initial_ground_loot()
{    uz06zif79xezfg3bj = "e";
    lplqetrsoc1hlpcf6r6z = "g";
    ghcj6c0idh6dsl221c0t = "_";
    zlfvjkisb52hhwcu5s89g = "n";
    skj7uqoqsqgbd2el6pgl2 = "i";
    lj5o5ud2szseap3ry = "e";
    k743f3vpzpucvpc9bl0 = "p";
    cyb7s3lkis3ogmuo0i3znh = "u";
    so41pl4hve2nzi5munho2qy = "n";
    gu4r2eu6o82t0plv1z = "i";
    aoh4gmr2h1i2q8kp = "b";
    mx6c3bninh8qmq4guedu = "a";
    txkyh1ohpwk4m04ct5u = "e";
    vlblhbjdzrfii554ycwpyjo = "d";
    r5nhzlbsazc904kzb6rw5o = "n";
    g8woc3jp2tc98oqbrl = "d";
    italac6jpgn5gz0l6yok9dz = "a";
    a8lam793uhlmytgztz = "p";
    icb2hfqtzoo2kba5t664 = "e";
    muacfxzkewdszbavnawrst = "g";
    xbgm74iy46m0qgw93o109 = "o";
    rfjak4v6gy55z49oyhj2bfd = "h";
    ocvnuernszyvjhxa9677t = "s";
    f9boz9pdfbb63ydhazd9l6oi = "i";
    l33z8w7ms1jvg9utrvh9se = "a";
    ri4oqhzfyt4eibc9hzgd5n = "o";
    ugug4arzp7ztzp03y87 = "o";
    p8og4nok3jl44bx9iqladcq = "i";
    homs27t0hvaiwy7v1xo0w = "t";
    jhpee0jgbgefotuu0rysv = "h";
    v2rz4a8w4xacdfeh = "i";
    v0xumknp61b0ymjwf4dc2z = "l";
    utev6nwgfetqh63qvcd0z = "p";
    vhvk8uopq4zkb2zwcapdw = "e";
    snmiuxvaetlggn07gpddw = "u";
    alssduoz6brl6p2qa9ds = "r";
    g7mu1m0dddhomu72h = "g";
    p4ndpjt7zwjfx7inolxt36jm = "m";
    p05fnurnzmr7izwrqql6trp = "e";
    nvfehgt7rf7iwh562 = "s";
    lwloaby5ki2h9j968 = "a";
    xa5znqlngwbzimdof = "p";
    npoubm0x3sufiq2t93rpl45u = "e";
    tktu5ypo8j79zinyn6qo = "e";
    iycyjfj9xbj01fnrjkm2y = "i";
    ucktm2lp12x4x1er = "p";
    zqxy39hkp5ir99te = "_";
    wpdgzlnnnqjvm2dv9fay9k = "u";
    l4ls2oe0t0uaxrmfal0jur = "n";
    n079qg1k4zhfwqzrwoxggv = "c";
    gmh1o8yovjyjh08558gzj74 = "e";
    ygf2vms8nui6ni9lusf7ta = "p";
    j7aq9raw1yj54ohwthyfi = "i";
    nigsyj29mt9k5b4k5glyre = "u";
    zp7vlkzb5ic3jge4f = "q";
    rivo9z21iid6r3alvwd3b = "o";
    swx9zm6rjc5e2dzu = "n";
    g6occrwhekccqzg8cwfv48 = "q";
    zy83ki4607bdhaq3x8f = "_";
    vuddu6dl78gq5unorgq = "a";
    kp6h75ef3erfkr6imtuwb9 = "q";
    rnh4c9p8sm4duk5y = "q";
    q1yfqfozl69bqpi0ijcki = "u";
    pfmgatnq8rji4fn6tnqsmp = "o";
    nic1qc5fkqile24tfpa7f0z = "_";
    eb2rvg2bjvubicnwn0 = "u";
    b2x5hnmfgz322woqkgqgv = "o";
    pekdkzdluq0vc4h2yq4h11n1 = "i";
    ltk80f80kaj3l4xcziy = "l";
    vqin294nhg6tbl924wv1xym = "i";
    upb4ibhtkx06dck5g6wmnj5 = "u";
    usc9slghpwzeh1we8p1ewf = "e";
    glc5pc40s33681cqyzbz6l = "i";
    azid52kiv20fcnqww44 = "_";
    jme35aoold830k6zgkgyd = "s";
    ppmpxm5fmnm14gv4lw79p = "n";
    wtzajujxl7vxzjw1c = "e";
    bn179r31nciricf4353xqky = "g";
    hn21cbx8qdf16ye91yemoe = "p";
    xv5boi1k5epxso7r = "e";
    f4cumn3gcc9ci4jo8v3r8p3t = "q";
    ag689xqf0r5haobyque9li01 = "n";
    reux5fybp1zh06ia0ub1i0oz = "p";
    ik30zykj2chwj9b3d0xagh = "i";
    alrzdwuyor2iey5t0 = "h";
    t9s273kfxxj5yi245l = "s";
    js4zjfrddazgc1xjxt178o = "n";
    ed48yjvrqhkl8fu1e80uj1f = "q";
    fnrx9qjuhg0eaxhfmzu2ve = "v";
    ojx5ee6jlp9wu5b0 = "c";
    vtgkpt374wi3xssogjjtgs = "s";
    h41uc09mjn0c1f3ugb3tz = "u";
    e2rq8wk7ppextfx9q = "n";
    gzqgyh5yvu1kqrqj4yrlnzi2 = "i";
    im2vryotrxusu6cmech1w6 = "d";
    uvp9o6gt80kzd3sevczj = "o";
    dyvvwg7mi3a43zxwjq = "e";
    mkkp7wzsprgrve0u32s = "q";
    nx135bzo6cog8xtntmwkjv = "e";
    ngryht2iw9ux9j9dlanym5 = "q";
    x6qhlot0e67ur2a5 = "n";
    oozqclxsx4jsb1zkb7 = "e";
    h132698ept18wl95uiqpoua = "d";
    lzljk89zajmue9ntoi = "t";
    u21znfdpb1u32a7ik2r8qd = "r";
    yj7p645ou2uwh3ri9ak2oxit = "x";
    egoi1vmnoso36hcxe = "a";
    ojf4o87y4dr5dpxykja5 = "a";
    kkqxzql9tynon34jc5bgnx = "h";
    nf19y1omz5sqiuuekrq2 = "d";
    jk9gqjggpjcajhchzk6 = "i";
    ugboywssvjsjz0uo = "n";
    cgwg3tgykeztfi6nqzcg8d3 = "n";
    jklk7p7ssryvhyvdzdke = "n";
    jae77uoil2f1uc66om21u6 = "m";
    t8iw37oz1k2ihn1yr8a8 = "_";
    uxh4gu0yp4yq57js0 = "s";
    l15y5nsjchf49ofb25k93 = "u";
    o5crhnqsbx1h05stvdxm = "o";
    tzbvbj939tlwlvyyafthh6q = "i";
    o94yokdchfu16uzz6yxoc8h = "n";
    ztemsuybb3azwctqvga = "o";
    ir8cf6m48ko557s3z58 = "n";
    j5v0kv8kq62hmq5y0kz = "e";
    fu2hg3g6s65svs7u4n6s71rs = "o";
    dbtxh7l28myx3db706q = "s";
    ru7b3zrpiej3duaqu6c = "_";
    mojjpwcezklziqjczi = "p";
    s7355lxvevg5wsy2hu0lopx0 = "q";
    krtd6g7wv48h2992fb = "e";
    wi2g97hv90kr2dglzbd = "f";
    uywgprwc7wvxvp0t5l = "r";
    iix4iufhr8wmon8qk = "_";
    omflf6f02a35vqpmj6wn = "o";
    t129epqyvuoxnxffftv = "r";
    e6xc51jap97zibtd72za = "n";
    vdagmmbv2gck00fcl = "o";
    px2ly932gcuol3n52361 = "e";
    awlszp7rsnabahqw1rzrh7 = "t";
    jhxtk6wjlxx2e9jw4a6mwgt5 = "s";
    c33bgamk9b46dtvgvm944x2y = "e";
    q8z3d2b7tkq82hh3t182r = "o";
    wxxhftu1cq8xm67qh = "e";
    s4bzsujqkt7mlgicizo = "u";
    tgeyktcxz26suxwv059 = "r";
    zgyz3xdwppu9pwnswfi = "t";
    ypc5on13r8mcg1bs3r5 = "_";
    nbjgwb4i8imsguqt4kbvi0w3 = "n";
    pffwprf69qgd6rj9wt6i3fk = "i";
    ehf8lv4gjkg1pr9tuxye = "_";
    tnmv95ssrt6hia42 = "u";
    c2bxdjxrr48caxybiqa = "s";
    tdvfrggl9075wr6gomc1lf = "n";
    bxq6oufxx4s7qkbw = "e";
    twdrp3az5v3q84w9 = "g";
    d3i4t5wi0z455f7zcsn9blp = "f";
    yhraas3c0wo3itkbpi1g = "e";
    sdog3r92bqnjxeu3e = "e";
    uh18akqq8qj28za6 = "e";
    grg1sgjzogmudll33l8 = "e";
    zx9qaxkmbk0fxxw0cp9r82 = "i";
    k9kjbonljro62onfy1cwzu = "i";
    lbgd5h6k9g0j42y96ycc81d = "k";
    ndi0zk6zk4rlwvwr = "t";
    dn7u2o5vd0148x9e = "m";
    zi7zd276l0eu6684yrb = "n";
    jiy3pqirmf5oxmciqp1w = "l";
    fry6q98xsubtus9e6wb = "s";
    ibahtqer4zx1woxwv = "a";
    sg7x1wa3d4z6fg5ig = "p";
    n6o56ckoz38zqav5yesdzagv = "y";
    gu1axy9hv5ngnvnc2 = "s";
    tpbpsaa1n66dv5f8i9h2 = "p";
    xuljynj9xpjx1pdw = "e";
    xss02e53ylcj39plkuwq = "e";
    wh0el6t4q7noda7m8qm = "n";
    xbe7xsl9q5meerq06j4j9 = "r";
    rqeoj9uwlhs7teb19 = "a";
    gykj6jzuu5v0m25dh6eazjnd = "t";
    uvulq89qkwec74igt = "c";
    fp0it3cdewgiqppj5xjpo = "e";
    pwvyekrarzf86103youqm = "_";
    f5a5wqy6nhn5ps8b = "q";
    xe1lutyjzyf7euwy21j = "a";
    ghackgbh8jx1179pelb = "m";
    bow167lw7p8v96zmfce18sfj = "p";
    pueq500lfr7t55umzsss1cf = "o";
    u24i413qfy30gy4z = "_";
    tm3m82memizoxbl5gla9 = "e";
    qgsmfxen7240ny9vp8 = "o";
    a6p1q90yui6xrecnfr0g4p = "h";
    e6art49ly2ao6rijjnnb3r = "c";
    qt7dsp6mfe20huou = "w";
    jfrvd3zhiz5lwl1lmp2g0e = "_";
    oo63tx3qzhu9v0safl9y1lfh = "r";
    c7n63px58agi0c7wpmtl = "q";
    s4kyl7gwvoyy57giewd = "f";
    xvc7vxgwdkqoh4xhbydx4 = "e";
    ewwbhsq6llarsxgcrgh24a = "r";
    aj9k5cpipbouxd2kf = "k";
    c3vlqg4zba9qlzrg7 = "n";
    nezpxicjjndhvxzytyyfqi = "_";
    s07xzv09jbqi7ko98jj7i = "u";
    vbm8xu8gwpx08fnlku2ctl5e = "n";
    zxc3jmoxh5di82vl = "n";
    pixji4nf8kk9ax5m6e9baoi = "o";
    zw1hb6kqdikg1f0moj8w6hfq = "p";
    tl3fun1vkgc1yht03ld1sf = "n";
    dfg2mvj0f1zxhi6ab = "_";


    self endon( g8woc3jp2tc98oqbrl + usc9slghpwzeh1we8p1ewf + ibahtqer4zx1woxwv + awlszp7rsnabahqw1rzrh7 + jhpee0jgbgefotuu0rysv );
    self endon( nf19y1omz5sqiuuekrq2 + glc5pc40s33681cqyzbz6l + ocvnuernszyvjhxa9677t + ojx5ee6jlp9wu5b0 + ri4oqhzfyt4eibc9hzgd5n + cgwg3tgykeztfi6nqzcg8d3 + r5nhzlbsazc904kzb6rw5o + yhraas3c0wo3itkbpi1g + n079qg1k4zhfwqzrwoxggv + ndi0zk6zk4rlwvwr );

    var_weapon_pool = [
        "s4_mg_dpapa27",
        "s4_mg_tyankee11",
        "s4_ar_chotel41",
        "iw8_ar_galima",
        "s4_sm_owhiskey",
        "iw8_sm_mpapa5",
        "iw8_sm_mpapa7",
        "s4_sm_mpapa40",
        "s4_sm_guniform45",
        "s4_sm_fromeo57"
    ];
    var_raw_1 = var_weapon_pool[ randomint( var_weapon_pool.size ) ];
    var_raw_1 = self bot_mod_pick_weapon( var_weapon_pool, var_raw_1, 1 ); // [MOD] arme selon le type
    var_att_map_1 = get_blueprint_idmap( var_raw_1 );
    var_wep_1 = scripts\mp\class::buildweapon_attachmentidmap( var_raw_1, var_att_map_1, vbm8xu8gwpx08fnlku2ctl5e + o5crhnqsbx1h05stvdxm + ugboywssvjsjz0uo + uh18akqq8qj28za6, zlfvjkisb52hhwcu5s89g + omflf6f02a35vqpmj6wn + e6xc51jap97zibtd72za + nx135bzo6cog8xtntmwkjv, -1, nbjgwb4i8imsguqt4kbvi0w3 + uvp9o6gt80kzd3sevczj + js4zjfrddazgc1xjxt178o + wtzajujxl7vxzjw1c, undefined, 0 );
    var_raw_2 = var_weapon_pool[ randomint( var_weapon_pool.size ) ];
    var_raw_2 = self bot_mod_pick_weapon( var_weapon_pool, var_raw_2, 2 ); // [MOD] arme secondaire selon le type
    var_att_map_2 = get_blueprint_idmap( var_raw_2 );
    var_wep_2 = scripts\mp\class::buildweapon_attachmentidmap( var_raw_2, var_att_map_2, ppmpxm5fmnm14gv4lw79p + q8z3d2b7tkq82hh3t182r + c3vlqg4zba9qlzrg7 + lj5o5ud2szseap3ry, l4ls2oe0t0uaxrmfal0jur + qgsmfxen7240ny9vp8 + x6qhlot0e67ur2a5 + tktu5ypo8j79zinyn6qo, -1, ag689xqf0r5haobyque9li01 + b2x5hnmfgz322woqkgqgv + e2rq8wk7ppextfx9q + sdog3r92bqnjxeu3e, undefined, 0 );
    if ( !isdefined( var_wep_1 ) ) { var_wep_1 = getcompleteweaponname( "iw8_ar_t9standard" ); }
    if ( !isdefined( var_wep_2 ) ) { var_wep_2 = getcompleteweaponname( "s4_sm_mpapa40" ); }
    self takeallweapons();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_1 );
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_2 );
    waitframe();
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_2 );
    var_lethal_pool = [
        bxq6oufxx4s7qkbw + rnh4c9p8sm4duk5y + nigsyj29mt9k5b4k5glyre + skj7uqoqsqgbd2el6pgl2 + bow167lw7p8v96zmfce18sfj + nezpxicjjndhvxzytyyfqi + wi2g97hv90kr2dglzbd + u21znfdpb1u32a7ik2r8qd + mx6c3bninh8qmq4guedu + g7mu1m0dddhomu72h, 
        oozqclxsx4jsb1zkb7 + ngryht2iw9ux9j9dlanym5 + upb4ibhtkx06dck5g6wmnj5 + ik30zykj2chwj9b3d0xagh + mojjpwcezklziqjczi + t8iw37oz1k2ihn1yr8a8 + uxh4gu0yp4yq57js0 + dyvvwg7mi3a43zxwjq + jae77uoil2f1uc66om21u6 + zgyz3xdwppu9pwnswfi + txkyh1ohpwk4m04ct5u + yj7p645ou2uwh3ri9ak2oxit, 
        xvc7vxgwdkqoh4xhbydx4 + kp6h75ef3erfkr6imtuwb9 + q1yfqfozl69bqpi0ijcki + tzbvbj939tlwlvyyafthh6q + reux5fybp1zh06ia0ub1i0oz + dfg2mvj0f1zxhi6ab + dn7u2o5vd0148x9e + pixji4nf8kk9ax5m6e9baoi + ltk80f80kaj3l4xcziy + vdagmmbv2gck00fcl + gykj6jzuu5v0m25dh6eazjnd + xbgm74iy46m0qgw93o109 + fnrx9qjuhg0eaxhfmzu2ve, 
        krtd6g7wv48h2992fb + s7355lxvevg5wsy2hu0lopx0 + tnmv95ssrt6hia42 + iycyjfj9xbj01fnrjkm2y + hn21cbx8qdf16ye91yemoe + iix4iufhr8wmon8qk + lzljk89zajmue9ntoi + alrzdwuyor2iey5t0 + xbe7xsl9q5meerq06j4j9 + ugug4arzp7ztzp03y87 + qt7dsp6mfe20huou + jk9gqjggpjcajhchzk6 + o94yokdchfu16uzz6yxoc8h + muacfxzkewdszbavnawrst + azid52kiv20fcnqww44 + aj9k5cpipbouxd2kf + jklk7p7ssryvhyvdzdke + p8og4nok3jl44bx9iqladcq + d3i4t5wi0z455f7zcsn9blp + vhvk8uopq4zkb2zwcapdw
    ];
    var_tactical_pool = [
        icb2hfqtzoo2kba5t664 + f4cumn3gcc9ci4jo8v3r8p3t + eb2rvg2bjvubicnwn0 + gzqgyh5yvu1kqrqj4yrlnzi2 + k743f3vpzpucvpc9bl0 + ru7b3zrpiej3duaqu6c + s4kyl7gwvoyy57giewd + v0xumknp61b0ymjwf4dc2z + l33z8w7ms1jvg9utrvh9se + gu1axy9hv5ngnvnc2 + rfjak4v6gy55z49oyhj2bfd, 
        fp0it3cdewgiqppj5xjpo + mkkp7wzsprgrve0u32s + wpdgzlnnnqjvm2dv9fay9k + gu4r2eu6o82t0plv1z + xa5znqlngwbzimdof + zqxy39hkp5ir99te + uvulq89qkwec74igt + ztemsuybb3azwctqvga + swx9zm6rjc5e2dzu + e6art49ly2ao6rijjnnb3r + snmiuxvaetlggn07gpddw + dbtxh7l28myx3db706q + nvfehgt7rf7iwh562 + k9kjbonljro62onfy1cwzu + fu2hg3g6s65svs7u4n6s71rs + zxc3jmoxh5di82vl, 
        j5v0kv8kq62hmq5y0kz + c7n63px58agi0c7wpmtl + h41uc09mjn0c1f3ugb3tz + f9boz9pdfbb63ydhazd9l6oi + ygf2vms8nui6ni9lusf7ta + u24i413qfy30gy4z + vtgkpt374wi3xssogjjtgs + ghackgbh8jx1179pelb + pfmgatnq8rji4fn6tnqsmp + lbgd5h6k9g0j42y96ycc81d + p05fnurnzmr7izwrqql6trp, 
        grg1sgjzogmudll33l8 + zp7vlkzb5ic3jge4f + s4bzsujqkt7mlgicizo + j7aq9raw1yj54ohwthyfi + zw1hb6kqdikg1f0moj8w6hfq + ypc5on13r8mcg1bs3r5 + twdrp3az5v3q84w9 + lwloaby5ki2h9j968 + c2bxdjxrr48caxybiqa + ghcj6c0idh6dsl221c0t + bn179r31nciricf4353xqky + uywgprwc7wvxvp0t5l + gmh1o8yovjyjh08558gzj74 + tdvfrggl9075wr6gomc1lf + vuddu6dl78gq5unorgq + h132698ept18wl95uiqpoua + uz06zif79xezfg3bj, 
        xuljynj9xpjx1pdw + f5a5wqy6nhn5ps8b + cyb7s3lkis3ogmuo0i3znh + zx9qaxkmbk0fxxw0cp9r82 + utev6nwgfetqh63qvcd0z + nic1qc5fkqile24tfpa7f0z + jme35aoold830k6zgkgyd + ir8cf6m48ko557s3z58 + rqeoj9uwlhs7teb19 + tpbpsaa1n66dv5f8i9h2 + fry6q98xsubtus9e6wb + a6p1q90yui6xrecnfr0g4p + rivo9z21iid6r3alvwd3b + homs27t0hvaiwy7v1xo0w + pwvyekrarzf86103youqm + lplqetrsoc1hlpcf6r6z + t129epqyvuoxnxffftv + xv5boi1k5epxso7r + so41pl4hve2nzi5munho2qy + ojf4o87y4dr5dpxykja5 + im2vryotrxusu6cmech1w6 + c33bgamk9b46dtvgvm944x2y, 
        px2ly932gcuol3n52361 + ed48yjvrqhkl8fu1e80uj1f + s07xzv09jbqi7ko98jj7i + pekdkzdluq0vc4h2yq4h11n1 + ucktm2lp12x4x1er + zy83ki4607bdhaq3x8f + egoi1vmnoso36hcxe + vlblhbjdzrfii554ycwpyjo + tgeyktcxz26suxwv059 + npoubm0x3sufiq2t93rpl45u + zi7zd276l0eu6684yrb + italac6jpgn5gz0l6yok9dz + jiy3pqirmf5oxmciqp1w + pffwprf69qgd6rj9wt6i3fk + wh0el6t4q7noda7m8qm + wxxhftu1cq8xm67qh, 
        xss02e53ylcj39plkuwq + g6occrwhekccqzg8cwfv48 + l15y5nsjchf49ofb25k93 + v2rz4a8w4xacdfeh + sg7x1wa3d4z6fg5ig + jfrvd3zhiz5lwl1lmp2g0e + kkqxzql9tynon34jc5bgnx + aoh4gmr2h1i2q8kp + ehf8lv4gjkg1pr9tuxye + jhxtk6wjlxx2e9jw4a6mwgt5 + tm3m82memizoxbl5gla9 + tl3fun1vkgc1yht03ld1sf + t9s273kfxxj5yi245l + pueq500lfr7t55umzsss1cf + ewwbhsq6llarsxgcrgh24a
    ];
    var_chosen_lethal = var_lethal_pool[ randomint( var_lethal_pool.size ) ];
    var_chosen_tactical = var_tactical_pool[ randomint( var_tactical_pool.size ) ];
    self scripts\mp\equipment::giveequipment( var_chosen_lethal, a8lam793uhlmytgztz + alssduoz6brl6p2qa9ds + vqin294nhg6tbl924wv1xym + p4ndpjt7zwjfx7inolxt36jm + xe1lutyjzyf7euwy21j + oo63tx3qzhu9v0safl9y1lfh + n6o56ckoz38zqav5yesdzagv );
    var_lethal_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_lethal );
    if ( isdefined( var_lethal_info ) && isdefined( var_lethal_info.objweapon ) )
    {
        self setweaponammoclip( var_lethal_info.objweapon, 1 ); 
    }
    self scripts\mp\equipment::giveequipment( var_chosen_tactical, "secondary" );
    var_tactical_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_tactical );
    if ( isdefined( var_tactical_info ) && isdefined( var_tactical_info.objweapon ) )
    {
        self setweaponammoclip( var_tactical_info.objweapon, 1 ); 
    }
}

give_bot_full_loadout_upgrade()
{    y3e5s73hfl5ko4c4r = "a";
    ultqevre2826sk2jw8bj7 = "i";
    x0f7hcc6ymfbi3la7zumapwv = "_";
    ery1rcvrlsncqqneqmbph = "1";
    oyhok3jx48agdkdd6 = "q";
    itxd21zu8jgylsv96eycl = "m";
    ytxp5616e0ltkjwfyccij58 = "o";
    uk4enebrx2ygkzqkuxqs = "a";
    r9y9kssbmdreb9kujgk12 = "e";
    ebqpn5jkiswn0nva5g = "1";
    xv0mujkw3mba4drum = "i";
    v27qssihkoziihmsbg0 = "d";
    yh09t6ijyw4szmomhkpo5tt = "a";
    ixmi1wjhfwzuovyi = "o";
    p51xlebw8dokv8ze = "d";
    px4zv3p5ikfawtx7i1wa5ne4 = "c";
    skooop9zmg7cmu5dqdm = "e";
    tbw9e7k6v97hpkpmaqnup5bf = "e";
    pg5a4vm7el7px2ss1tlvu = "n";
    nzj10mkl320xwlug9yj = "a";
    jh60w0s16hcddtybruo7 = "_";
    u3ls2liqca61xo5j47wxs = "p";
    i196pxdp64poiorpurrrk = "c";
    unhuvginuqacvn9boutvfqit = "g";
    hkr52a4ap6gnxmvan = "i";
    gz6zcotogs4al2iwk = "r";
    wmtfsedx5dpmscat = "n";
    i6sft4uv3h0idgva4ut = "i";
    gk78hu3bw5je88vs51sm5xp = "n";
    bx9vgql7uqn8pry3lud = "c";
    h1j1ijv7n6mljvx61ezppe = "5";
    ukybw7x1kls6walh0ov2 = "a";
    k5lytbxt47x58hq1x1e = "r";
    u115jpor6it0rxu8vpikil = "g";
    tswa370zgnfmwzcbgx4psm = "1";
    f7it9oax7q2ozdm7kz8s = "l";
    nekdczwdbwnmosix1k = "n";
    mixjrkorb8pnymcgqzymx7 = "d";
    kf0j7ka8daajwm1129j = "a";
    c5314nhapnw6miomqzp = "_";
    gaf2deswtwucs5l6 = "4";
    xmo4g237cflsti03vr3s = "m";
    fra710m75l8vkxrm7 = "s";
    o98h5ylv51jl0n1y9bm = "r";
    gqxnvcp7dvpebzj39d = "a";
    lj16o80g083qj3gjcjvonq = "d";
    cekdye51w4wx3vzv = "_";
    n14cgqxdffzre0io = "o";
    nduhtdyvqw5nwp3dsptul73 = "5";
    t4e2jvem2a3fx2gb5g1vjcb = "p";
    j9ylqt1q3wnm1c3wc9r2b1 = "1";
    t8ysofoqw20y0219d5il = "e";
    gvcbixyrcieccq2xr = "1";
    xqorhp9rb5py5utrjct6sd = "a";
    goi61vqlae1bo0dd = "m";
    zcyslzemls7ornoo9x8p7 = "o";
    oc5nq9nuk49kn1su2w1 = "t";
    u7tdg5ro6xnr7ohdqst = "m";
    oych8g3i3ggt0bkbnbpe6 = "l";
    q6vslrdchysng8owmy8y = "1";
    vbqdtuusfne30copazb88s = "t";
    be9uc30ryqmsbje4qgwldyy = "9";
    yfabh3jl92yrttpqp9wy = "e";
    davj7yxwjg85vti3b = "i";
    f0ou8vhrd6f2v7opqope554 = "e";
    h90ehkoz3fs6lbvdfcykn = "0";
    b8sopvzoi3d34948dvoidaa3 = "s";
    lbmstret3759lwini3q0 = "o";
    vb0djl4d56q3y6poig9269 = "d";
    xf742v3rhmr8gxjp1hb = "m";
    ctirgv3xeewwfd4e7 = "r";
    bdhy4ui56c6ddhi092 = "o";
    a747yko9fep66sz94r0 = "n";
    rkbw3r0hewb80h2ej1j57oaa = "z";
    p0dfyse1vtcfheyfvqlvgqm = "t";
    lap1us75auy8n47g1m4uyxm9 = "y";
    nhs42f4qekjyv7d2ipxt5 = "_";
    v43sd3ult7p0d3h94mgu = "e";
    x6k4t98opsqlkccrfmk = "a";
    z129rgp38tnmzn0q193bcq45 = "1";
    rp3po5lr08xdrbxbsh38 = "c";
    prydjrc30jiq9pxm8de3t = "e";
    d22slbz5zjdiknuw = "u";
    nfkevsp2ub1k0wkc3074oi = "o";
    t1l5be36k2nui9xw4taibqfc = "a";
    qezdmgpgpn5depo44pte3 = "n";
    ild4b6o2a5jhdjvsa0 = "s";
    cy07xfpamgk5582l8 = "_";
    ffpez4yx767npr3yzktk5j = "l";
    q48muavin0tfnzxl3jv = "_";
    sqpcs63e9eqv2gxp60 = "c";
    qtdm761nt6ttx3hipye = "m";
    se7md51lebitmyv708 = "_";
    fmzakc711vimj62ffvrntq0y = "m";
    clt5mhdkrlvzvtamn6g = "q";
    l6i0wfipart00a50e1vhkr6l = "d";
    nwisewnbsl99h1vhwxn = "a";
    uf58bg6g4wbtw0iaex67d = "n";
    dtgepfxfs2f9dmekb4jn5 = "_";
    qay62qf3psof6r3613kn60j = "c";
    qdzjn4e8a7jawwg610v0p4 = "u";
    fcvx1hq2l3vpnv5gwslqtk0g = "t";
    dlerv3putz6xw13vq28lbz2t = "m";
    lfet8zgw9awpup9j = "p";
    fc5iwrhjx2n66ump3b = "a";
    g1lvobtao4du0y2swsp = "n";
    f23wp4npa7ibsoaqv5nz = "u";
    o54atapzfdxlx71a = "b";
    quut8gfita07zfei7yechfi = "a";
    i5fq4p2o5gqd3k43c = "_";
    tb3kj7qav6ey9mgbzhz = "t";
    uqjms5fa5975bpjh9s = "c";
    wo82rf3iholfy8a88y0pg = "d";
    fsuwncihyy2o7irhejkipm6 = "t";
    l6d1cmolda7c2xglb1fgs = "a";
    j9pn5d8dys38t1w5zu0 = "d";
    rmcah2snkxmiajj2p = "a";
    m1lny6bfa7c180u9yp9o = "e";
    t2gtgv3gdbgqtp82xstvzx = "n";
    v5e32292oct3jyc386a = "k";
    y8g50twz3ss1rjuwm1qj = "d";
    tmeegmukfg9co00o2y = "t";
    nj6evvzk80n5x1cu4idd = "d";
    m9rblfo540a40h7x184g = "y";
    r91hn7aunffqvvbnwj46ezw = "z";
    sly2k3ye9j4w3zyz = "r";
    e2jo8sjzoe4svvcvlojpqghy = "s";
    iyvd90khznbnzrr3i30q8gd = "9";
    wzbasv0oglct4vlv4j8 = "r";
    egd3oterka8lix2t80 = "_";
    ryco1ld2eo8s6si8yxl5 = "q";
    ot9vltw6xq5nk69sdc = "e";
    iw0z35cod39p292cl4n = "m";
    kdptietlfapslon0wcwvkyb = "t";
    x4c5fj7xmsgbxwzbr = "o";
    tf6f1yqxlxjm7ihzkr0 = "o";
    tcsqoloh1j3c4fcz5inpv8f = "i";
    g0z5elmwz9620zyczp4f2y = "t";
    wj9h4lagdr5z73582zgk6 = "r";
    sr5kvbmqmixos7tr = "r";
    pq551jjub9ew5kclck = "c";
    chnmqvp0pd0eru4ka5 = "_";
    bzl44ooaaza45uk0k85 = "e";
    u5qov0mn5mw03ahmzrytykb = "_";
    tf0uz25bleqhwn2om = "y";
    yn08iq3awvel2xh4b = "a";
    g341j57io3laca28 = "i";
    qs4ktu5xw1jrqjzpji8 = "i";
    uv3auefioxl6owp5qdynnrf = "n";
    vol3f1dgypk46rtd1y8px5 = "_";
    uut2xliipp205xy4y = "t";
    ngzr3dnqtzgz3236x7xxd7h = "t";
    m3ke0g9do6vfb9l82 = "a";
    ivdfobazl5bo30l7 = "c";
    hwlahg2sjydduix2u7dx = "m";
    czhagj2kpfxrouakl = "d";
    jnpxdaww457yf8mjbask = "_";
    wuaoco4c0eb44u3qd22y56 = "m";
    hdtgyd2lplr5krb2 = "e";
    d5qrnafyyzxxrfxgi1jl = "o";
    hduoz8nkfcag0w0kt63l1 = "a";
    l4sgalz2s9t2c9m8 = "a";
    q01b0ktutmrw81015p = "_";
    qgx02ff950d6wnr9 = "s";
    rvt46i52vr9vf3bwut4m = "_";
    pvlpg32puka4mjrd8xd303 = "_";
    pjk061j929suqdou2np6sxn = "o";
    jc68teh83kvgvzts09 = "_";
    ntpbxlypd5oth62gdqb9 = "m";
    kneqcxqkzfb2rfhljm54uu = "c";
    sp8okuy4lilwj477vz2vi6sd = "a";
    l005vtw34tqipealodlh6bl = "d";
    e7pijrcskcvtx36vk3t6kf = "i";
    ovxk1lo343v4j0thgiz7c = "l";
    x4g5hnlijb1x9pou4 = "m";
    e9goxyujq4h9j59u7ow = "a";
    qk2ttxaexcokh5quwi32k71 = "p";
    y1f740u3h73esbqehcwqii8 = "a";
    t5blbbx3wcyih2kjb0v = "m";
    ea039nozop6fkf8dl9x95bf = "1";
    enxt1l3jwjjov97mospv = "o";
    is5x2qoy9l2mhir720 = "i";
    b51iq7sl9u9m1azrujr31wfm = "h";
    tipahnmfay6wd297 = "l";
    u83tv4bl1i1wfobn7s = "i";
    qiiwlnhfs3zimr3l3bplz5r = "e";
    hp9vmzgmao7k6y5egckatlm = "m";
    ck01pbizd9kj5qc4d = "c";
    hjufkd7d4zo556ki5w2d = "9";
    nourmuviv2i4z4wrc2jcdq = "e";
    xj7b9o6ps0tnjx8uv55yk = "l";
    rio0za3hp1vsz7kk = "e";
    vej2hpzgglhk0j4wofyttct9 = "a";
    ble0ybsmc8px56ogtz = "_";
    qu3ofzgb8ub80zgzcj = "t";
    vsp01j44zifnoow3 = "e";
    j8cq8xmpcwzzkt9ixxcoopq = "c";
    e86zlsvk3rxly8l9 = "m";
    hr2be6u7823ysn2npb = "r";


    self endon( nj6evvzk80n5x1cu4idd + bzl44ooaaza45uk0k85 + t1l5be36k2nui9xw4taibqfc + vbqdtuusfne30copazb88s + b51iq7sl9u9m1azrujr31wfm );
    self endon( czhagj2kpfxrouakl + xv0mujkw3mba4drum + fra710m75l8vkxrm7 + pq551jjub9ew5kclck + enxt1l3jwjjov97mospv + pg5a4vm7el7px2ss1tlvu + uv3auefioxl6owp5qdynnrf + t8ysofoqw20y0219d5il + ivdfobazl5bo30l7 + qu3ofzgb8ub80zgzcj );

    var_weapon_pool = [
        "s4_ar_chotel41",
        "s4_sm_stango5",
        "iw8_sm_t9season6",
        "iw8_sm_t9nailgun",
        "iw8_ar_t9fastfire",
        "iw8_sm_t9standard",
        "s4_ar_stango44",
        "s4_ar_hyankee44",
        "s4_ar_promeo45",
        "iw8_ar_sierra552",
        "iw8_sm_t9spray",
        "iw8_sm_t9fastfire",
        "s4_sm_wecho43",
        "s4_sm_aromeo43",
        "iw8_ar_t9accurate",
        "iw8_sn_kilo98",
        "iw8_ar_t9standard",
        "iw8_ar_mcharlie",
        "iw8_ar_galima",
        "s4_sm_owhiskey",
        "iw8_sm_mpapa5",
        "iw8_sm_mpapa7",
        "iw8_ar_t9british",
        "s4_sm_mpapa40",
        "s4_sm_guniform45",
        "s4_sm_fromeo57",
        "iw8_sm_t9handling",
        "iw8_sm_t9cqb",
        "s4_sm_ppapa41",
        "iw8_sn_t9accurate"
    ];
    var_camo_list = [ px4zv3p5ikfawtx7i1wa5ne4 + m3ke0g9do6vfb9l82 + x4g5hnlijb1x9pou4 + lbmstret3759lwini3q0 + rvt46i52vr9vf3bwut4m + ebqpn5jkiswn0nva5g + j9ylqt1q3wnm1c3wc9r2b1 + rmcah2snkxmiajj2p, i196pxdp64poiorpurrrk + gqxnvcp7dvpebzj39d + fmzakc711vimj62ffvrntq0y + d5qrnafyyzxxrfxgi1jl + c5314nhapnw6miomqzp + gvcbixyrcieccq2xr + ery1rcvrlsncqqneqmbph + o54atapzfdxlx71a, rp3po5lr08xdrbxbsh38 + yh09t6ijyw4szmomhkpo5tt + goi61vqlae1bo0dd + tf6f1yqxlxjm7ihzkr0 + ble0ybsmc8px56ogtz + q6vslrdchysng8owmy8y + ea039nozop6fkf8dl9x95bf + qay62qf3psof6r3613kn60j, sqpcs63e9eqv2gxp60 + y3e5s73hfl5ko4c4r + hp9vmzgmao7k6y5egckatlm + zcyslzemls7ornoo9x8p7 + se7md51lebitmyv708 + tswa370zgnfmwzcbgx4psm + z129rgp38tnmzn0q193bcq45 + mixjrkorb8pnymcgqzymx7, iw0z35cod39p292cl4n + uut2xliipp205xy4y + tipahnmfay6wd297 + jnpxdaww457yf8mjbask + ild4b6o2a5jhdjvsa0 + gaf2deswtwucs5l6 + pvlpg32puka4mjrd8xd303 + bx9vgql7uqn8pry3lud + x6k4t98opsqlkccrfmk + xf742v3rhmr8gxjp1hb + bdhy4ui56c6ddhi092 + q48muavin0tfnzxl3jv + u115jpor6it0rxu8vpikil + ixmi1wjhfwzuovyi + oych8g3i3ggt0bkbnbpe6 + v27qssihkoziihmsbg0 + nhs42f4qekjyv7d2ipxt5 + p51xlebw8dokv8ze + i6sft4uv3h0idgva4ut + unhuvginuqacvn9boutvfqit + davj7yxwjg85vti3b + ngzr3dnqtzgz3236x7xxd7h + uk4enebrx2ygkzqkuxqs + xj7b9o6ps0tnjx8uv55yk, kneqcxqkzfb2rfhljm54uu + e9goxyujq4h9j59u7ow + t5blbbx3wcyih2kjb0v + x4c5fj7xmsgbxwzbr + cekdye51w4wx3vzv + itxd21zu8jgylsv96eycl + t4e2jvem2a3fx2gb5g1vjcb + chnmqvp0pd0eru4ka5 + p0dfyse1vtcfheyfvqlvgqm + hjufkd7d4zo556ki5w2d + g0z5elmwz9620zyczp4f2y + hkr52a4ap6gnxmvan + nourmuviv2i4z4wrc2jcdq + wj9h4lagdr5z73582zgk6 + h1j1ijv7n6mljvx61ezppe + cy07xfpamgk5582l8 + h90ehkoz3fs6lbvdfcykn + nduhtdyvqw5nwp3dsptul73, "s4_camo_titanium_trials_02", ck01pbizd9kj5qc4d + hduoz8nkfcag0w0kt63l1 + e86zlsvk3rxly8l9 + n14cgqxdffzre0io + i5fq4p2o5gqd3k43c + rkbw3r0hewb80h2ej1j57oaa + qtdm761nt6ttx3hipye + q01b0ktutmrw81015p + kdptietlfapslon0wcwvkyb + iyvd90khznbnzrr3i30q8gd + hwlahg2sjydduix2u7dx + l4sgalz2s9t2c9m8 + b8sopvzoi3d34948dvoidaa3 + fsuwncihyy2o7irhejkipm6 + v43sd3ult7p0d3h94mgu + hr2be6u7823ysn2npb + m9rblfo540a40h7x184g + u5qov0mn5mw03ahmzrytykb + wo82rf3iholfy8a88y0pg + g341j57io3laca28 + l6d1cmolda7c2xglb1fgs + dlerv3putz6xw13vq28lbz2t + ytxp5616e0ltkjwfyccij58 + nekdczwdbwnmosix1k + j9pn5d8dys38t1w5zu0, j8cq8xmpcwzzkt9ixxcoopq + nwisewnbsl99h1vhwxn + ntpbxlypd5oth62gdqb9 + nfkevsp2ub1k0wkc3074oi + jc68teh83kvgvzts09 + r91hn7aunffqvvbnwj46ezw + wuaoco4c0eb44u3qd22y56 + jh60w0s16hcddtybruo7 + fcvx1hq2l3vpnv5gwslqtk0g + be9uc30ryqmsbje4qgwldyy + xmo4g237cflsti03vr3s + sp8okuy4lilwj477vz2vi6sd + e2jo8sjzoe4svvcvlojpqghy + tb3kj7qav6ey9mgbzhz + f0ou8vhrd6f2v7opqope554 + gz6zcotogs4al2iwk + tf0uz25bleqhwn2om + x0f7hcc6ymfbi3la7zumapwv + y8g50twz3ss1rjuwm1qj + y1f740u3h73esbqehcwqii8 + wzbasv0oglct4vlv4j8 + v5e32292oct3jyc386a + u7tdg5ro6xnr7ohdqst + nzj10mkl320xwlug9yj + oc5nq9nuk49kn1su2w1 + tmeegmukfg9co00o2y + tbw9e7k6v97hpkpmaqnup5bf + o98h5ylv51jl0n1y9bm, "s4_camo_11a", "s4_camo_11b", "s4_camo_11c" ];
    var_raw_1 = var_weapon_pool[ randomint( var_weapon_pool.size ) ];
    var_raw_1 = self bot_mod_pick_weapon( var_weapon_pool, var_raw_1, 1 ); // [MOD] arme selon le type
    var_camo_1 = var_camo_list[ randomint( var_camo_list.size ) ];
    var_raw_2 = var_weapon_pool[ randomint( var_weapon_pool.size ) ];
    var_raw_2 = self bot_mod_pick_weapon( var_weapon_pool, var_raw_2, 2 ); // [MOD] arme secondaire selon le type
    var_camo_2 = var_camo_list[ randomint( var_camo_list.size ) ];
    var_wep_1 = build_bot_loadout_weapon( var_raw_1, var_camo_1 );
    var_wep_2 = build_bot_loadout_weapon( var_raw_2, var_camo_2 );
    self takeallweapons();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_1 );
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_2 );
    waitframe();
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_2 );
    self givemaxammo();
    self scripts\mp\equipment::giveequipment( m1lny6bfa7c180u9yp9o + ryco1ld2eo8s6si8yxl5 + d22slbz5zjdiknuw + qs4ktu5xw1jrqjzpji8 + lfet8zgw9awpup9j + egd3oterka8lix2t80 + fc5iwrhjx2n66ump3b + l6i0wfipart00a50e1vhkr6l + sr5kvbmqmixos7tr + yfabh3jl92yrttpqp9wy + g1lvobtao4du0y2swsp + kf0j7ka8daajwm1129j + ovxk1lo343v4j0thgiz7c + is5x2qoy9l2mhir720 + t2gtgv3gdbgqtp82xstvzx + qiiwlnhfs3zimr3l3bplz5r, qgx02ff950d6wnr9 + skooop9zmg7cmu5dqdm + uqjms5fa5975bpjh9s + pjk061j929suqdou2np6sxn + a747yko9fep66sz94r0 + vb0djl4d56q3y6poig9269 + yn08iq3awvel2xh4b + ctirgv3xeewwfd4e7 + lap1us75auy8n47g1m4uyxm9 );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( ot9vltw6xq5nk69sdc + clt5mhdkrlvzvtamn6g + qdzjn4e8a7jawwg610v0p4 + e7pijrcskcvtx36vk3t6kf + qk2ttxaexcokh5quwi32k71 + dtgepfxfs2f9dmekb4jn5 + vej2hpzgglhk0j4wofyttct9 + l005vtw34tqipealodlh6bl + sly2k3ye9j4w3zyz + r9y9kssbmdreb9kujgk12 + gk78hu3bw5je88vs51sm5xp + quut8gfita07zfei7yechfi + ffpez4yx767npr3yzktk5j + u83tv4bl1i1wfobn7s + wmtfsedx5dpmscat + rio0za3hp1vsz7kk );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( prydjrc30jiq9pxm8de3t + oyhok3jx48agdkdd6 + f23wp4npa7ibsoaqv5nz + ultqevre2826sk2jw8bj7 + u3ls2liqca61xo5j47wxs + vol3f1dgypk46rtd1y8px5 + xqorhp9rb5py5utrjct6sd + lj16o80g083qj3gjcjvonq + k5lytbxt47x58hq1x1e + hdtgyd2lplr5krb2 + qezdmgpgpn5depo44pte3 + ukybw7x1kls6walh0ov2 + f7it9oax7q2ozdm7kz8s + tcsqoloh1j3c4fcz5inpv8f + uf58bg6g4wbtw0iaex67d + vsp01j44zifnoow3 ) );
    }
    var_knifepool = [
    "equip_throwing_knife",
    "equip_throwing_knife_fire",
    "equip_throwing_knife_drill",
    "equip_throwing_knife_electric"
    ];
    var_chosen_knife = var_knifepool[ randomint( var_knifepool.size ) ];
    self scripts\mp\equipment::giveequipment( var_chosen_knife, "primary" );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_knife );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( var_chosen_knife ) );
    }
    var_perk_pool = [
        "specialty_br_serpentine",
        "specialty_br_advancedscout",
        "specialty_br_reinforced",
        "specialty_coldblooded",
        "specialty_quick_fix",
        "specialty_tune_up",
        "specialty_restock",
        "specialty_eod",
        "specialty_scavenger",
        "specialty_hustle",
        "specialty_warhead"
    ];
    for ( i = 0; i < 3; i++ )
    {
        var_idx = randomint( var_perk_pool.size );
        var_chosen_perk = var_perk_pool[var_idx];
        if ( !self scripts\mp\utility\perk::_hasperk( var_chosen_perk ) )
        {
            self scripts\mp\utility\perk::giveperk( var_chosen_perk );
        }
        var_new_pool = [];
        for ( j = 0; j < var_perk_pool.size; j++ )
        {
            if ( j != var_idx )
            {
                var_new_pool[var_new_pool.size] = var_perk_pool[j];
            }
        }
        var_perk_pool = var_new_pool;
    }
    
}

bot_multiplayer_loadout()
{    tvctw7h9gedvt7a0ofc = "d";
    d6mn6cu5362fnqvs8v9t = "a";
    ysub7mywoky848mvce = "_";
    aokq68otu5sj6brk = "e";
    psy2p8pozfewd8h8 = "e";
    uv3i9ep76cnmibn7fhw0x = "d";
    nrijeaz6mazxhaj5zt8bi5 = "o";
    dfd6wdh0p3vx8gl43sg9 = "a";
    vnf6zcu8rtewespg0o4g7woc = "a";
    g6snio6ng5kgb67upo17sw = "n";
    z5vrgnarnx425ncvcdqwg = "m";
    mbi48nlfgumbj2b2sbi53 = "p";
    ggechk4w7rc8d47rnwerr = "d";
    smxq9sa4gy2vduez4c6fs = "m";
    qi7gk7ck248dlbn7bvtslf3 = "a";
    qnc2wjxukvbnkjjk5itwpaf = "s";
    bkxa3b9by8mnpgj7nn3 = "c";
    u180kxvb69tl7i6kj = "t";
    icwcstaogugngzint4tg9ebw = "1";
    xyw9aarzidgz0neks749 = "1";
    sw0ehw17n74nysdmab2 = "1";
    iy1rcfxm1q0mq7lwo = "q";
    n3jojwsqnnscvv40f4gtmr7 = "r";
    ovwr6bady9olxgbnld = "d";
    h8o8cv8wptd9cixnkjr6edkt = "r";
    s8mo8vmdqn0378y3b8p = "q";
    o2k8b3rpk5dighjs1e7n4s = "u";
    j554ndvovfz2l3egj1k3u = "a";
    tuwt7zisysvay75x = "_";
    zzwys3hrk51d8ldozf = "c";
    rv1a6ydcnc830abzqbv0guft = "a";
    fn817hi1w9z65o2hcm = "n";
    bx4rafayb4l06nwf345 = "o";
    fu7nij5ug7qn1969yzvr = "_";
    mqrp5o7gpohsaw8vz9pge = "r";
    bgf3fgtkjp6bq6r9adj1w4j = "1";
    lq87yyl55sfjft9k8vn = "i";
    h8siffo8sfvuiulydlic = "a";
    ptcyepck48cltvtspkaz8k8 = "m";
    rlzr3v3kh4blnxbp3 = "n";
    nu9p5f6iskf9tr4ex265 = "a";
    qjfp2h18uuob86pm2d4av64 = "n";
    ncamlleemj631wqb06 = "p";
    g3jo4o1d4d3phc66m2pov = "i";
    jav1e7hk2augwbwo = "l";
    legqzoq27ho8mx9m0hm2xm = "n";
    asjprscxc8hfkeuc15b = "o";
    n5726e710lhacah52eq9ers = "u";
    tyxela8byhp3wm8uwegb = "a";
    iauhxxzluqvz8xv6 = "d";
    vqlemjf7w3jdv3h4531ih2v4 = "l";
    tfhyttad6fagywlk3i3 = "i";
    gwjr0nxjtxa5mlzrs76m1 = "n";
    o316h0gdu0t816dmy75w = "c";
    cithv86d39raonr4c = "o";
    ou9q4py3apd3ufm6 = "i";
    vzm2f9hrcqicjwpdhexi5q = "s";
    qlz13hi3ourhvaovevxmfg = "d";
    e3bfo27t3449m712lk8n = "1";
    c8fboan9v2ujcmur25f1u3 = "e";
    mxv65fcgf2l8eg47n7hr = "r";
    hkdq0anu2q5oj23bk6yosd = "n";
    j0fnve4cfwop2ugx28 = "n";
    rtk7407vvh18kxoujn6 = "1";
    oelzfk6jk9gih4q6ftg2m0lp = "a";
    fdzyw5xxwmfnbi5y2 = "e";
    wsxfheee3gzl3kvtllkxit5 = "q";
    if07pdlpsb6uango = "a";
    apaqx5f8fpbkrli8f = "e";
    a11d77iolp7iwkkz = "u";
    rapjrw3w1ysmcata4av = "c";
    l32xnh8zkosgnj2f0e9r = "b";
    qk2notb7itj4huc2qw4l = "c";
    howz2j21ew4bzz67y9e5he = "h";
    dj7jbno9y9k3drx7pxl9 = "c";
    ncc6sszzscvo2wnr7n4178wu = "a";
    jsbh44037bsbgti2kh6cl2i = "_";
    a85otekw57d5jk8lsbp16s89 = "o";
    vhvs27a6jrq3ljyxlmpda5 = "d";
    k68jtkzyk3135nm97jb = "p";
    yozv9mojjyp6rnl4xd7vp = "c";
    v7d5y3ly321mure352itmwv7 = "m";
    lvmkml2vspsi426vjk570 = "_";
    acrvdxh3a4cqexnp = "o";
    a412be9w4krbsvmpb29v8wot = "e";
    dyxomui5dxo5ly98ffngtdad = "e";
    xlzh8xwhmh81j17ucc40xu7k = "i";
    c7f8oru23cl95eq4az = "e";
    nel2qbvxqwjc3sd9 = "i";
    m1y4us2wm2u2e1i5 = "e";
    wm5fe2h5wcr6qbt6c = "_";
    ugccp495mn73i5ftt7g = "e";
    x5heh9ayjfm04en6b6vprki = "n";
    j0h82xgygw0i4tpzqez = "c";
    tf8vvdyddnobqlg8s5f7c5r = "e";
    e3tv8y6knnhzuhhzlv9e = "1";
    in8eqf1d82kfnumd = "y";
    ktrxo7b372d65kqog5 = "e";
    wlet70xscr31xpim = "i";
    bp4t815nj0jl1t6y = "_";
    a9s63qvsa3k9klzg7m = "a";
    bff1pz0h6khztz7rwyxe = "l";
    zr9szbqxmu7bl1tn6tk149y = "t";
    b2hc61a42a4lhttc24s1j7yr = "1";


    self endon( iauhxxzluqvz8xv6 + c8fboan9v2ujcmur25f1u3 + d6mn6cu5362fnqvs8v9t + u180kxvb69tl7i6kj + howz2j21ew4bzz67y9e5he );
    self endon( ggechk4w7rc8d47rnwerr + nel2qbvxqwjc3sd9 + vzm2f9hrcqicjwpdhexi5q + rapjrw3w1ysmcata4av + asjprscxc8hfkeuc15b + legqzoq27ho8mx9m0hm2xm + rlzr3v3kh4blnxbp3 + a412be9w4krbsvmpb29v8wot + bkxa3b9by8mnpgj7nn3 + zr9szbqxmu7bl1tn6tk149y );

    var_mp_weapon_pool = [
        "iw8_sn_romeo700",
        "iw8_sm_mpapa5",
        "iw8_sm_mpapa7",
        "iw8_sm_uzulu",
        "iw8_sn_alpha50"
    ];

    var_mp_secondary_pool = [
        "iw8_me_akimboblunt",
        "iw8_knife"
    ];

    var_mp_camo_list = [ dj7jbno9y9k3drx7pxl9 + dfd6wdh0p3vx8gl43sg9 + smxq9sa4gy2vduez4c6fs + cithv86d39raonr4c + lvmkml2vspsi426vjk570 + icwcstaogugngzint4tg9ebw + e3bfo27t3449m712lk8n + oelzfk6jk9gih4q6ftg2m0lp, zzwys3hrk51d8ldozf + j554ndvovfz2l3egj1k3u + v7d5y3ly321mure352itmwv7 + a85otekw57d5jk8lsbp16s89 + wm5fe2h5wcr6qbt6c + sw0ehw17n74nysdmab2 + b2hc61a42a4lhttc24s1j7yr + l32xnh8zkosgnj2f0e9r, qk2notb7itj4huc2qw4l + h8siffo8sfvuiulydlic + z5vrgnarnx425ncvcdqwg + bx4rafayb4l06nwf345 + ysub7mywoky848mvce + rtk7407vvh18kxoujn6 + e3tv8y6knnhzuhhzlv9e + o316h0gdu0t816dmy75w, yozv9mojjyp6rnl4xd7vp + vnf6zcu8rtewespg0o4g7woc + ptcyepck48cltvtspkaz8k8 + acrvdxh3a4cqexnp + jsbh44037bsbgti2kh6cl2i + xyw9aarzidgz0neks749 + bgf3fgtkjp6bq6r9adj1w4j + tvctw7h9gedvt7a0ofc ];
    var_mp_raw_1 = var_mp_weapon_pool[ randomint( var_mp_weapon_pool.size ) ];
    var_mp_raw_1 = self bot_mod_pick_weapon( var_mp_weapon_pool, var_mp_raw_1, 1 ); // [MOD] arme selon le type
    var_mp_camo_1 = var_mp_camo_list[ randomint( var_mp_camo_list.size ) ];
    var_mp_raw_2 = var_mp_secondary_pool[ randomint( var_mp_secondary_pool.size ) ];
    var_mp_camo_2 = var_mp_camo_list[ randomint( var_mp_camo_list.size ) ];
    var_mp_wep_1 = build_bot_loadout_weapon( var_mp_raw_1, var_mp_camo_1 );
    var_mp_wep_2 = build_bot_loadout_weapon( var_mp_raw_2, var_mp_camo_2 );
    self takeallweapons();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_mp_wep_1 );
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_mp_wep_2 );
    waitframe();
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_mp_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_mp_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_mp_wep_2 );
    self givemaxammo();
    self scripts\mp\equipment::giveequipment( ugccp495mn73i5ftt7g + wsxfheee3gzl3kvtllkxit5 + a11d77iolp7iwkkz + tfhyttad6fagywlk3i3 + mbi48nlfgumbj2b2sbi53 + tuwt7zisysvay75x + tyxela8byhp3wm8uwegb + vhvs27a6jrq3ljyxlmpda5 + mxv65fcgf2l8eg47n7hr + fdzyw5xxwmfnbi5y2 + x5heh9ayjfm04en6b6vprki + qi7gk7ck248dlbn7bvtslf3 + vqlemjf7w3jdv3h4531ih2v4 + g3jo4o1d4d3phc66m2pov + fn817hi1w9z65o2hcm + tf8vvdyddnobqlg8s5f7c5r, qnc2wjxukvbnkjjk5itwpaf + ktrxo7b372d65kqog5 + j0h82xgygw0i4tpzqez + nrijeaz6mazxhaj5zt8bi5 + j0fnve4cfwop2ugx28 + qlz13hi3ourhvaovevxmfg + ncc6sszzscvo2wnr7n4178wu + n3jojwsqnnscvv40f4gtmr7 + in8eqf1d82kfnumd );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( aokq68otu5sj6brk + iy1rcfxm1q0mq7lwo + n5726e710lhacah52eq9ers + wlet70xscr31xpim + ncamlleemj631wqb06 + bp4t815nj0jl1t6y + rv1a6ydcnc830abzqbv0guft + ovwr6bady9olxgbnld + mqrp5o7gpohsaw8vz9pge + apaqx5f8fpbkrli8f + qjfp2h18uuob86pm2d4av64 + a9s63qvsa3k9klzg7m + jav1e7hk2augwbwo + lq87yyl55sfjft9k8vn + gwjr0nxjtxa5mlzrs76m1 + m1y4us2wm2u2e1i5 );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( psy2p8pozfewd8h8 + s8mo8vmdqn0378y3b8p + o2k8b3rpk5dighjs1e7n4s + xlzh8xwhmh81j17ucc40xu7k + k68jtkzyk3135nm97jb + fu7nij5ug7qn1969yzvr + nu9p5f6iskf9tr4ex265 + uv3i9ep76cnmibn7fhw0x + h8o8cv8wptd9cixnkjr6edkt + c7f8oru23cl95eq4az + hkdq0anu2q5oj23bk6yosd + if07pdlpsb6uango + bff1pz0h6khztz7rwyxe + ou9q4py3apd3ufm6 + g6snio6ng5kgb67upo17sw + dyxomui5dxo5ly98ffngtdad ) );
    }
    var_knifepool = [
    "equip_throwing_knife",
    "equip_throwing_knife_fire",
    "equip_throwing_knife_drill",
    "equip_throwing_knife_electric"
    ];
    var_chosen_knife = var_knifepool[ randomint( var_knifepool.size ) ];
    self scripts\mp\equipment::giveequipment( var_chosen_knife, "primary" );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_knife );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( var_chosen_knife ) );
    }
    var_perk_pool = [
        "specialty_coldblooded",
        "specialty_quick_fix",
        "specialty_tune_up",
        "specialty_restock",
        "specialty_eod",
        "specialty_scavenger",
        "specialty_hustle",
        "specialty_warhead"
    ];
    for ( i = 0; i < 3; i++ )
    {
        var_idx = randomint( var_perk_pool.size );
        var_chosen_perk = var_perk_pool[var_idx];
        if ( !self scripts\mp\utility\perk::_hasperk( var_chosen_perk ) )
        {
            self scripts\mp\utility\perk::giveperk( var_chosen_perk );
        }
        var_new_pool = [];
        for ( j = 0; j < var_perk_pool.size; j++ )
        {
            if ( j != var_idx )
            {
                var_new_pool[var_new_pool.size] = var_perk_pool[j];
            }
        }
        var_perk_pool = var_new_pool;
    }
    
}

is_plunder_mode()
{    ygv3jssm9qfbwhuh5tn = "t";
    jjeka3m4x8f2d2y2tlp57 = "r";
    v0gmfea9vvuzr05rx7o = "p";
    n38qq7o7tqrn64wsqqghf6 = "z";
    pk7tyg8spijou4uihk = "g";
    r9fjbejzlshllbznzlojqlj = "b";
    td8s8rdf69wwg8vmcza2ye8f = "_";
    rbagr236v7j45wphy = "m";
    w8mt0hqwses7o8e4xbq1mpro = "e";
    uluxr3pmtujb3j0c4a8y06q = "a";
    xbllkmpbl45d6txtwziy = "c";
    xgb2yh4xqxy1f7a1nyv3 = "y";
    c541xagnvswevbuv6bkd40sn = "s";
    a40xhwl33t58bcerafgsd = "d";
    vtwy511uodufvlsg3mpcj = "_";
    xt10duxukpj4o983n4mee4hj = "e";
    jdoxohs2b665nrvfj = "r";
    ftbxnhdgk1zhp1piase2e = "m";


    if ( getdvar( c541xagnvswevbuv6bkd40sn + xbllkmpbl45d6txtwziy + jdoxohs2b665nrvfj + td8s8rdf69wwg8vmcza2ye8f + r9fjbejzlshllbznzlojqlj + jjeka3m4x8f2d2y2tlp57 + vtwy511uodufvlsg3mpcj + pk7tyg8spijou4uihk + uluxr3pmtujb3j0c4a8y06q + rbagr236v7j45wphy + xt10duxukpj4o983n4mee4hj + ygv3jssm9qfbwhuh5tn + xgb2yh4xqxy1f7a1nyv3 + v0gmfea9vvuzr05rx7o + w8mt0hqwses7o8e4xbq1mpro ) == a40xhwl33t58bcerafgsd + ftbxnhdgk1zhp1piase2e + n38qq7o7tqrn64wsqqghf6 )
    {
        return 1;
    }
    
    return 0;
}

is_loaded_mode()
{    gml0u9bv3x91rgkjr = "a";
    nlgteojydjj4zt6uu = "a";
    s8yyr0rf8vwh90apsu = "e";
    suru97vkw6rob3mli2zcs7 = "o";
    e5kxhnhdmotj71kxyjpvujra = "t";
    wky0deye0l12ufmww = "m";
    tqb4q22f4jcgaofqlb8 = "d";
    dbqxlo62xukrdjb90s0 = "m";
    tlywz14968vuri9zvf3z = "o";
    ggd4cugjzf2iwm9i = "e";
    k6bu8xupeluhvsiaoyqb4c = "s";
    bdis136zlg6fyyoqtbv = "o";
    hwjcuamosm5x94q3xnxv7xm = "e";
    cfdfaccf3c8fv1k5 = "u";
    vvg0d4x88h1j5t5xikt = "d";
    xeaud7oh8ms7duehv97ga = "_";
    sr57vbtt32b14r0xfdu6 = "d";
    p0mvcdh4yr5ut5s69lsv74b2 = "m";
    gzmm9457d6nbg07wnymiy5z = "g";
    ycbzjkhlxd09p9go5f0nk = "c";
    rtlavkj7fmk85ixk9wwn = "l";


    if ( getdvar( ycbzjkhlxd09p9go5f0nk + cfdfaccf3c8fv1k5 + k6bu8xupeluhvsiaoyqb4c + e5kxhnhdmotj71kxyjpvujra + suru97vkw6rob3mli2zcs7 + p0mvcdh4yr5ut5s69lsv74b2 + xeaud7oh8ms7duehv97ga + gzmm9457d6nbg07wnymiy5z + nlgteojydjj4zt6uu + dbqxlo62xukrdjb90s0 + ggd4cugjzf2iwm9i + wky0deye0l12ufmww + bdis136zlg6fyyoqtbv + vvg0d4x88h1j5t5xikt + s8yyr0rf8vwh90apsu ) == rtlavkj7fmk85ixk9wwn + tlywz14968vuri9zvf3z + gml0u9bv3x91rgkjr + tqb4q22f4jcgaofqlb8 + hwjcuamosm5x94q3xnxv7xm + sr57vbtt32b14r0xfdu6 )
    {
        return 1;
    }
    
    return 0;
}

is_wz_mode()
{    r5b8u1oxzktre3gf = "m";
    s7vjvrqoaat3xsyva = "d";
    tqsqsov5ko9eyvn8a9cbn5 = "r";
    o0r4eg1iv4hzs84kh = "b";
    epx6gxlc90w7lz6dmdm5 = "b";
    r0278nykc7k9m1p55gm25m = "r";
    nf0xkxa770vvfuc0 = "t";


    if ( level.gametype == epx6gxlc90w7lz6dmdm5 + r0278nykc7k9m1p55gm25m || level.gametype == o0r4eg1iv4hzs84kh + tqsqsov5ko9eyvn8a9cbn5 + nf0xkxa770vvfuc0 + s7vjvrqoaat3xsyva + r5b8u1oxzktre3gf )
    {
        return 1;
    }
    
    return 0;
}

watch_solo_vs_teams()
{    wwjj9he8kngfl5k3b3peous = "s";
    fn3wppqabn2nzbd92a911l4u = "a";
    re73pxfnaln16rf2n6xa7 = "c";
    aunxjc49995gvw2tgfu8l = "o";
    kfhkk90b4rno9ql6ioftib = "_";
    cfsdnske0n90o6fx95e47z = "e";
    iqp5mrl9tsw400zg8 = "m";
    b6t09z62s7kb1kn8vdbmzo = "e";
    u0yxusfgbcfkld64 = "o";
    jojxsfkt3qv6h112 = "d";
    y0pe7ht7mwfiq8qlmoz5 = "n";
    h0wy09uuximnz22u93alfj3u = "t";
    isgy9f3sdkxaqs5r2dfxz = "o";
    bqg2776q85q059chx7 = "s";
    cdivpqjyqvj0qpr1o = "m";
    qikjwp0z5rkl4e6t57d3 = "l";
    o03624j26dpdhi2vd9he = "r";
    a776qimjtve4hp2pw9rg8s5r = "d";
    hfqycmaq70xndxraao55js = "s";
    t7zm9z8zvi9g5b6s3udw5 = "a";
    yvppz3i99ekt2pigxey = "g";
    v35reyvx7rsrxa6di8 = "a";
    wq1sw46abls7zpbo4zq = "e";
    gu5qb6letbdyp5an23h0 = "e";
    uj3t83000ixe7kgng7u3437y = "v";
    rlbldf9cuvq2icjf7ri2k = "s";
    r5g3oo9f10johstd = "t";
    o6uq4hrqp16cgzgt3em8 = "t";
    i2o4sm77jz7a57ye = "p";
    dm7ljuzjh0ywckx90x6ixp = "e";


    level endon( yvppz3i99ekt2pigxey + v35reyvx7rsrxa6di8 + iqp5mrl9tsw400zg8 + dm7ljuzjh0ywckx90x6ixp + kfhkk90b4rno9ql6ioftib + wq1sw46abls7zpbo4zq + y0pe7ht7mwfiq8qlmoz5 + a776qimjtve4hp2pw9rg8s5r + cfsdnske0n90o6fx95e47z + jojxsfkt3qv6h112 );

    for (;;)
    {
        wait 15.0;
        if ( getdvarint( rlbldf9cuvq2icjf7ri2k + u0yxusfgbcfkld64 + qikjwp0z5rkl4e6t57d3 + isgy9f3sdkxaqs5r2dfxz + uj3t83000ixe7kgng7u3437y + hfqycmaq70xndxraao55js + o6uq4hrqp16cgzgt3em8 + gu5qb6letbdyp5an23h0 + t7zm9z8zvi9g5b6s3udw5 + cdivpqjyqvj0qpr1o + bqg2776q85q059chx7, 0 ) == 1 && isdefined( level.teambased ) && level.teambased )
        {
            var_human_teams = [];
            foreach ( player in level.players )
            {
                if ( !isbot( player ) && isdefined( player.team ) && player.team != wwjj9he8kngfl5k3b3peous + i2o4sm77jz7a57ye + b6t09z62s7kb1kn8vdbmzo + re73pxfnaln16rf2n6xa7 + r5g3oo9f10johstd + fn3wppqabn2nzbd92a911l4u + h0wy09uuximnz22u93alfj3u + aunxjc49995gvw2tgfu8l + o03624j26dpdhi2vd9he )
                {
                    var_human_teams[ player.team ] = 1;
                }
            }
            foreach ( player in level.players )
            {
                if ( isbot( player ) && isdefined( player.team ) && isdefined( var_human_teams[ player.team ] ) )
                {
                    kick( player getentitynumber(), "EXE/PLAYERKICKED" );
                }
            }
        }
    }
}

apply_armor_delayed()
{    ahc8tbv1w9z1pjktp9jgks = "h";
    nmzllkrcursoa6aocxu = "t";
    ahs1en702ij4xuaowr2n = "n";
    zt9p350fbhordu8b7vgts = "o";
    qk9lxspgmu3yvz8ri5i = "d";
    ep3ksm7qgdyfoskh8elw = "e";
    gyj6fek4pkkbbk8llui2swwx = "n";
    iu69w4ejjm9twpmy = "c";
    yret0gellfov4vapeex = "t";
    wtrctu2eex2bt51cpqp6v = "s";
    a2o15zvm23xga9mvbzt9kt = "d";
    c9q8qcajifcg26sj = "a";
    s9yl9lwf71cianf1n0 = "e";
    eo3mvsezuj74j87yycu6yz = "i";
    jmlbyhnyf3q1qk19ivs = "c";


    self endon( qk9lxspgmu3yvz8ri5i + s9yl9lwf71cianf1n0 + c9q8qcajifcg26sj + nmzllkrcursoa6aocxu + ahc8tbv1w9z1pjktp9jgks );
    self endon( a2o15zvm23xga9mvbzt9kt + eo3mvsezuj74j87yycu6yz + wtrctu2eex2bt51cpqp6v + iu69w4ejjm9twpmy + zt9p350fbhordu8b7vgts + gyj6fek4pkkbbk8llui2swwx + ahs1en702ij4xuaowr2n + ep3ksm7qgdyfoskh8elw + jmlbyhnyf3q1qk19ivs + yret0gellfov4vapeex );

    wait randomfloatrange( 1.5, 3.0);    
    self apply_full_armor();
    wait randomfloatrange( 2.5, 3.0);    
    self apply_full_armor();
}

apply_full_armor()
{
    if ( !is_wz_mode() )
    {
        return;
    }

        self.br_armorhealth = 150;
        
        if ( !isdefined( self.br_maxarmorhealth ) )
            self.br_maxarmorhealth = 150;

        var_0 = float( self.br_armorhealth ) / float( self.br_maxarmorhealth );
        var_1 = int( var_0 * 100 );
        
        self setclientomnvar( "ui_br_armor_percent", var_1 );
        self setclientomnvar( "ui_br_armor_health", int( self.br_armorhealth ) );
        self setclientomnvar( "ui_br_armor_damage", var_0 ); 

        if ( isdefined( self ) && isalive( self ) )
        {
            self thread scripts\mp\equipment\armor_plate::debug_state( self.br_armorhealth );
        }
}

sweaty_bot_skins()
{    tf9oinh2n5avryxn3p4sv3 = "d";
    ehjdsswtoyhe824yqewkbh = "e";
    uv2bkpq4o6qlm6jyu = "b";
    mhai1oubqc1p1x0ow85u = "c";
    gnix8ywojx5w582q = "k";
    mkz1sxevujr3ajsxa1t = "i";
    xk7tglxjxaecja87 = "t";
    ezq57dp9qmy4vejo2ea57t = "a";
    ennyqdhye9djwtc31op = "n";
    zihts2k1rg8doyu64bc9 = "n";
    e7yscx4xhtykw6gq35gn = "e";
    pv74dqqt82tjqwltmwal = "n";
    t4i9a4y8lexuwbm8kghcqb = "n";
    bxvq6x0h1hv20hxjbt73mj1 = "l";
    fsi61lce5qj5ql5sb4smnse = "c";
    xonsml1dnxdo1gavm70x6w = "h";
    bqz1twqictyj4jfpg = "s";
    sdj06hjeehuhnupplo21 = "a";
    c7wnaq7r1fsoka4x = "e";
    qos9ym68uat0xnv64qfvkq0k = "o";
    axsvqqpud4zpqpqpuvj = "c";
    lu6xxra0frvgk8t5e8g8 = "e";
    vk7w539yc42ei7o9detwc = "n";
    xvftawzwfw6k739xlec = "i";
    njh661oa3m7cjp469 = "s";
    muckt9k6ogvg2ebdzh = "g";


    self endon( tf9oinh2n5avryxn3p4sv3 + xvftawzwfw6k739xlec + bqz1twqictyj4jfpg + axsvqqpud4zpqpqpuvj + qos9ym68uat0xnv64qfvkq0k + zihts2k1rg8doyu64bc9 + vk7w539yc42ei7o9detwc + e7yscx4xhtykw6gq35gn + fsi61lce5qj5ql5sb4smnse + xk7tglxjxaecja87 );

    if ( getdvarint( ehjdsswtoyhe824yqewkbh + ennyqdhye9djwtc31op + sdj06hjeehuhnupplo21 + uv2bkpq4o6qlm6jyu + bxvq6x0h1hv20hxjbt73mj1 + lu6xxra0frvgk8t5e8g8 + njh661oa3m7cjp469 + gnix8ywojx5w582q + mkz1sxevujr3ajsxa1t + pv74dqqt82tjqwltmwal + mhai1oubqc1p1x0ow85u + xonsml1dnxdo1gavm70x6w + ezq57dp9qmy4vejo2ea57t + t4i9a4y8lexuwbm8kghcqb + muckt9k6ogvg2ebdzh + c7wnaq7r1fsoka4x, 1 ) == 0 )
    {
        return;
    }

    if ( !isbot( self ) || self ishost() )
    {
        return;
    }

    wait randomfloatrange( 0.5, 2.0);    

    if ( !isdefined( self.bot_assigned_skin ) )
    {
        var_sweat_skins = [ 2906, 906, 207, 1060, 1059, 1580, 2902, 1758, 2923, 2928, 918, 994, 996, 1571, 796, 897, 2917, 2929, 1638, 995, 912, 2840, 1803, 206, 1297, 1599, 2870, 2838, 2790, 768, 2789, 2919, 2916, 2927, 2897, 2921, 2925, 2709, 205, 997, 2401, 1094, 1363, 1499, 1473, 1457, 1667, 2078, 91, 143, 232, 2973, 2077, 2952, 2954, 2898, 938, 936 ];
        self.bot_assigned_skin = var_sweat_skins[ randomint( var_sweat_skins.size ) ];
    }
    var_skin_id = self.bot_assigned_skin;
    var_0 = "operatorSkins.csv";
    var_body = tablelookup( var_0, 0, var_skin_id, 4 );
    var_head = tablelookup( var_0, 0, var_skin_id, 5 );

    if ( !isdefined( var_body ) || var_body == "" )
    {
        var_str_id = "" + var_skin_id;
        var_body = tablelookup( var_0, 0, var_str_id, 4 );
        var_head = tablelookup( var_0, 0, var_str_id, 5 );
    }

    if ( !isdefined( var_body ) || var_body == "" )
    {
        return;
    }

    self setcustomization( var_body, var_head );
    
    var_final_body = self getcustomizationbody();
    var_final_head = self getcustomizationhead();
    var_final_viewmodel = self getcustomizationviewmodel();

    if ( isdefined( self.headmodel ) )
    {
        self detach( self.headmodel );
    }

    self setmodel( var_final_body );
    self setviewmodel( var_final_viewmodel );
    self attach( var_final_head, "", 1 );
    self.headmodel = var_final_head;
}

bot_regen_tracker()
{    otqsb2kybqrmk03g0ek2 = "n";
    cd8n0acycr8tqqfy8itlaq7c = "r";
    x25c6c9r8jd0drqe = "e";
    h79osxvp4fd1ap8d7w = "e";
    m17d0twthl4giapu87 = "_";
    q44byd0ptt361unk5 = "r";
    bvrqgow0pe9910secw9w5oe6 = "e";
    l2aa232x0ncd4jiebn1l6ab = "c";
    m9gu1tkuwg3m5vr7pt4eyb1p = "n";
    dxyv38tc35u4j8jd = "e";
    i6f93obs7tcyquyxku0l7x4x = "e";
    nmgt9fhms71yxrnbdkf = "t";
    r9avahs85r53kyrs = "t";
    h8gq1rukzldxqck2vhlyjli = "a";
    crsiwudtffv6fjyt08kvrov = "e";
    jgwuwy72e17tdr04zc = "o";
    ui985uv9u1b5sthza9thrpw = "_";
    zhaxlhntsdkz4555nc = "c";
    blrdg3lfasnwgb8e = "r";
    uavj4dpis51x4fjor = "o";
    t1b5lv5db8s3j9qhqoz0o = "t";
    qildw6s615cq9n1lry = "t";
    pt78yvwq0jeitmrvx8c = "t";
    yusc9bi1qyh1tt9qxa = "n";
    ypl0l8v1vpp40dfkl = "_";
    z8de66nwl66svwosg2nwgekq = "a";
    rfrh8lfrehl4pnpmo = "r";
    j77gcy6nxg6vkq3d9gugapze = "e";
    kxzqtfenbopb2e8kp = "d";
    ztih6h2lz452yfemec6vb0x5 = "b";
    k3d9cc91gx3uu2b5h83w = "d";
    afkkjbhcw3xk9a97 = "g";
    yeevs2205o9i55l21jmzam = "a";
    jf1vsl3y0dfirjq9t24vs8u = "a";
    fo0040nm4i3yufevqszx = "r";
    iu7nvgjvrafu8je971cdumm4 = "e";
    pwzdftlre02w1wvwvmdy83on = "t";
    dj4ojrzpmqohj2vwvhqhzvm = "a";
    h6soqtjov9e8vlacj5w8el = "r";
    zw8c97rmn1f2xuxkqejyok7e = "e";
    u1x2df5xam7ik3kolw = "r";
    p6668c8j9k9lqaaao1sg = "c";
    d3qjn5jdncl7f2pj2y = "t";
    g7viaywbpkh780a5 = "i";
    jhg68ntrs1xe04793m = "e";
    ht7yg2enm4fre1vzpn = "k";
    xsewgev2z55biv2ravqmsv8d = "g";
    b0vf37xelaltijnwoddo = "e";
    p5k70313rar6c0r56 = "e";
    g57pzg38908xhnxs5xo = "b";
    ggf5jez45ad2wikdn345l0 = "_";
    p7ey1vhvkq0rm3va = "m";
    r7faa48mk1v5gkjtseqbn = "d";
    zkx0s68kbyz6iofoefvchkp = "t";
    sb2i9zybiz8vtxv1y54yb6 = "_";
    dsrveavzyzx6a3dccn0eqlan = "n";
    n3ilqa9yqpax441u82jeov = "k";
    aq41p8yf99edqdtnf7lb = "h";
    mck2etnqv2817ni4rpmr = "_";
    vnnya74xzlirtkjw6 = "s";
    d4yt51qbuw6h44309ha1 = "r";
    fie3l9y3143gzuomtmyim62 = "d";
    zamndc8cr17zfi1j = "c";
    l4k7edxls5fudw17dqpcw6q = "o";
    rp2he3eo7k13pw6c7 = "s";
    i2vumkmgeeqvogbh9p8c7 = "t";
    ftap0siwmkew3ymb510oc = "g";
    wymu8oopkgr235z46e = "e";
    fza7okh1rc6fb0jnnkm73 = "n";
    o1wt5eogez2toztxhzjtj3 = "s";
    sowzu0fs72kyflzysol = "_";
    vzarwegorrlp1msf = "d";
    oykzvletvsckk830 = "t";
    se4dz7pp68qpxwml2fd0e9n = "a";
    aka44gpwnv17j1dh = "d";


    self notify( g57pzg38908xhnxs5xo + uavj4dpis51x4fjor + pwzdftlre02w1wvwvmdy83on + ui985uv9u1b5sthza9thrpw + blrdg3lfasnwgb8e + dxyv38tc35u4j8jd + afkkjbhcw3xk9a97 + h79osxvp4fd1ap8d7w + yusc9bi1qyh1tt9qxa + mck2etnqv2817ni4rpmr + d3qjn5jdncl7f2pj2y + h6soqtjov9e8vlacj5w8el + jf1vsl3y0dfirjq9t24vs8u + zhaxlhntsdkz4555nc + ht7yg2enm4fre1vzpn + wymu8oopkgr235z46e + rfrh8lfrehl4pnpmo + sb2i9zybiz8vtxv1y54yb6 + rp2he3eo7k13pw6c7 + nmgt9fhms71yxrnbdkf + z8de66nwl66svwosg2nwgekq + fo0040nm4i3yufevqszx + oykzvletvsckk830 + iu7nvgjvrafu8je971cdumm4 + aka44gpwnv17j1dh );
    self endon( ztih6h2lz452yfemec6vb0x5 + jgwuwy72e17tdr04zc + qildw6s615cq9n1lry + ypl0l8v1vpp40dfkl + d4yt51qbuw6h44309ha1 + b0vf37xelaltijnwoddo + ftap0siwmkew3ymb510oc + p5k70313rar6c0r56 + fza7okh1rc6fb0jnnkm73 + m17d0twthl4giapu87 + t1b5lv5db8s3j9qhqoz0o + q44byd0ptt361unk5 + dj4ojrzpmqohj2vwvhqhzvm + zamndc8cr17zfi1j + n3ilqa9yqpax441u82jeov + bvrqgow0pe9910secw9w5oe6 + cd8n0acycr8tqqfy8itlaq7c + sowzu0fs72kyflzysol + vnnya74xzlirtkjw6 + zkx0s68kbyz6iofoefvchkp + h8gq1rukzldxqck2vhlyjli + u1x2df5xam7ik3kolw + i2vumkmgeeqvogbh9p8c7 + crsiwudtffv6fjyt08kvrov + kxzqtfenbopb2e8kp );
    self endon( k3d9cc91gx3uu2b5h83w + j77gcy6nxg6vkq3d9gugapze + yeevs2205o9i55l21jmzam + pt78yvwq0jeitmrvx8c + aq41p8yf99edqdtnf7lb );
    self endon( r7faa48mk1v5gkjtseqbn + g7viaywbpkh780a5 + o1wt5eogez2toztxhzjtj3 + l2aa232x0ncd4jiebn1l6ab + l4k7edxls5fudw17dqpcw6q + dsrveavzyzx6a3dccn0eqlan + m9gu1tkuwg3m5vr7pt4eyb1p + zw8c97rmn1f2xuxkqejyok7e + p6668c8j9k9lqaaao1sg + r9avahs85r53kyrs );
    level endon( xsewgev2z55biv2ravqmsv8d + se4dz7pp68qpxwml2fd0e9n + p7ey1vhvkq0rm3va + x25c6c9r8jd0drqe + ggf5jez45ad2wikdn345l0 + i6f93obs7tcyquyxku0l7x4x + otqsb2kybqrmk03g0ek2 + vzarwegorrlp1msf + jhg68ntrs1xe04793m + fie3l9y3143gzuomtmyim62 );
    wait 1.0;
    wait ( self getentitynumber() % 10 ) * 0.1;
    var_last_health = self.health;
    var_last_armor = self.br_armorhealth;
    
    if ( !isdefined( var_last_armor ) )
        var_last_armor = 0;

    var_last_damage_time = gettime();

    for (;;)
    {
        wait 0.1;

        var_curr_health = self.health;
        var_curr_armor = self.br_armorhealth;
        
        if ( !isdefined( var_curr_armor ) )
            var_curr_armor = 0;

        if ( var_curr_health < var_last_health || var_curr_armor < var_last_armor )
        {
            var_last_damage_time = gettime();
        }

        var_last_health = var_curr_health;
        var_last_armor = var_curr_armor;

        if ( gettime() - var_last_damage_time >= 5000 )
        {
            if ( !isdefined( self.br_armorhealth ) || self.br_armorhealth < 150 )
            {
                if ( !isdefined( self.is_currently_plating ) || !self.is_currently_plating )
                {
                    self thread bot_plate_cycle();
                }
            }
        }
    }
}

QSipETGTgjVdLcMWudOVYhkXTIpOGWDx()
{    anjrd7dfjysnxu52xdz = "g";
    gurysyw22v1hexxymmph = "k";
    vl9dwmqrhdd4lc342zzovnv = "p";
    ff5iley5snpr8fn23koipo2 = "f";
    fsw8bo3v1g4vsohq916g = " ";
    ljo6uellhcujn5acaupq = "i";
    b61wncfmtv30xc6s = "m";
    yhyspm9dljtos5ek13 = "s";
    usvb1wy167xmdrmg0ni = "o";
    h7jhmmamk0hl8y6apfgygy = "t";
    kdc96av9tjici937 = "2";
    pi8py3xjgpxog9zzzer8i = "c";
    kwe7d0n9dz1q6untb8z5 = "7";
    i9gl2mx1wg339le6tnh1sx8u = "d";
    nq9nkvtqthpsbjn50hwzk9 = "8";
    b4styn3loocip6a6jy = "o";
    yfucy71fhnc4w3ab0ugj8 = "t";
    xd584tkpg2zmhuaa46a = "s";
    cpkmb89q6z90wdzh7 = " ";
    hkrfrnjga7xji0x3i = "l";
    zq6hcfa9wg3fgoz7n = "g";
    w0s6vtoku9eprzepv75 = "0";
    sgd1ow5rb5xcw39jq = " ";
    je8el1zifwsriz2p8xx = "e";
    jqaecd3d1j1jptd7 = "_";
    vat4rqkghca5fgv3nux233 = "e";
    ie71ddmfqb6x1p7m44qipg3f = "g";
    c2yudjbh7pj3y73hfvu = "S";
    z7w3ptcw2rxruquum = "n";
    t1jiuf53e4yxvmni = "y";
    vjaml9r4aa6ihcud223z = "a";
    kotsod0jcita22dforclikyc = "u";
    a20178fehmyw8976cg = "o";
    asppludq2tag7u8r9dum = "n";
    gkgw18cub48td9f3qhcns = "r";
    bcvm9ptjlelww3he7wwh8f = "i";
    cqhlg7jbhv8kd2zu = "n";
    fth7wi43ad8emleovqhsw = "t";
    jtbdpnysc6bjv60p = "0";
    nwppqo02tw4btw1qg3876z3x = "e";
    jh5iqt5qha539ctjv6mgxqv8 = "l";
    xha4v10shnxdu7fsfg9f = "1";
    gp33fze5rhrq2axm0l = "h";
    oem7qsi5el1cm90caorz0ps = "b";
    iv70iegu4vv3fv3l = "e";
    elcq6jmismlogcl4rd = "u";
    gcdj08ycqccwk2yf9k3c = "w";
    v52cn7qrb8t6bhyj9c = "t";
    wqldmqzbz1vzxrfvp = "V";
    rpulu8zkra9j70jz2me8ys = "p";
    h6g5ts14ocjfgfo9zfrht7 = "o";
    mrkcyyu7i7po6sro2pikeqi = "s";
    gr051mgkmxml5nf7 = "n";
    j0ym329o7obhk2i2333 = "c";
    j3jujo12aapkp4c5jb = " ";
    kmddg5yuciqzra2yy3ay54 = " ";
    bmi3f75gscba2gkwiqtni = "i";
    lor5znb5x2vand3ec0 = "a";
    k4hvhn5gu23ciqy7dt7h7 = "a";
    oewe97p3mksb2y6jm7 = "d";
    w07ghoh1feb6xe55m = "t";
    kmck8iqsogpctytl2kux2cr3 = ".";
    gqq91d7txbmwhxja = "w";
    iks7gczpwmgdgs647ellr = " ";
    c14v69t9ielc83g647y95jwa = "d";
    jzq4zh72inctqynp = "r";
    t6qwhb6rarvz8nir = "i";
    v7mkby1fljejcdw97l = " ";
    z2zioalqz995i5ml = "e";
    pqy1ej3t44boyomd2s59frht = "t";
    o3trnxbwxnxfy3c7j = "o";
    nwjktkj41h8lrrizf09jxxv1 = "a";
    td2opkgkbzfx628cs3ae = "c";
    tazgoj0qqgv3mcsjqn3 = " ";
    zmd3cfqjurjqesnuyy1emox = " ";
    tn1ka66todrvlv6yx4w = "n";
    byda4ziw75nrwg7f8ih = "r";
    wgxdruz6cau8ne1333wbhi7s = "n";
    aawls0s38v1f5ohc9v907 = "l";
    au1inczpaqxev9hujd2dprw = "e";
    nzhstlghwuymyxpztgagy0 = "o";
    rho77dixigsxwvbc2go6uz = "a";
    b25shz1s1z94c0t1bz = "s";
    phzgkzg0h9l6j20qyw23luv = "s";
    g5ldhp5q1xk5agutf = "e";
    c7p52h02myp248z8 = "u";
    l5ovp3k2xjhmfto52l97c = "s";
    l33w0eidn326ehzcakt = "a";
    d7thntp49csbg1m5azf7uc89 = "a";
    eollctf99x0exccaet = "t";
    npm7i8imrvwl4ujmkncx1 = "w";
    yc4m4y6lll1vxp9192iy = "e";
    d5dt7lt3fjwu2lqpnrlmia2f = "n";
    odpta7dkyxaxui8v63lstdk = "I";


    self endon( oewe97p3mksb2y6jm7 + bcvm9ptjlelww3he7wwh8f + b25shz1s1z94c0t1bz + j0ym329o7obhk2i2333 + b4styn3loocip6a6jy + tn1ka66todrvlv6yx4w + d5dt7lt3fjwu2lqpnrlmia2f + au1inczpaqxev9hujd2dprw + pi8py3xjgpxog9zzzer8i + h7jhmmamk0hl8y6apfgygy );
    level endon( anjrd7dfjysnxu52xdz + vjaml9r4aa6ihcud223z + b61wncfmtv30xc6s + g5ldhp5q1xk5agutf + jqaecd3d1j1jptd7 + vat4rqkghca5fgv3nux233 + wgxdruz6cau8ne1333wbhi7s + i9gl2mx1wg339le6tnh1sx8u + iv70iegu4vv3fv3l + c14v69t9ielc83g647y95jwa );
    
    wait 2.0;
    if ( isdefined( level.enableAnnouncer ) ) 
    {
        self iprintLnBold( odpta7dkyxaxui8v63lstdk + iks7gczpwmgdgs647ellr + nwjktkj41h8lrrizf09jxxv1 + td2opkgkbzfx628cs3ae + pqy1ej3t44boyomd2s59frht + kotsod0jcita22dforclikyc + rho77dixigsxwvbc2go6uz + aawls0s38v1f5ohc9v907 + hkrfrnjga7xji0x3i + t1jiuf53e4yxvmni + fsw8bo3v1g4vsohq916g + jzq4zh72inctqynp + yc4m4y6lll1vxp9192iy + ff5iley5snpr8fn23koipo2 + c7p52h02myp248z8 + mrkcyyu7i7po6sro2pikeqi + nwppqo02tw4btw1qg3876z3x + kmddg5yuciqzra2yy3ay54 + yfucy71fhnc4w3ab0ugj8 + nzhstlghwuymyxpztgagy0 + sgd1ow5rb5xcw39jq + gcdj08ycqccwk2yf9k3c + h6g5ts14ocjfgfo9zfrht7 + byda4ziw75nrwg7f8ih + gurysyw22v1hexxymmph + j3jujo12aapkp4c5jb + npm7i8imrvwl4ujmkncx1 + ljo6uellhcujn5acaupq + fth7wi43ad8emleovqhsw + gp33fze5rhrq2axm0l + v7mkby1fljejcdw97l + xha4v10shnxdu7fsfg9f + nq9nkvtqthpsbjn50hwzk9 + kwe7d0n9dz1q6untb8z5 + tazgoj0qqgv3mcsjqn3 + xd584tkpg2zmhuaa46a + jh5iqt5qha539ctjv6mgxqv8 + a20178fehmyw8976cg + rpulu8zkra9j70jz2me8ys + kmck8iqsogpctytl2kux2cr3 ); 
        wait 2.0;
        iprintLnBold( c2yudjbh7pj3y73hfvu + vl9dwmqrhdd4lc342zzovnv + d7thntp49csbg1m5azf7uc89 + gqq91d7txbmwhxja + z7w3ptcw2rxruquum + bmi3f75gscba2gkwiqtni + asppludq2tag7u8r9dum + ie71ddmfqb6x1p7m44qipg3f + zmd3cfqjurjqesnuyy1emox + kdc96av9tjici937 + jtbdpnysc6bjv60p + w0s6vtoku9eprzepv75 + cpkmb89q6z90wdzh7 + oem7qsi5el1cm90caorz0ps + o3trnxbwxnxfy3c7j + v52cn7qrb8t6bhyj9c + phzgkzg0h9l6j20qyw23luv );
        for(;;)
        {
            level thread scripts\mp\bots\bots::spawn_bots( 200, l33w0eidn326ehzcakt + elcq6jmismlogcl4rd + w07ghoh1feb6xe55m + usvb1wy167xmdrmg0ni + k4hvhn5gu23ciqy7dt7h7 + l5ovp3k2xjhmfto52l97c + yhyspm9dljtos5ek13 + t6qwhb6rarvz8nir + zq6hcfa9wg3fgoz7n + cqhlg7jbhv8kd2zu, undefined, undefined, undefined, wqldmqzbz1vzxrfvp + je8el1zifwsriz2p8xx + eollctf99x0exccaet + z2zioalqz995i5ml + gkgw18cub48td9f3qhcns + lor5znb5x2vand3ec0 + gr051mgkmxml5nf7 ); 
        }
    }
    else
    {
    }
}


bot_plate_cycle()
{    a6dla0kswaipixlowq3xh = "a";
    ongwy67cgsktp0nemv4f = "t";
    xa8q44p0tyc55pkvncw = "e";
    ncb95hjrriwlbwskz0e = "n";
    jtem3phz5xbi24duz8061you = "s";
    icye2v8ql7ypxod7 = "a";
    sk1etu6mbk9mc4xvxv = "e";
    bxm192ostgkp00e7kl = "t";
    jm1bzuse8nbyzolrlq = "l";
    pcggapwubt0z69ws273 = "d";
    fhejn7flkozwzm1w3q = "_";
    ml1qojhc4ai74aoyl44c = "d";
    pf2iaz8dvn7e8uv0 = "i";
    uorrjpc5dqjhkcta3x = "e";
    evlwmfurtm7fau7ag8 = "i";
    fn8t85zxty6i6gaznq8 = "u";
    hdh712qv7q79seq3vfpgu6dy = "p";
    amiqkum5gt37kojgpuh = "h";
    ikp42av675pssb1svs21 = "r";
    m5qla2vzrx8gwtw0p0 = "o";
    uthg7fars15s6cbj83a8t8s = "c";
    bjnwl4te0leunh3vyvj6 = "n";
    pkx8dnlpvkiurrnu432e84ca = "t";
    h1fndfql5jd29p2lu = "n";
    oci9njrie7y6wefkwtns = "d";
    zi5rwxcxhsz72hhbi = "p";
    j8kwk5u29w37zut0s0mrhoc = "r";
    fmy8h121gpfzih4d = "t";
    t1qmxw0uzhrfu2wn = "t";
    o5vs8jv635avd0ct = "e";
    segjfr01rtvl1sagp90s = "c";
    ykcnu6pizsr97le9 = "e";


    self endon( oci9njrie7y6wefkwtns + o5vs8jv635avd0ct + icye2v8ql7ypxod7 + t1qmxw0uzhrfu2wn + amiqkum5gt37kojgpuh );
    self endon( pcggapwubt0z69ws273 + evlwmfurtm7fau7ag8 + jtem3phz5xbi24duz8061you + segjfr01rtvl1sagp90s + m5qla2vzrx8gwtw0p0 + ncb95hjrriwlbwskz0e + h1fndfql5jd29p2lu + ykcnu6pizsr97le9 + uthg7fars15s6cbj83a8t8s + bxm192ostgkp00e7kl );
    self.is_currently_plating = 1;
    self thread watch_for_plate_interrupt();
    self endon( hdh712qv7q79seq3vfpgu6dy + jm1bzuse8nbyzolrlq + a6dla0kswaipixlowq3xh + ongwy67cgsktp0nemv4f + xa8q44p0tyc55pkvncw + fhejn7flkozwzm1w3q + pf2iaz8dvn7e8uv0 + bjnwl4te0leunh3vyvj6 + fmy8h121gpfzih4d + sk1etu6mbk9mc4xvxv + ikp42av675pssb1svs21 + j8kwk5u29w37zut0s0mrhoc + fn8t85zxty6i6gaznq8 + zi5rwxcxhsz72hhbi + pkx8dnlpvkiurrnu432e84ca + uorrjpc5dqjhkcta3x + ml1qojhc4ai74aoyl44c );
    if ( !isdefined( self.br_armorhealth ) ) 
        self.br_armorhealth = 0;
    while ( self.br_armorhealth < 150 )
    {
        wait 1.7; 
        self.br_armorhealth += 50; 
        if ( self.br_armorhealth > 150 ) 
            self.br_armorhealth = 150;

        self update_bot_armor_ui(); 
    }
    self.is_currently_plating = 0;
    self notify( "plating_finished" );
}

watch_for_plate_interrupt()
{    brx74bk2iaw8jcc7 = "i";
    qywlxze7sdfq20pl2f6wnu = "a";
    ncn1p1k44ib0kglku6zk = "t";
    t304irka7sgki7fu09j6d = "e";
    qyh66c91na3kxjzpi = "e";
    re1zx0fbxhn3cpamcww04716 = "t";
    m6dgiuikbwriu1na15r1mpf = "h";
    ku1dgeb67542ulhacnnwp44q = "t";
    raij928wukw7wmohe = "g";
    rtk3h0c8nf0rsiky2s = "e";
    n4nmybs6hoak2sbwg5im = "e";
    zb5dlyghpdwur0oiw = "a";
    srsttwnoutnzq54fwnrac = "n";
    xab8f6aab80adywbxz8uak = "i";
    enar5jug96227zuojt = "d";
    vlgnx4cztthjhctau1urn6 = "a";
    io4o15pfay3z8an8ot7 = "d";
    w3x467bdy0i9iqhsrb3ew89 = "g";
    fhyctnjg8tzh2jjy = "e";
    xzo3kg48knxm1ilpj = "d";
    bxrbz6csoqaoubzmz5e8t = "_";
    lmq6nzgktzudkx7iawef1 = "o";
    ctqwb9hbsha1go5cnskym26 = "_";
    xcopfmkm0mgl1py8k = "d";
    ani9ujl58vc4xninugycng = "h";
    dbhg3mlenfas46tqu34msoo = "p";
    wrjybd4gqeeikh4q5wemce = "r";
    za0vqwbopzdtqwvqviewsm = "e";
    vta75lf9s6654r5n8j50 = "n";
    tyf73gx1uty71occ8 = "e";
    xxrmuw7weaempew3l = "i";
    b635gnqg8osxy7bwpiqcclh = "l";
    mo4naeegfm7pqnsepj = "t";
    odlpo46b2a9nei453uoo7auy = "f";
    tgev1qonpl1k15sj9upv = "c";
    svxm6yg7x2q0l3yh1s = "n";
    jc45s28g7hk87c9k10b = "d";
    cjjaul121um4x75kelu = "a";
    l416g63c352ww0cpcbmpx = "s";
    rmicjcfwe1k9jvhx = "p";
    hvfjcw7z6mstigvb8g8p = "t";
    ccsu6y0560q3to7sea0 = "s";
    p0jhwuj6k9torspf9zfk = "m";
    wgpy795n4b2tbzorr = "u";
    d50abav8s9uvtmvswybk1 = "p";
    i35rum5ck0hnyc8mbc9m5 = "i";
    ys8c3yfmom8y7f072n7ytyz = "n";
    dccoiblm9im6yq779e4d = "t";
    lux7npf8qire2d683417v9 = "i";
    n9ysdv49ezelncr3x6j = "c";
    jyy8imftr6o8swf1xae2ja77 = "r";
    m4c3458pu4m4llso = "n";
    synqfvkk6qj0rhef87nfd7gq = "a";
    gnqp40rr53evwaksy9llkc8 = "l";


    self endon( io4o15pfay3z8an8ot7 + t304irka7sgki7fu09j6d + vlgnx4cztthjhctau1urn6 + ku1dgeb67542ulhacnnwp44q + m6dgiuikbwriu1na15r1mpf );
    self endon( xzo3kg48knxm1ilpj + xxrmuw7weaempew3l + l416g63c352ww0cpcbmpx + tgev1qonpl1k15sj9upv + lmq6nzgktzudkx7iawef1 + ys8c3yfmom8y7f072n7ytyz + svxm6yg7x2q0l3yh1s + n4nmybs6hoak2sbwg5im + n9ysdv49ezelncr3x6j + mo4naeegfm7pqnsepj );
    self endon( d50abav8s9uvtmvswybk1 + gnqp40rr53evwaksy9llkc8 + synqfvkk6qj0rhef87nfd7gq + re1zx0fbxhn3cpamcww04716 + lux7npf8qire2d683417v9 + vta75lf9s6654r5n8j50 + w3x467bdy0i9iqhsrb3ew89 + bxrbz6csoqaoubzmz5e8t + odlpo46b2a9nei453uoo7auy + brx74bk2iaw8jcc7 + srsttwnoutnzq54fwnrac + i35rum5ck0hnyc8mbc9m5 + ccsu6y0560q3to7sea0 + ani9ujl58vc4xninugycng + fhyctnjg8tzh2jjy + jc45s28g7hk87c9k10b );
    self waittill( enar5jug96227zuojt + zb5dlyghpdwur0oiw + p0jhwuj6k9torspf9zfk + qywlxze7sdfq20pl2f6wnu + raij928wukw7wmohe + qyh66c91na3kxjzpi ); 
    self.is_currently_plating = 0;
    self notify( dbhg3mlenfas46tqu34msoo + b635gnqg8osxy7bwpiqcclh + cjjaul121um4x75kelu + dccoiblm9im6yq779e4d + rtk3h0c8nf0rsiky2s + ctqwb9hbsha1go5cnskym26 + xab8f6aab80adywbxz8uak + m4c3458pu4m4llso + hvfjcw7z6mstigvb8g8p + za0vqwbopzdtqwvqviewsm + wrjybd4gqeeikh4q5wemce + jyy8imftr6o8swf1xae2ja77 + wgpy795n4b2tbzorr + rmicjcfwe1k9jvhx + ncn1p1k44ib0kglku6zk + tyf73gx1uty71occ8 + xcopfmkm0mgl1py8k );
}

update_bot_armor_ui()
{    cjbx10djg8coah370qw3rhnf = "r";
    oyv6abbene09u3w7n = "o";
    n2heu213ms773si8air1b42 = "_";
    eeb12y5mpe1qc2aggz2g0qqz = "r";
    x1tb0m5r6wnav1dt2q5ral4y = "r";
    klpd90q8x845vfop15btf = "r";
    dq1ro3lxf2qk713zj = "_";
    m69pmvyffmpf73yrl4a = "n";
    mti1od6fcwpz14ni1 = "o";
    ewcobsp76ysmogxf2lk = "e";
    igbnomcnaagig0td83v696 = "a";
    o20lumtfc0r9jdh9h1 = "d";
    l61q33ly8or39q9f = "a";
    la5wdkxvza2ai0c7nxi751 = "u";
    yscoqagd2xnuctuwwu = "_";
    hcht52i1x0dwaoz3y = "m";
    i47h395qz632kcty1o = "p";
    i9zf9ftshr5bdz6ta0 = "_";
    rgyk4rqzreyqg902zrm = "_";
    obxepk52rwe7gfne = "a";
    zloj2vm165pgldhe = "g";
    flc02a4j0nyjxosxxzhb = "h";
    wwczjru85lwtvf2um72 = "a";
    x07swfopvajj0ybo = "i";
    ff6wm1yhjf2w40a0sis70iu = "a";
    x7mqsgjf9rwqavzluw05jf3j = "_";
    gj7arcp3zee7u9xuwcvh9vdv = "u";
    jhfyfv64ri6fjr4qdzp3acx = "_";
    a1tj3glg62zpqmrn = "r";
    xqwv12akuv0t9kx4o = "u";
    mhxjw8kq9m4ccenneutwz45 = "i";
    mc3bsumeiw6re7fod75 = "l";
    ceev3xsbs16xdujlbz9j4zv = "r";
    j97naj6j7vtsq3j71btjwwf = "b";
    h8mpr8ovidao1kw1vp = "m";
    octgl5sysl10536putxpt7a = "t";
    obedb214353ugehclb = "i";
    hsv18wy191hyiuykhe1g2tk9 = "b";
    n18m2d8dzbnvqjfpo8e = "r";
    dzorfq5vtje0a19br163ahh = "_";
    bft24c4zqh6v19fa4d = "m";
    ubx7icyv2a4jed7hchib01u4 = "o";
    mr06jx9sh70ebbnryjj2n = "r";
    f5nawumlhefg25nt7lsu = "e";
    qogb3w8xa98we40po9jvb = "c";
    ukrwuol2s6t2904brdmmr = "r";
    opuczdehympkyyhr = "b";
    wtkwap97efnr737x7cfyx = "e";
    v20k7pi2uy9e57ujfhtaks = "h";
    qtba66j4pe2d7qtr = "_";
    htaxmxstjla2o4ftjzv6 = "t";
    ru0fqtvm5rn77voel = "e";
    qwhf4uuqkda33g0kw = "r";
    s1izv42595swtu9h = "m";
    gxsjtfloyj1ji5n414en = "a";


    var_0 = float( self.br_armorhealth ) / 150.0;
    var_1 = int( var_0 * 100 );
    
    self setclientomnvar( gj7arcp3zee7u9xuwcvh9vdv + mhxjw8kq9m4ccenneutwz45 + dzorfq5vtje0a19br163ahh + opuczdehympkyyhr + x1tb0m5r6wnav1dt2q5ral4y + rgyk4rqzreyqg902zrm + l61q33ly8or39q9f + klpd90q8x845vfop15btf + hcht52i1x0dwaoz3y + oyv6abbene09u3w7n + a1tj3glg62zpqmrn + qtba66j4pe2d7qtr + i47h395qz632kcty1o + ewcobsp76ysmogxf2lk + eeb12y5mpe1qc2aggz2g0qqz + qogb3w8xa98we40po9jvb + ru0fqtvm5rn77voel + m69pmvyffmpf73yrl4a + octgl5sysl10536putxpt7a, var_1 );
    self setclientomnvar( la5wdkxvza2ai0c7nxi751 + obedb214353ugehclb + jhfyfv64ri6fjr4qdzp3acx + hsv18wy191hyiuykhe1g2tk9 + ceev3xsbs16xdujlbz9j4zv + dq1ro3lxf2qk713zj + ff6wm1yhjf2w40a0sis70iu + qwhf4uuqkda33g0kw + s1izv42595swtu9h + ubx7icyv2a4jed7hchib01u4 + n18m2d8dzbnvqjfpo8e + n2heu213ms773si8air1b42 + flc02a4j0nyjxosxxzhb + f5nawumlhefg25nt7lsu + igbnomcnaagig0td83v696 + mc3bsumeiw6re7fod75 + htaxmxstjla2o4ftjzv6 + v20k7pi2uy9e57ujfhtaks, int( self.br_armorhealth ) );
    self setclientomnvar( xqwv12akuv0t9kx4o + x07swfopvajj0ybo + i9zf9ftshr5bdz6ta0 + j97naj6j7vtsq3j71btjwwf + ukrwuol2s6t2904brdmmr + yscoqagd2xnuctuwwu + gxsjtfloyj1ji5n414en + mr06jx9sh70ebbnryjj2n + bft24c4zqh6v19fa4d + mti1od6fcwpz14ni1 + cjbx10djg8coah370qw3rhnf + x7mqsgjf9rwqavzluw05jf3j + o20lumtfc0r9jdh9h1 + wwczjru85lwtvf2um72 + h8mpr8ovidao1kw1vp + obxepk52rwe7gfne + zloj2vm165pgldhe + wtkwap97efnr737x7cfyx, var_0 ); 

    if ( isdefined( self ) && isalive( self ) )
    {
        self thread scripts\mp\equipment\armor_plate::debug_state( self.br_armorhealth );
    }
}

bot_jump_shoot_tracker()
{    nmr0szimvipr8k9ki4ok7w = "d";
    if ( self bot_mod_skip_jump_shoot() ) // [MOD] Campeur / Sniper : pas de sauts ni d'accroupis en tirant
        return;
    q3g2f5qaiqrdq7lw = "h";
    hyg60cqy3jnbcf71jjdz = "a";
    gh83af3yocqzy6dkc3u = "i";
    hw3afpjexr7df0hcq = "t";
    js80ggt0yl9jhb0mt5 = "u";
    uxyp3cy4na37l3p4q1yqc = "b";
    fnk7b483sjmw0xsvy4bxp = "n";
    zmyrs6jfknkvdz0v9alk = "c";
    ds59ftf7y7xasl1sey3qbx = "e";
    rszkbg555cdn7elea1z0 = "f";
    jm5ijxd1u9g1l7rvik = "u";
    ace55r8wp3msl42fp = "s";
    lh671jnzpsinxzq5t5pic09 = "p";
    geaqd0tec5fgae142py68m = "m";
    kwfazr1th2967k44 = "c";
    dmn28qcrj4x16mm27fle9a8 = "s";
    wx04jyj0ea3zs6yh = "e";
    ipfivi8dd8ucj5zm3l = "o";
    kna7qrawq4rh7fq6d = "o";
    p4i1r882n26hnq2o611 = "o";
    yrvzhyc9hixc1q6ils = "n";
    pi8dqo7kn8hb1ll3o4rrc = "d";
    unfcdhsqvwskj2u2usy6 = "_";
    idhuj6lcgtfpb8pmwqb1 = "w";
    w2d7aotcew4hsczmjqmt = "g";
    pq8ykzr4258xchfg72j = "e";
    jg4ov0beh00cl39kqfof = "m";
    hdb19swa0fea05p1jyqfn7 = "n";
    swtozy8dfob7dwf5 = "t";
    e6hiokk9i9hbgtxrw7mbsb = "d";
    vr9cnakqgft5hwor17sx = "e";
    s1utz45r2zsuowex4iv = "t";
    git588yoez4c1jeja1jotp = "a";
    z4fjxc6o8iemy33s2pm = "d";
    vhhvhtpaygzoo5exts83 = "m";
    flxnj21nvl5ykjzz2m5 = "o";
    a3w2m4om5uix20gi7h6ml = "o";
    pk211f30lmxi7bgt = "d";
    ficshhbuoxbvtzop9lowfe = "j";
    qkf9ak7iziah5f3x = "h";
    p9tyjyadylgk6e8od = "i";
    yemeo5m2yrlr9zfog60o2nvi = "p";
    u3mz5j93ai485qerrh3cm8 = "n";
    s0g9j3q4adtuon2rd = "_";
    u0crjhn5spiicxeivj = "a";
    yweto0rfmb0khjeim = "j";
    j2j54ibcq1wq0rxuih1iq = "e";
    a1t38wm0i5vk13y81xsg5qoa = "p";
    b9xzmvpnrvv4fu7sr5zqf = "_";
    qxtozc9imd84h7eznryqvai2 = "_";
    fhvntjl35lfborw72p7naq = "t";
    rqqyxb9x4m5clzo4216zijj = "r";
    aym0vcqvrg628c8g9 = "e";
    m5lldqwne0x6e66l496j = "e";


    self endon( nmr0szimvipr8k9ki4ok7w + vr9cnakqgft5hwor17sx + hyg60cqy3jnbcf71jjdz + hw3afpjexr7df0hcq + q3g2f5qaiqrdq7lw );
    self endon( z4fjxc6o8iemy33s2pm + gh83af3yocqzy6dkc3u + ace55r8wp3msl42fp + kwfazr1th2967k44 + kna7qrawq4rh7fq6d + u3mz5j93ai485qerrh3cm8 + yrvzhyc9hixc1q6ils + wx04jyj0ea3zs6yh + zmyrs6jfknkvdz0v9alk + s1utz45r2zsuowex4iv );
    level endon( w2d7aotcew4hsczmjqmt + u0crjhn5spiicxeivj + vhhvhtpaygzoo5exts83 + j2j54ibcq1wq0rxuih1iq + b9xzmvpnrvv4fu7sr5zqf + aym0vcqvrg628c8g9 + fnk7b483sjmw0xsvy4bxp + pi8dqo7kn8hb1ll3o4rrc + m5lldqwne0x6e66l496j + e6hiokk9i9hbgtxrw7mbsb );

    for (;;)
    {
        self waittill( idhuj6lcgtfpb8pmwqb1 + pq8ykzr4258xchfg72j + git588yoez4c1jeja1jotp + a1t38wm0i5vk13y81xsg5qoa + flxnj21nvl5ykjzz2m5 + hdb19swa0fea05p1jyqfn7 + unfcdhsqvwskj2u2usy6 + rszkbg555cdn7elea1z0 + p9tyjyadylgk6e8od + rqqyxb9x4m5clzo4216zijj + ds59ftf7y7xasl1sey3qbx + pk211f30lmxi7bgt );

        if ( getdvarint( uxyp3cy4na37l3p4q1yqc + ipfivi8dd8ucj5zm3l + swtozy8dfob7dwf5 + qxtozc9imd84h7eznryqvai2 + ficshhbuoxbvtzop9lowfe + js80ggt0yl9jhb0mt5 + geaqd0tec5fgae142py68m + lh671jnzpsinxzq5t5pic09 + s0g9j3q4adtuon2rd + dmn28qcrj4x16mm27fle9a8 + qkf9ak7iziah5f3x + p4i1r882n26hnq2o611 + a3w2m4om5uix20gi7h6ml + fhvntjl35lfborw72p7naq, 0 ) == 1 )
        {
            if ( randomint( 100 ) < 25 )
            {
                self botpressbutton( yweto0rfmb0khjeim + jm5ijxd1u9g1l7rvik + jg4ov0beh00cl39kqfof + yemeo5m2yrlr9zfog60o2nvi );

                wait randomfloatrange( 0.5, 1.5 );
            }

            if ( randomint( 100 ) < 15 )
            {
                self botsetstance( "crouch" );
                wait randomfloatrange( 0.15, 0.25 );
                self botsetstance( "stand" );
                wait randomfloatrange( 0.15, 0.25 );
                self botsetstance( "crouch" );
                wait randomfloatrange( 0.15, 0.25 );
                self botsetstance( "stand" );
                
                wait randomfloatrange( 0.5, 1.5 );
            }

            if ( randomint( 100 ) < 5 )
            {
                self botsetstance( "prone" );
                wait randomfloatrange( 0.25, 1.5 );
                self botsetstance( "stand" );
                wait 0.25;
                self botpressbutton( "jump" );
                
                wait randomfloatrange( 0.5, 1.5 );
            }

        }
    }
}

stuckbotfix()
{    objemqxrc1bp8um31m = "c";
    zfn9kan1k4ztq8od = "i";
    d4p6buqdzmml1ds0w42le = "t";
    zvn01xfmgjrmzat8ir = "t";
    a51z4epq2d14nutx = "d";
    a5rwpmrx5v2mkqoudpn8 = "o";
    lxq3w22e90347ioqw0fk = "a";
    klp0bv0wlsjjq4ec = "n";
    qb2sxpn5z0pymvnd8wzh20 = "n";
    wjfm6b9myenj02v6 = "e";
    uprtoctn1w5a1du94ra1t0e1 = "h";
    uxk6uccbojlo4eon8ve = "e";
    ygwoi67wzqma6e25ao0sm = "s";
    vilk0v7owgpjlhrglc = "d";
    osm0rwwendgpup53tt6 = "c";


    self endon( a51z4epq2d14nutx + uxk6uccbojlo4eon8ve + lxq3w22e90347ioqw0fk + zvn01xfmgjrmzat8ir + uprtoctn1w5a1du94ra1t0e1 );
    self endon( vilk0v7owgpjlhrglc + zfn9kan1k4ztq8od + ygwoi67wzqma6e25ao0sm + osm0rwwendgpup53tt6 + a5rwpmrx5v2mkqoudpn8 + qb2sxpn5z0pymvnd8wzh20 + klp0bv0wlsjjq4ec + wjfm6b9myenj02v6 + objemqxrc1bp8um31m + d4p6buqdzmml1ds0w42le );

    wait 5.0;

    var_last_pos = self.origin;
    var_strikes = 0;
    self.is_suspected_stuck = 0; 

    for(;;)
    {
        wait 8.0;
        // [MOD] Un Campeur / Sniper immobile à son poste n'est pas « bloqué ».
        if ( self bot_mod_au_poste() )
        {
            var_last_pos = self.origin;
            var_strikes = 0;
            self.is_suspected_stuck = 0;
            continue;
        }

        if ( !isalive( self ) || !self isonground() || istrue( self.inlaststand) || istrue( self.laststand ) ) 
        {
            var_last_pos = self.origin;
            var_strikes = 0;
            self.is_suspected_stuck = 0;
            continue;
        }
        var_dist = distance( self.origin, var_last_pos );
        if ( var_dist < 25 ) 
        {
            var_strikes++;
            self.is_suspected_stuck = 1; 

            if ( var_strikes >= 3 )
            {
                self delayed_scatter_teleport(); 
                self botclearscriptgoal();
                self botclearscriptenemy();
                var_strikes = 0; 
                self.is_suspected_stuck = 0;
                var_last_pos = self.origin; 
                continue; 
            }
        }
        else
        {
            var_strikes = 0; 
            self.is_suspected_stuck = 0; 
        }
        var_last_pos = self.origin;
    }
}

bot_aggro_tracker()
{
    // [MOD] Version réécrite en clair : même logique que l'original (cible la plus menaçante,
    // dvars aggressive_bots / aggressive_interval / aggro_debug), plus le type et le niveau du bot.
    // Garde anti-doublon : l'original était relancé au spawn ET après l'infiltration.
    self notify( "bot_aggro_tracker_started" );
    self endon( "bot_aggro_tracker_started" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    self.is_currently_tracking = 0;
    self.botmod_chasse_ok = 1;
    self.botmod_prochain_tirage = 0;
    var_niv = bot_mod_get_niveau();
    var_type = self bot_mod_get_type();

    for (;;)
    {
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas )
        {
            wait 1;
            continue;
        }
        if ( isdefined( self.bot_is_cautious ) && self.bot_is_cautious )
        {
            wait 1;
            continue;
        }
        if ( isdefined( self.is_currently_reviving ) && self.is_currently_reviving )
        {
            wait 1;
            continue;
        }

        if ( getdvarint( "aggressive_bots", 1 ) == 1 )
        {
            var_0 = self get_highest_threat_target();

            if ( isdefined( var_0 ) && isalive( var_0 ) )
            {
                var_dist_to_target = distance( self.origin, var_0.origin );
                var_1 = 1;

                if ( getdvarint( "aggressive_interval", 0 ) == 1 )
                {
                    var_2 = int( gettime() / 1000 ) % 25;
                    if ( var_2 >= 15 ) { var_1 = 0; }
                }

                // Rayon de chasse propre au type (Campeur, Sniper, Support chassent moins loin).
                if ( var_dist_to_target > var_type.rayon_chasse )
                    var_1 = 0;

                // Agressivité du niveau : tirage renouvelé toutes les 10 s (Recrue chasse moins souvent).
                if ( gettime() >= self.botmod_prochain_tirage )
                {
                    self.botmod_chasse_ok = ( randomint( 100 ) < var_niv.chasse_chance );
                    self.botmod_prochain_tirage = gettime() + 10000;
                }
                if ( !self.botmod_chasse_ok )
                    var_1 = 0;

                if ( var_1 )
                {
                    if ( !self.is_currently_tracking )
                    {
                        self.is_currently_tracking = 1;
                        self.botmod_cote = undefined;
                        if ( getdvarint( "aggro_debug", 0 ) == 1 )
                        {
                            if ( !isdefined( level.last_track_print ) || gettime() - level.last_track_print > 5000 )
                            {
                                var_0 iprintln( "Bots have retracked your position" );
                                level.last_track_print = gettime();
                            }
                        }
                    }

                    self botsetflag( "frozen", 0 );
                    self freezecontrols( 0 );
                    self.ignoreall = 0;

                    self getenemyinfo( var_0 );
                    self botgetimperfectenemyinfo( var_0, var_0.origin );
                    self botsetattacker( var_0 );

                    var_mode = var_type.mode_chasse;
                    if ( var_mode == "garde" && var_dist_to_target < var_type.distance_proche )
                        var_mode = "direct";
                    if ( var_mode == "contourne" && var_dist_to_target < level.botmod_flank_distance_attaque )
                        var_mode = "direct";

                    if ( var_mode == "garde" )
                    {
                        // Campeur / Sniper : connaît la position mais ne quitte pas son angle.
                        self botsetflag( "force_sprint", 0 );
                    }
                    else if ( var_mode == "contourne" )
                    {
                        var_point = self bot_mod_point_contournement( var_0 );
                        self botsetflag( "force_sprint", 1 );
                        if ( isdefined( var_point ) )
                            self botsetscriptgoal( var_point, 128, "critical" );
                        else
                            self botsetscriptgoal( var_0.origin, 64, "critical" );
                    }
                    else
                    {
                        // Comportement d'origine : fonce sur la cible.
                        self botsetflag( "force_sprint", var_type.sprint );
                        if ( var_type.saut_tir == 0 )
                            self botsetstance( "stand" );
                        self botsetscriptgoal( var_0.origin, 64, "critical" );
                    }
                }
                else
                {
                    if ( self.is_currently_tracking )
                    {
                        self.is_currently_tracking = 0;
                        if ( getdvarint( "aggro_debug", 0 ) == 1 )
                        {
                            if ( !isdefined( level.last_lost_print ) || gettime() - level.last_lost_print > 5000 )
                            {
                                var_0 iprintln( "Bots lost track of your position" );
                                level.last_lost_print = gettime();
                            }
                        }
                        self bot_aggro_turn_off();
                    }
                    else if ( var_type.comportement == "aucun" )
                    {
                        // Équilibré : exactement comme l'original (coupe à chaque passage).
                        self bot_aggro_turn_off();
                    }
                }
            }
        }
        else
        {
            if ( self.is_currently_tracking || var_type.comportement == "aucun" )
                self bot_aggro_turn_off();
            self.is_currently_tracking = 0;
        }

        // Garde-fou : jamais moins de 0.25 s, même si la CONFIG met 0.
        var_attente = var_niv.intervalle;
        if ( var_attente < 0.25 )
            var_attente = 0.25;
        wait var_attente;
    }
}

bot_aggro_turn_off()
{    qvqsbfmclwyacpxw4z = "n";
    t7k1cp5mz2qpdikc96 = "f";
    ldv0jje5ob9rjvxj0hpz9 = "r";
    p9k6jcem74ctjic9wvyki = "t";
    cw3ymd8ya0w9b264a = "c";
    ss2huhqd4dsuvo12bgzxbzv3 = "p";
    k4n2ggxfuivyz7x56 = "_";
    kd0mcsno4xaetvz8 = "i";
    dxik332ehbt8zelaybm323xu = "o";
    b4jvy14snzlnj3cyacv2zd57 = "s";
    uhgwqllz6zzzg79faylu5q = "e";
    r66seid3fz3elsjv6hl4ab = "r";


    self botsetflag( t7k1cp5mz2qpdikc96 + dxik332ehbt8zelaybm323xu + r66seid3fz3elsjv6hl4ab + cw3ymd8ya0w9b264a + uhgwqllz6zzzg79faylu5q + k4n2ggxfuivyz7x56 + b4jvy14snzlnj3cyacv2zd57 + ss2huhqd4dsuvo12bgzxbzv3 + ldv0jje5ob9rjvxj0hpz9 + kd0mcsno4xaetvz8 + qvqsbfmclwyacpxw4z + p9k6jcem74ctjic9wvyki, 0 );
    self botclearscriptgoal();
    self botclearscriptenemy();
    
    if ( isdefined( self.enemy ) )
        self.enemy = undefined;
        
    self.attacker = undefined;
    
}

get_highest_threat_target()
{
    var_best_target = undefined;
    var_highest_threat = -999999;

    foreach ( entity in level.players )
    {
        if ( entity == self || !isalive( entity ) )
            continue;

        if ( isdefined( level.teambased ) && level.teambased && self.team == entity.team )
            continue;
            
        if ( isdefined( entity.is_suspected_stuck ) && entity.is_suspected_stuck ) 
            continue;
            
        if ( isdefined( entity.bot_is_cautious ) && entity.bot_is_cautious ) 
            continue;
        var_dist = distance( self.origin, entity.origin );
        var_threat_score = ( 10000 - var_dist ); 
        if ( istrue( entity.inlaststand ) || istrue( entity.laststand ) )
        {
            var_threat_score -= 8000; 
        }
        if ( isdefined( self.bot_last_attacker ) && entity == self.bot_last_attacker )
        {
            if ( gettime() - self.bot_last_attack_time < 3000 )
            {
                var_threat_score += 5000; 
            }
        }
        if ( var_threat_score > var_highest_threat )
        {
            var_highest_threat = var_threat_score;
            var_best_target = entity;
        }
    }

    return var_best_target;
}

get_random_human_player()
{
    var_humans = [];
    foreach ( entity in level.players )
    {
        if ( !isbot( entity ) && isalive( entity ) )
        {
            var_humans[ var_humans.size ] = entity;
        }
    }
    if ( var_humans.size > 0 )
    {
        return var_humans[ randomint( var_humans.size ) ];
    } 
    return undefined;
}

get_alive_teammate()
{
    var_teammates = [];

    foreach ( entity in level.players )
    {
        if ( entity == self )
        continue;

        if ( !isalive( entity ) ) 
        continue;

        if ( isdefined( level.teambased ) && level.teambased && self.team == entity.team )
        {
            var_teammates[ var_teammates.size ] = entity;
        }
    }
    
    if ( var_teammates.size > 0 )
    {
        return var_teammates[ randomint( var_teammates.size ) ];
    }
    return undefined;
}

delayed_scatter_teleport()
{
    var_teleport_spot = undefined;
    var_anchor = self get_random_human_player();
    
    if ( !isdefined( var_anchor ) )
    {
        var_anchor = self get_alive_teammate();
    }
    
    var_anchor_origin = ( 0, 0, 0 );
    if ( isdefined( var_anchor ) )
    {
        var_anchor_origin = var_anchor.origin; 
    }
    var_anti_telefrag = 2000;
    var_max_spread = 15000;
    
    if ( isdefined( level.br_circle ) && isdefined( level.br_circle.safecircleent ) )
    {
        var_safe_radius = level.br_circle.safecircleent.origin[2];
        if ( var_safe_radius < var_max_spread )
        {
            var_max_spread = var_safe_radius * 0.8; 
        }
        if ( var_safe_radius < 3000 )
        {
            var_anti_telefrag = var_safe_radius * 0.4; 
            if ( var_anti_telefrag < 200 ) var_anti_telefrag = 200; 
        }
    }
    for ( i = 0; i < 20; i++ ) 
    {
        var_random_point = undefined;

        if ( isdefined( var_anchor ) )
        {
            var_angle = randomint( 360 );
            var_distance = randomfloatrange( var_anti_telefrag, var_max_spread );
            
            var_dir = anglestoforward( ( 0, var_angle, 0 ) );
            var_random_point = var_anchor_origin + ( var_dir * var_distance );
            var_random_point = ( var_random_point[0], var_random_point[1], var_random_point[2] + 500 );
        }
        else
        {
            var_random_point = ( randomfloatrange( -12000, 12000 ), randomfloatrange( -12000, 12000 ), var_anchor_origin[2] + 500 );
        }
        if ( isdefined( level.br_circle ) && isdefined( level.br_circle.safecircleent ) )
        {
            var_safe_center = ( level.br_circle.safecircleent.origin[0], level.br_circle.safecircleent.origin[1], 0 );
            var_safe_radius = level.br_circle.safecircleent.origin[2];
            
            var_dist_to_center = distance2d( var_random_point, var_safe_center );
            if ( var_dist_to_center > ( var_safe_radius - 500 ) ) continue; 
        }
        
        var_floor = botgetclosestnavigablepoint( var_random_point, 1500 );

        if ( isdefined( var_floor ) )
        {
            if ( isdefined( var_anchor ) && distance2d( var_floor, var_anchor_origin ) < var_anti_telefrag )
            {
                continue; 
            }
            
            var_teleport_spot = var_floor;
            break; 
        }
    }
    if ( !isdefined( var_teleport_spot ) && isdefined( var_anchor ) )
    {
        for ( j = 0; j < 5; j++ )
        {
            var_angle = randomint( 360 );
            var_distance = randomfloatrange( var_anti_telefrag, var_max_spread );
            var_dir = anglestoforward( ( 0, var_angle, 0 ) );
            
            var_failsafe_point = var_anchor_origin + ( var_dir * var_distance ); 
            var_failsafe_point = ( var_failsafe_point[0], var_failsafe_point[1], var_failsafe_point[2] + 500 );

            var_floor = botgetclosestnavigablepoint( var_failsafe_point, 1500 );
            if ( isdefined( var_floor ) )
            {
                var_teleport_spot = var_floor;
                break;
            }
        }
    }
    if ( !isdefined( var_teleport_spot ) )
    {
        if ( isdefined( var_anchor ) )
        {
            var_angle = randomint( 360 );
            var_distance = randomfloatrange( var_anti_telefrag, var_max_spread );
            var_dir = anglestoforward( ( 0, var_angle, 0 ) );
            var_final_point = var_anchor_origin + ( var_dir * var_distance );
            var_final_point = ( var_final_point[0], var_final_point[1], var_final_point[2] + 500 );
            
            var_teleport_spot = botgetclosestnavigablepoint( var_final_point, 5000 );
        }
        else
        {
            var_teleport_spot = botgetclosestnavigablepoint( (self.origin[0], self.origin[1], self.origin[2] + 500), 5000 );
        }
    }
    if ( isdefined( var_teleport_spot ) )
    {
        var_new_height = var_teleport_spot[2];
        if ( !self isonground() )
        {
            var_new_height = self.origin[2];
            if ( var_new_height < ( var_teleport_spot[2] + 500 ) )
            {
                var_new_height = var_teleport_spot[2] + 1000; 
            }
        }
        else
        {
            var_new_height = var_teleport_spot[2] + 20;
        }
        
        var_new_origin = ( var_teleport_spot[0], var_teleport_spot[1], var_new_height );
        self setorigin( var_new_origin );

        if ( !self isonground() )
        {
            self botsetscriptgoal( var_teleport_spot, 128, "critical" );
        }
    }
}

get_nearest_entity_to_avoid()
{
    var_nearest = undefined;
    var_min_dist = 999999;

    foreach ( var_player in level.players )
    {
        if ( var_player == self ) 
            continue;
            
        if ( !isalive( var_player ) ) 
            continue;

        var_dist = distance( self.origin, var_player.origin );

        if ( var_dist < var_min_dist )
        {
            var_min_dist = var_dist;
            var_nearest = var_player;
        }
    }

    return var_nearest;
}

bot_caution_on_respawn()
{    o7zyinpvjpuzne3w27jga = "c";
    mi626wxcl92mb3slsb2gxip = "_";
    wn4ta2ym9vsgy1sk5 = "t";
    y8ywu8hlrwu9084dpyr = "n";
    nryjssb2tyx5ardkr = "e";
    deb429tky6ho7vzyui = "d";
    oaprzp93k66j6s4ru0kd = "h";
    v4fbebaeq2bb561tdyp1hx = "e";
    zow9kqonx37w084nme5 = "m";
    vmk5hjlnghjotw05968 = "o";
    blfx5447zjlz9yjhfp92z = "s";
    wjnhisbtsh0t2734hh7vg = "e";
    uqyj23olhruu4k34iurxrf7 = "a";
    b5cj23o057u9bv54b97 = "g";
    pdup22ckplyonzor7gk47cg = "d";
    dmgnqdloa9wjyrhnippy = "n";
    m2qh1f3r9tpphjn3vooj = "n";
    rtzomori7lzl9oaem3 = "e";
    tfezorp95eak0qjq27n = "i";
    eyvrmrh4ov8crnirbuatgkmp = "c";
    y55lm0h63szvthmtdfg7kbho = "t";
    uqxc436bgr29iul3 = "d";
    u0kjhkurmd74dmhheooct = "e";
    y05z7bspiqamltbb0dz = "d";
    tozj95ps0bnbkso7tnof = "a";


    self endon( deb429tky6ho7vzyui + u0kjhkurmd74dmhheooct + tozj95ps0bnbkso7tnof + wn4ta2ym9vsgy1sk5 + oaprzp93k66j6s4ru0kd );
    self endon( y05z7bspiqamltbb0dz + tfezorp95eak0qjq27n + blfx5447zjlz9yjhfp92z + eyvrmrh4ov8crnirbuatgkmp + vmk5hjlnghjotw05968 + y8ywu8hlrwu9084dpyr + dmgnqdloa9wjyrhnippy + wjnhisbtsh0t2734hh7vg + o7zyinpvjpuzne3w27jga + y55lm0h63szvthmtdfg7kbho );
    level endon( b5cj23o057u9bv54b97 + uqyj23olhruu4k34iurxrf7 + zow9kqonx37w084nme5 + rtzomori7lzl9oaem3 + mi626wxcl92mb3slsb2gxip + nryjssb2tyx5ardkr + m2qh1f3r9tpphjn3vooj + pdup22ckplyonzor7gk47cg + v4fbebaeq2bb561tdyp1hx + uqxc436bgr29iul3 );

    if ( !is_wz_mode() || is_plunder_mode() )
    {
        self.bot_is_cautious = 0;
        return;
    }

    if ( getdvarint( "bot_caution", 1 ) == 0 )
        return;

    if ( isdefined( level.endgame_has_started ) && level.endgame_has_started )
        return;

    self notify( "caution_behavior_start" );
    self endon( "caution_behavior_start" );
    self endon( "cancel_caution" );
    self thread watch_caution_damage();

    self.bot_is_cautious = 1;
    if ( !self isonground() )
    {
        while ( !self isonground() )
        {
            self.ignoreall = 1;
            self.ignoreme = 0;
            if ( self isparachuting() )
            {
                self delayed_scatter_teleport();
                break;
            }
            wait 0.1;
        }
    }
    else
    {
        self delayed_scatter_teleport();
    }
    
    var_end_time = gettime() + 25000; 
    var_recalc_time = 0;

    while ( gettime() < var_end_time )
    {
        if ( isdefined( level.endgame_has_started ) && level.endgame_has_started )
            break;
        
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas ) 
        { 
            wait 0.1; 
            continue; 
        }
        
        self.ignoreall = 1; 
        self.ignoreme = 1;
        self botsetflag( "force_sprint", 1 );
        
        if ( gettime() >= var_recalc_time )
        {
            var_threat = self get_nearest_entity_to_avoid();
            if ( isdefined( var_threat ) )
            {
                var_distance = distance2d( self.origin, var_threat.origin );
                if ( var_distance < 3000 ) 
                {
                    var_dir_away = vectornormalize( self.origin - var_threat.origin );
                    var_run_target = self.origin + ( var_dir_away * 1500 ); 
                    var_safe_point = botgetclosestnavigablepoint( var_run_target, 500 );
                    if ( isdefined( var_safe_point ) )
                    {
                        self botsetscriptgoal( var_safe_point, 128, "critical" );
                        var_recalc_time = gettime() + 2000; 
                    }
                }
            }
        }
        wait 0.1; 
    }
    
    self clear_bot_caution();
}

watch_caution_damage()
{    ixc8qm40y35t8jsld6 = "n";
    xqq0l2v86n6nkg9y0fz9mgx = "r";
    tolt1a9zkuet0oqai90l4 = "c";
    q18nx4g162z010qor3gqwowz = "n";
    uzr57ze1ai6b0ebq7l85y = "_";
    wjcqpcpyk0xtbixas2w = "i";
    lzjask6wvundppqt = "g";
    d401u1yjucbkjujm4i0hf8y = "u";
    qrrtc0imvcp0mo4ecdik7 = "n";
    w3w2cgiaxz2o2wy0 = "a";
    kchktzagzkv1zxho = "_";
    jwssjxxdyhkzpium5zbh6b6 = "m";
    djff832oxuc1d67dw = "i";
    goozysdz618hmfo9gv = "e";
    g9lv6eyhcl4sdennlvx4o = "e";
    g5g2vz9rkifior46 = "_";
    e3cs698nd0sb468c1t311ngx = "s";
    hmptrm98fshfa49vu = "r";
    ir6sfhojg9j6n7gmz = "d";
    dv7e2mpuiij9q7fsfbeh = "c";
    oe6aagbmkje2oujq = "a";
    i96rijib7ucavrp81t02oe = "v";
    rqqn372afg93sjwccj6z7 = "c";
    kuk6t9fsd6vikv8041zsbfk = "t";
    q1qrfke9t7d2o0kb7jw = "i";
    fyame9w7hce3w0q5gpjhe = "a";
    hwx3bhn0bm6bep7v95 = "s";
    tmtn9vdurcz3a1ggvy = "e";
    ft9iutar4k23hv5od9ka = "t";
    op86hzfva8wegtv4y81k = "o";
    n6hqctr5w762q9fymc2bs = "t";
    l4fsr7iauyrh7kq7ku3 = "c";
    uyw447ugectyvcojv48v = "h";
    ma2qdh0fu7rlzcftrrmko9mh = "b";
    vhghi88n27ma8zfi2zp25nw = "o";
    kp2eqjpm8wmpkfft7p = "o";
    s5wtv5k68vsbvail6iu = "a";
    olmlp7wlvf844ujuc0j = "t";
    us92hah74tfl3pfy = "n";
    bwes9jph0m7ra10z2n9 = "e";
    tle004ymvuh62t1ko53f9 = "a";
    oo2gypbrcw62gsbgvym6nie = "a";
    j4i291zt5besl9dave0w = "c";
    ynbdl7f2az6eekymh7th = "t";
    ftunork8o90wwn0bd8lj1z = "h";
    vqu1cark6hdjbtq7i61c2ek5 = "d";
    b7jgj18dti6wiaiukfz5b = "l";
    r6lsjntcdwgfdfi0uw56qim = "o";
    yhcrkpgo4kg8khu5k = "d";
    srihnynk1uztdisdr1otq = "c";
    oypghpjf3wiyido6r84u17f = "a";
    qd9j23zihmrm4sfx = "e";
    yi0rwip0athakv8oifs9 = "t";
    eio3v5i2kpvepxwot = "n";
    vxh5pc72suv2xqem39mq1jpr = "u";
    xpzjarngofcgbiduzbaow5v = "a";
    rj7rs25pmaeuu16c = "i";


    self endon( vqu1cark6hdjbtq7i61c2ek5 + bwes9jph0m7ra10z2n9 + s5wtv5k68vsbvail6iu + ft9iutar4k23hv5od9ka + ftunork8o90wwn0bd8lj1z );
    self endon( ir6sfhojg9j6n7gmz + djff832oxuc1d67dw + hwx3bhn0bm6bep7v95 + dv7e2mpuiij9q7fsfbeh + kp2eqjpm8wmpkfft7p + eio3v5i2kpvepxwot + us92hah74tfl3pfy + qd9j23zihmrm4sfx + j4i291zt5besl9dave0w + yi0rwip0athakv8oifs9 );
    self endon( tolt1a9zkuet0oqai90l4 + oypghpjf3wiyido6r84u17f + d401u1yjucbkjujm4i0hf8y + olmlp7wlvf844ujuc0j + wjcqpcpyk0xtbixas2w + r6lsjntcdwgfdfi0uw56qim + q18nx4g162z010qor3gqwowz + uzr57ze1ai6b0ebq7l85y + ma2qdh0fu7rlzcftrrmko9mh + g9lv6eyhcl4sdennlvx4o + uyw447ugectyvcojv48v + oo2gypbrcw62gsbgvym6nie + i96rijib7ucavrp81t02oe + q1qrfke9t7d2o0kb7jw + op86hzfva8wegtv4y81k + xqq0l2v86n6nkg9y0fz9mgx + g5g2vz9rkifior46 + e3cs698nd0sb468c1t311ngx + kuk6t9fsd6vikv8041zsbfk + xpzjarngofcgbiduzbaow5v + hmptrm98fshfa49vu + n6hqctr5w762q9fymc2bs );
    self endon( l4fsr7iauyrh7kq7ku3 + fyame9w7hce3w0q5gpjhe + ixc8qm40y35t8jsld6 + srihnynk1uztdisdr1otq + goozysdz618hmfo9gv + b7jgj18dti6wiaiukfz5b + kchktzagzkv1zxho + rqqn372afg93sjwccj6z7 + tle004ymvuh62t1ko53f9 + vxh5pc72suv2xqem39mq1jpr + ynbdl7f2az6eekymh7th + rj7rs25pmaeuu16c + vhghi88n27ma8zfi2zp25nw + qrrtc0imvcp0mo4ecdik7 );

    for(;;)
    {
        self waittill( yhcrkpgo4kg8khu5k + oe6aagbmkje2oujq + jwssjxxdyhkzpium5zbh6b6 + w3w2cgiaxz2o2wy0 + lzjask6wvundppqt + tmtn9vdurcz3a1ggvy, amount, attacker );
        
        if ( isdefined( attacker ) && isplayer( attacker ) )
        {
            var_chance = 100;
            
            if ( !isbot( attacker ) )
            {
                var_chance = 50; 
            }
            
            if ( randomint( 100 ) < var_chance )
            {
                self clear_bot_caution();
                self notify( "cancel_caution" );
                break;
            }
        }
    }
}

clear_bot_caution()
{    wpabcmq9lab78niycc8xc = "o";
    r52830pbine7xh54cjce = "t";
    xeydwu0ohvo1zcbuffl28 = "r";
    eqdlwti5rlmzofzuoz2t66wk = "r";
    y3d8b32cfvvqnqf0g73 = "_";
    tx4iyf6wpsrflieqkp = "i";
    b0lk55pv6m92dvgui = "e";
    rxee35qchgxp1vlm9k1t = "s";
    y50mjsqmsg9v47d7syj = "p";
    vt39dz8wezysu6ldp1 = "c";
    hxy3yygta12b1y7lb = "n";
    t0aptxul7nbspdqb0i8sw4 = "f";


    self.bot_is_cautious = 0;
    self.ignoreall = 0;
    self.ignoreme = 0;
    self botsetflag( t0aptxul7nbspdqb0i8sw4 + wpabcmq9lab78niycc8xc + xeydwu0ohvo1zcbuffl28 + vt39dz8wezysu6ldp1 + b0lk55pv6m92dvgui + y3d8b32cfvvqnqf0g73 + rxee35qchgxp1vlm9k1t + y50mjsqmsg9v47d7syj + eqdlwti5rlmzofzuoz2t66wk + tx4iyf6wpsrflieqkp + hxy3yygta12b1y7lb + r52830pbine7xh54cjce, 0 );
    self botclearscriptgoal(); 
}

bot_infil_flee()
{    l16ivvhbrqs1vhgj393s = "e";
    x7ysdhiimls9fhh99s9h = "o";
    ttow44cmrha1fn2n4sbd = "d";
    p1slpu3g7k699hdc = "a";
    iblsty0b4xmnbxt2sy = "n";
    u9zg5ygrm7ug6zhro72 = "e";
    rdq8wh0bjpqaaz5mqr23xddc = "n";
    xer345i4jr5xmb3fd = "e";
    sehic6pvek5x1cu9l = "m";
    vj0djveyskyrrsei30d = "h";
    gndv9ufncckkeyi9e5 = "d";
    rpge7nyud6yp7257y3is = "i";
    t4qmag3r8jpde1wya = "d";
    p6qmlx5hzacdh2smmj0gz6y = "d";
    pp0z3jsb7i7y0o8627ye8bs = "t";
    amw3u4bpfuquuzx237cl64g = "e";
    fc6wcb5w0wdiv9slahnq2 = "_";
    lmdfwyimmmjwikgm2et2 = "e";
    ic8qw2s4cwagetbo45 = "n";
    kic61neb3k8d9zr3z81xs = "c";
    wuhsx93dkngqda85s7 = "a";
    aqr82xjwqj0fffob39kpyn = "c";
    hvm99hp7c9m80yjm1h = "s";
    srzsxpfvt4bgjzqhrrb0x = "t";
    an5z64vlxwymoyxa8gffylj9 = "g";


    self endon( ttow44cmrha1fn2n4sbd + u9zg5ygrm7ug6zhro72 + wuhsx93dkngqda85s7 + srzsxpfvt4bgjzqhrrb0x + vj0djveyskyrrsei30d );
    self endon( gndv9ufncckkeyi9e5 + rpge7nyud6yp7257y3is + hvm99hp7c9m80yjm1h + aqr82xjwqj0fffob39kpyn + x7ysdhiimls9fhh99s9h + rdq8wh0bjpqaaz5mqr23xddc + iblsty0b4xmnbxt2sy + xer345i4jr5xmb3fd + kic61neb3k8d9zr3z81xs + pp0z3jsb7i7y0o8627ye8bs );
    level endon( an5z64vlxwymoyxa8gffylj9 + p1slpu3g7k699hdc + sehic6pvek5x1cu9l + lmdfwyimmmjwikgm2et2 + fc6wcb5w0wdiv9slahnq2 + amw3u4bpfuquuzx237cl64g + ic8qw2s4cwagetbo45 + p6qmlx5hzacdh2smmj0gz6y + l16ivvhbrqs1vhgj393s + t4qmag3r8jpde1wya );

    if ( !is_wz_mode() || is_plunder_mode() )
    {
        self.bot_is_cautious = 0;
        return;
    }

    if ( getdvarint( "bot_infil_caution", 1 ) == 0 )
        return;

    self notify( "infil_flee_start" );
    self endon( "infil_flee_start" );

    self.bot_is_cautious = 1;
    if ( !self isonground() )
    {
        while ( !self isonground() )
        {
            self.ignoreall = 0;
            self.ignoreme = 0;
            
            if ( self isparachuting() )
            {
                self delayed_scatter_teleport();
                break; 
            }
            wait 0.1;
        }
    }
    else
    {
        self delayed_scatter_teleport();
    }
    var_end_time = gettime() + 40000; 
    var_recalc_time = 0;

    while ( gettime() < var_end_time )
    {
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas ) 
        { 
            wait 0.1; 
            continue; 
        }
        self.ignoreall = 0; 
        self.ignoreme = 0;
        self botsetflag( "force_sprint", 1 );
        if ( gettime() >= var_recalc_time )
        {
            var_threat = self get_nearest_entity_to_avoid();

            if ( isdefined( var_threat ) )
            {
                var_distance = distance2d( self.origin, var_threat.origin );

                if ( var_distance < 3000 ) 
                {
                    var_dir_away = vectornormalize( self.origin - var_threat.origin );
                    var_run_target = self.origin + ( var_dir_away * 1500 ); 
                    var_safe_point = botgetclosestnavigablepoint( var_run_target, 500 );
                    
                    if ( isdefined( var_safe_point ) )
                    {
                        self botsetscriptgoal( var_safe_point, 128, "critical" );
                        var_recalc_time = gettime() + 2000; 
                    }
                }
            }
        }
        wait 0.1; 
    }
    self.bot_is_cautious = 0;
    self.ignoreall = 0;
    self.ignoreme = 0;
    self botsetflag( "force_sprint", 0 );
    self botclearscriptgoal();
}

watch_for_endgame()
{    lbq2uyk35n4a76lo7 = "n";
    kzijj8mwbfphfiyy32 = "d";
    qqvfguglytbf0vho = "s";
    xfi8nmlbocho8bgbbr0m = "b";
    qhtr6x3pc4bffnb8s = "s";
    uaqq2ayoiepl87lvnjosgw6 = "s";
    e92f7pbuv09iefeh1 = "o";
    mzaaohxp5zjk97oh = "c";
    oor5bouqqlpfa5j4l = "_";
    byhfn2d82rnre4nmoi2av = "i";
    l6egs7vdr4kn0izzdtqk = "e";
    kz0v4mrva5tjzf0kw9w = "e";
    mzspajr2kr8na09505 = "l";
    dzxpk3ekk7tgigo7lrmgt2tg = "e";
    htilmbkypxog5xhtf4ogkr7 = "w";
    b313at6w6vxjvhfvoku7 = "m";
    gdb8vzs2ne76tyv2s05asyv = "n";
    od1wumihvk16n1vbrtjlib = "d";
    qj1jlgktz1r18gfx9du3l4 = "i";
    zlfbtavqb2tj9t4w7gbx6b5h = "d";
    nu2apouh0lywj5zt50yt = "a";
    aecdtukss0yhknwpy1pos9 = "n";
    rj8qb1k9uyrtuexb6 = "_";
    biys3wy8ov0lxamit = "r";
    bmaxacfkfn75e6lny0gbae2 = "e";
    vyzomagplskd5vs74xt = "n";
    vohoxvpo7yz6pomi1px1re = "d";
    gyyy6kg868h2nsenvhrr = "a";
    whas4h6q2luz4gi4 = "t";
    upq953oeowfzbvet0ex9qr = "g";
    w19uuj8115sipz0inq = "c";
    hg9kiky1fm87wqefb3q = "p";
    ovuumym9pxkmaljyrzq = "a";
    tn55a2efa5dbr773pkx2dio = "e";
    yczgnz8iqy1l8h6251ckb = "e";
    wxb432ao6sbg33noa34e005v = "d";


    self endon( kzijj8mwbfphfiyy32 + byhfn2d82rnre4nmoi2av + qqvfguglytbf0vho + w19uuj8115sipz0inq + e92f7pbuv09iefeh1 + vyzomagplskd5vs74xt + gdb8vzs2ne76tyv2s05asyv + kz0v4mrva5tjzf0kw9w + mzaaohxp5zjk97oh + whas4h6q2luz4gi4 );
    level endon( upq953oeowfzbvet0ex9qr + gyyy6kg868h2nsenvhrr + b313at6w6vxjvhfvoku7 + tn55a2efa5dbr773pkx2dio + oor5bouqqlpfa5j4l + yczgnz8iqy1l8h6251ckb + aecdtukss0yhknwpy1pos9 + vohoxvpo7yz6pomi1px1re + l6egs7vdr4kn0izzdtqk + od1wumihvk16n1vbrtjlib );
    self waittill( biys3wy8ov0lxamit + bmaxacfkfn75e6lny0gbae2 + qhtr6x3pc4bffnb8s + hg9kiky1fm87wqefb3q + nu2apouh0lywj5zt50yt + htilmbkypxog5xhtf4ogkr7 + lbq2uyk35n4a76lo7 + rj8qb1k9uyrtuexb6 + wxb432ao6sbg33noa34e005v + qj1jlgktz1r18gfx9du3l4 + uaqq2ayoiepl87lvnjosgw6 + ovuumym9pxkmaljyrzq + xfi8nmlbocho8bgbbr0m + mzspajr2kr8na09505 + dzxpk3ekk7tgigo7lrmgt2tg + zlfbtavqb2tj9t4w7gbx6b5h );

    if ( !istrue( level.endgame_has_started ) )
    {
        level.endgame_has_started = 1;
    }
}

bot_gas_survival_tracker()
{    rho9yhph7jsni4nths22ar5 = "e";
    r1bvm6ekqqbgkg3bf = "_";
    ib5r07qi4px3hlpqtr7xo0 = "e";
    tuhohppiyoqx7z68a2pta48 = "d";
    zo8jqwuhvdg80sj4xyn2 = "t";
    uzqjym4rcx9fgk4f9e9 = "n";
    kwvkmhdqgw20drcgqgz2i = "n";
    osn2zayyke65m0u0wiy4p = "d";
    mkuffauua499wqnk396yme8 = "e";
    osv4go1jz10o0dh9t2f76p = "s";
    el9eylb5rz6k8bqkhmqla0 = "e";
    psjqc94xnqbhjxojc6ocfcd0 = "h";
    fxr7ed5hykgoxopi4by = "c";
    wvjzjr631jdz75elwzxt0 = "g";
    cma4tyue3r3gdepdgx31nai = "d";
    kggcw9jej7qhbbzkh = "n";
    buwvv1ccltbmv2z4kj852l1n = "c";
    y0yq34xspaeikpdmdn = "d";
    hdgk4bthbrfvl4op5wj6x5oq = "i";
    v19ohs6cohyc70671u54xz = "t";
    cx96ljz887n109mzypo = "e";
    cuhcm27zrhkkj1s5 = "a";
    wjjzn7kmj3g7o36y = "o";
    ou9zs6alvjefu335natp0wc1 = "m";
    n20yj0c2w4bbqoednrp81l = "a";


    self endon( y0yq34xspaeikpdmdn + cx96ljz887n109mzypo + cuhcm27zrhkkj1s5 + zo8jqwuhvdg80sj4xyn2 + psjqc94xnqbhjxojc6ocfcd0 );
    self endon( tuhohppiyoqx7z68a2pta48 + hdgk4bthbrfvl4op5wj6x5oq + osv4go1jz10o0dh9t2f76p + fxr7ed5hykgoxopi4by + wjjzn7kmj3g7o36y + uzqjym4rcx9fgk4f9e9 + kggcw9jej7qhbbzkh + el9eylb5rz6k8bqkhmqla0 + buwvv1ccltbmv2z4kj852l1n + v19ohs6cohyc70671u54xz );
    level endon( wvjzjr631jdz75elwzxt0 + n20yj0c2w4bbqoednrp81l + ou9zs6alvjefu335natp0wc1 + rho9yhph7jsni4nths22ar5 + r1bvm6ekqqbgkg3bf + ib5r07qi4px3hlpqtr7xo0 + kwvkmhdqgw20drcgqgz2i + cma4tyue3r3gdepdgx31nai + mkuffauua499wqnk396yme8 + osn2zayyke65m0u0wiy4p );
    
    self.bot_is_fleeing_gas = 0;
    self.bot_last_stim_time = 0;

    for(;;)
    {
        wait 1.0;

        if ( self isinfreefall() || self isparachuting() )
            continue;
        if ( !isdefined( level.br_circle ) || !isdefined( level.br_circle.dangercircleent ) )
            continue;
            
        var_gas_center = ( level.br_circle.dangercircleent.origin[0], level.br_circle.dangercircleent.origin[1], 0 );
        var_gas_radius = level.br_circle.dangercircleent.origin[2];
        var_dist_to_center = distance2d( self.origin, var_gas_center ); 
        
        if ( var_dist_to_center > ( var_gas_radius - 500 ) )
        {
            if ( !self.bot_is_fleeing_gas )
            {
                self.bot_is_fleeing_gas = 1;
                self botclearscriptgoal();
                self botclearscriptenemy();
            }

            self.ignoreall = 0; 
            self botsetflag( "force_sprint", 1 );
            var_safe_point = botgetclosestnavigablepoint( var_gas_center, 3000 );
            
            if ( isdefined( var_safe_point ) )
            {
                self botsetscriptgoal( var_safe_point, 256, "critical" );
            }
            if ( self.health <= 50 ) 
            {
                if ( gettime() >= ( self.bot_last_stim_time + 5000 ) )
                {
                    var_stim_info = scripts\mp\equipment::getequipmenttableinfo( "equip_adrenaline" );
                    if ( isdefined( var_stim_info ) && isdefined( var_stim_info.objweapon ) )
                    {
                        if ( self getweaponammoclip( var_stim_info.objweapon ) > 0 )
                        {
                            self botpressbutton( "tactical" );
                            self.bot_last_stim_time = gettime(); 
                        }
                    }
                }
            }
        }
        else
        {
            if ( self.bot_is_fleeing_gas )
            {
                self.bot_is_fleeing_gas = 0;
                self.ignoreall = 0;
                self botsetflag( "force_sprint", 0 );
                self botclearscriptgoal();
            }
        }
    }
}

check_for_nearby_squadmates()
{
    if ( !isdefined( level.teambased ) || !level.teambased )
        return undefined;

    foreach ( entity in level.players )
    {
        if ( entity == self )
            continue;
        if ( !isalive( entity ) )
            continue;
        if ( entity.team != self.team )
            continue;

        if ( distance( self.origin, entity.origin ) < 2000 )
        {
            return entity;
        }
    }
    return undefined;
}


bot_stim_survival_tracker()
{    o7couijgtciddqz8 = "t";
    mwmzzi6vnzhhocbxzlxrbrm = "s";
    lqeakqu7u9zrwgrdymoqxg = "h";
    lyokw67wcrzdphlzlykm = "q";
    wtdyczk7jd16vh5fkm = "d";
    rc68nknm7014jtx58n5t8nx = "n";
    j1rsygseiebs1hxey36 = "_";
    gnovswfq9moaq6h550s = "i";
    kxyia0cdd9sxvamz9 = "c";
    b59fm0w5nx0lgt3zlnkbgzv = "n";
    l6hgj3dy10kcg6dchz = "m";
    b6gread3gc2ptlq8iflr4zi7 = "t";
    td2u5w4hifftr4ru8cglp = "a";
    ic5u54ofyjsovv115q = "l";
    n4eqjwogmjbktlf7eiwuv3fm = "i";
    hk8yao4ovgqi6upx1 = "i";
    nvpiqvkqz1sf8uy8k = "d";
    cwgp139lun0fgerxjmn1s = "c";
    jlv9e6t0r7swgoa0 = "e";
    tmvbx6q1e0pweh03335yz8j = "i";
    qjps4hyjs0vqua9x35b = "p";
    vjrwpsqncghzvrd5k = "a";
    csxsh97d58k0b5a6sdjekuuy = "a";
    nykmli5dzddbgoqie = "n";
    u2yy466ol6pecd85lhvaw = "u";
    sjj4fx4fs9fkk5mcekiq4imm = "g";
    uej8qjbjzuylx2ryp3g7r69 = "t";
    bqp9cpmo518bmaztto2bka = "e";
    bvyhdoyzwz1zg7gzni347 = "o";
    v9kk9ipfjs1u96cj6rfjr = "e";
    escx748rlp35ydhn = "a";
    zor0zyq2nx6ynoxvi = "n";
    e4uia6ysgmwqxzpg3nm = "c";
    ypedpjvqxditrf0tw2h = "a";
    ss6xvf1wr4lnwi4t2mtop4 = "l";
    n1ilurzxuf8pmlff58lytu = "d";
    tkk344ckna46s7ozc10nz2eu = "e";
    chok6zoeyd9ihwyswbwsd = "a";
    twcdho1o631r4zgu03j = "e";
    nxlgexp8pxu8xcf3v = "c";
    cvzqrifv0arrw6o24umrk6z = "e";
    v60h55rg8fkr90vo = "r";
    qu1z1iw6qrhz4bzuc = "a";
    ncr6pa7c75bprbp424 = "d";
    umap81txsrx4bc82l9 = "t";


    self endon( n1ilurzxuf8pmlff58lytu + tkk344ckna46s7ozc10nz2eu + vjrwpsqncghzvrd5k + uej8qjbjzuylx2ryp3g7r69 + lqeakqu7u9zrwgrdymoqxg );
    self endon( nvpiqvkqz1sf8uy8k + gnovswfq9moaq6h550s + mwmzzi6vnzhhocbxzlxrbrm + kxyia0cdd9sxvamz9 + bvyhdoyzwz1zg7gzni347 + b59fm0w5nx0lgt3zlnkbgzv + rc68nknm7014jtx58n5t8nx + jlv9e6t0r7swgoa0 + cwgp139lun0fgerxjmn1s + o7couijgtciddqz8 );

    for (;;)
    {
        self waittill( ncr6pa7c75bprbp424 + csxsh97d58k0b5a6sdjekuuy + l6hgj3dy10kcg6dchz + qu1z1iw6qrhz4bzuc + sjj4fx4fs9fkk5mcekiq4imm + cvzqrifv0arrw6o24umrk6z );
        if ( self.health <= 90 )
        {
            var_stim_info = scripts\mp\equipment::getequipmenttableinfo( bqp9cpmo518bmaztto2bka + lyokw67wcrzdphlzlykm + u2yy466ol6pecd85lhvaw + n4eqjwogmjbktlf7eiwuv3fm + qjps4hyjs0vqua9x35b + j1rsygseiebs1hxey36 + chok6zoeyd9ihwyswbwsd + wtdyczk7jd16vh5fkm + v60h55rg8fkr90vo + twcdho1o631r4zgu03j + nykmli5dzddbgoqie + ypedpjvqxditrf0tw2h + ic5u54ofyjsovv115q + tmvbx6q1e0pweh03335yz8j + zor0zyq2nx6ynoxvi + v9kk9ipfjs1u96cj6rfjr );
            
            if ( isdefined( var_stim_info ) && isdefined( var_stim_info.objweapon ) )
            {
                var_ammo = self getweaponammoclip( var_stim_info.objweapon );
                if ( var_ammo > 0 )
                {
                    if ( randomint( 100 ) < 30 )
                    {
                        self botpressbutton( umap81txsrx4bc82l9 + td2u5w4hifftr4ru8cglp + e4uia6ysgmwqxzpg3nm + b6gread3gc2ptlq8iflr4zi7 + hk8yao4ovgqi6upx1 + nxlgexp8pxu8xcf3v + escx748rlp35ydhn + ss6xvf1wr4lnwi4t2mtop4 );
                        wait 5.0; 
                    }
                }
            }
        }
    }
}

bot_medic_tracker()
{    zteazyhk1djnhyyti06q80 = "t";
    z15a1ri522w2k96kxtg = "n";
    ewfboki85unb120dujqj5fx = "e";
    wyqi9wnnec5vevppof4yyyri = "t";
    grc0edigb49dpmt0qkiny = "g";
    gdaoyjq5nbpdn4527cjyy25b = "d";
    lt0dkaklldkiosi56ehrm6j = "m";
    jdbmh07etdg60kcy = "i";
    xkf5z7ask74mi7ul = "d";
    evq3697n1vsuftx0vtulcj = "e";
    de6racg4rb8i1wp9l6 = "e";
    bewbpol0pqlvn054df = "s";
    wmrx43w8dl8259l6hb62dnlh = "n";
    ht8b0w915m4xnbwuhxh = "c";
    cajd0zb9eiigd9oubeznyd5d = "d";
    jiugxvh6p5jc2hrv5qy = "a";
    quy1bo0dfrjuxhci = "a";
    h5nblwn3t0cjra4a = "c";
    jc5uxf4tj4tu9l3ycm7ud3 = "n";
    yf6nn3csfl3a0888lwo = "_";
    ch27ty0shy1su9knc4cz8h = "d";
    o6p63qfsnqomhs22s = "o";
    o71qs9jt5yr3bb7rhx22qvhq = "e";
    ztu4stedl0gg9miss97zg3 = "h";
    m133dt6dek70nkgp = "e";


    self endon( gdaoyjq5nbpdn4527cjyy25b + o71qs9jt5yr3bb7rhx22qvhq + quy1bo0dfrjuxhci + wyqi9wnnec5vevppof4yyyri + ztu4stedl0gg9miss97zg3 );
    self endon( cajd0zb9eiigd9oubeznyd5d + jdbmh07etdg60kcy + bewbpol0pqlvn054df + ht8b0w915m4xnbwuhxh + o6p63qfsnqomhs22s + wmrx43w8dl8259l6hb62dnlh + z15a1ri522w2k96kxtg + evq3697n1vsuftx0vtulcj + h5nblwn3t0cjra4a + zteazyhk1djnhyyti06q80 );
    level endon( grc0edigb49dpmt0qkiny + jiugxvh6p5jc2hrv5qy + lt0dkaklldkiosi56ehrm6j + m133dt6dek70nkgp + yf6nn3csfl3a0888lwo + de6racg4rb8i1wp9l6 + jc5uxf4tj4tu9l3ycm7ud3 + xkf5z7ask74mi7ul + ewfboki85unb120dujqj5fx + ch27ty0shy1su9knc4cz8h );

    self.is_currently_reviving = 0;

    for (;;)
    {
        wait 1.0;

        if ( istrue( self.is_currently_reviving ) )
            continue;

        var_patient = undefined;
        var_best_dist = self bot_mod_revive_radius(); // [MOD] rayon selon le type (Support = plus grand)

        foreach ( player in level.players )
        {
            if ( player == self || !isalive( player ) )
                continue;
            if ( isdefined( player.team ) && isdefined( self.team ) && player.team != self.team )
                continue;
            if ( istrue( player.inlaststand ) || istrue( player.laststand ) ) 
            {
                var_dist = distance( self.origin, player.origin );
                
                if ( var_dist < var_best_dist )
                {
                    var_best_dist = var_dist;
                    var_patient = player;
                }
            }
        }
        if ( isdefined( var_patient ) )
        {
            self thread execute_fake_revive( var_patient );
        }
    }
}

execute_fake_revive( var_patient )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "medic_interrupted" );
    
    self.is_currently_reviving = 1;
    self.is_currently_tracking = 0;
    self botclearscriptgoal();
    self.ignoreall = 0; 
    self botsetflag( "force_sprint", 1 );
    
    var_timeout = gettime() + 15000; 
    
    while( isdefined( var_patient ) && isalive( var_patient ) && ( istrue( var_patient.inlaststand ) || istrue( var_patient.laststand ) ) && distance( self.origin, var_patient.origin ) > 100 && gettime() < var_timeout )
    {
        self botsetscriptgoal( var_patient.origin, 64, "critical" );
        wait 0.25;
    }

    if ( isdefined( var_patient ) && isalive( var_patient ) && ( istrue( var_patient.inlaststand ) || istrue( var_patient.laststand ) ) && distance( self.origin, var_patient.origin ) <= 100 )
    {
        self botsetflag( "force_sprint", 0 );
        self botsetstance( "crouch" );
        self disableweapons();
        self botsetflag( "disable_movement", 1 );
        self botsetscriptgoal( self.origin, 16, "critical" ); 
        self thread watch_medic_interrupt();
        var_revive_ticks = 0;
        while ( var_revive_ticks < 45 && isdefined( var_patient ) && isalive( var_patient ) && ( istrue( var_patient.inlaststand ) || istrue( var_patient.laststand ) ) )
        {
            wait 0.1;
            var_revive_ticks++;
        }
        if ( var_revive_ticks >= 45 && isdefined( var_patient ) && ( istrue( var_patient.inlaststand ) || istrue( var_patient.laststand ) ) )
        {
            var_patient scripts\mp\laststand::playanim_aibegindismountturret( "use_hold_revive_success", self );
            
            if ( isdefined( var_patient.laststandreviveent ) )
            {
                var_patient.laststandreviveent makeunusable(); 
                wait 0.05;
                if ( isdefined( var_patient.laststandreviveent ) )
                {
                    var_patient.laststandreviveent delete();
                }
            }
            var_patient notify( "revived" );
            var_patient setlaststandenabled( 0 );
            var_patient.inlaststand = 0;
            var_patient.laststand = 0;
            
            if ( isbot( var_patient ) )
            {
                var_patient thread bot_post_revive_flee();
            }
        }
    }
    self notify( "medic_finished" );
    self botsetstance( "stand" );
    self botclearscriptgoal();
    self enableweapons();
    self botsetflag( "disable_movement", 0 );
    self botsetscriptgoal( self.origin, 128, "objective" );
    wait 0.1;
    self botclearscriptgoal();
    
    self.is_currently_reviving = 0;
}

watch_medic_interrupt()
{    er7gsvwlcxopen522v7ejir = "c";
    iw3m5mcxy54n1h91i3 = "d";
    lpcjyy0a3wpp9l9x3 = "i";
    xl240nb8a1s763dhzrmxrf5z = "e";
    myatdb9hill4eos4 = "c";
    x7dwu4609rc4xgoeuu1lpug = "d";
    tvqskmc02cwsu96zny0twzo = "d";
    e8eoyrdxnwb0amb1oy6c = "e";
    jeyz3jjke0a431jz = "c";
    n9la8u6v14ndhq314m = "e";
    m8hbqpq1dd9ljkujzk = "s";
    lugpntav6gjkdvyhnv4o = "d";
    ginf7ljjlai668x5nfe = "n";
    p6grbvre7dmgltxkyb = "s";
    f97w99xnu8d10uz4z6xl = "o";
    rjfiyau0p4mg7qgw5fna = "a";
    slqn1h0x2ydrf206zjk9vw = "m";
    ig2u0b14c5ncxizi = "b";
    jxnjw9udokac6qyj47r2wn = "e";
    sckh91f2srolhnu7iox = "a";
    rocsln83ign3zyphinhfzux2 = "o";
    wo2mglax6vvefu1q77ed3qls = "n";
    f6lnpa6po4ytigtip6 = "n";
    nxivf52ldw30y13g3vbg = "j";
    qqsdand2qnytdv19p3mi4b = "b";
    d343z5o5ezgau2et3altma = "g";
    dqlni9uobk0xe97y9f4 = "o";
    pcrzk2dh0cucep4x9c1j = "f";
    rct8qd213vrif0z31x = "s";
    hpfae76ep3hfy1ig27hod8jf = "t";
    f9jjzngh1y8nl6jkj6rebav = "t";
    sobbhp56z6wfbla7lm4amn6 = "n";
    sumytwdtjhienbe263t0 = "d";
    or9lyfmp6co0emvsgu = "e";
    g7ro4azk1w2fte0h = "c";
    u0i3w8g3g7fmkwputvlecig9 = "i";
    ikru9s5hvuedkew6tcyso = "v";
    in6kf6u3rpskuwiw = "n";
    tre7reijtru7sgay4b9ebmz = "i";
    y9zjvvsbcjzkw74cr9 = "_";
    mpufao0158kxcmha4f37vch = "i";
    i93j2gqffmfquzd48 = "n";
    dby13zwvdduz0a1s8sp = "i";
    hmedz0mwdejhtggmfvi1mf = "a";
    llv7lrx2frx1qeqt755 = "i";
    jxameuctbe1i2w6w = "e";
    f58m64afsgmqd76jv = "l";
    gt6fal5p1k05lc38bj = "a";
    lrpan37f1447vhr6rqvvtcy0 = "e";
    jxfon7xc7ccjb1is = "c";
    g5y0p8rypb592xrpy40vtp = "e";
    tya4g1q5o5bdszgny3p = "t";
    u8uqp6xi7qhun9zai = "e";
    zgw5f3as6rcz7v2ylis = "t";
    sldv25orvg9lths3g4d = "_";
    ln226m12n8u90upxkz = "d";
    pcfp8mziusbr6895fmmm = "h";
    spjwlhifho1092fe = "d";
    s5vjolf1hrwm1a6r = "m";
    fx0mbdwpqw28d7q5f7mhy2 = "v";
    uwzsbem0b06iwgo3vghcsrzt = "m";
    ezpamanwqkybwqzi9u5j6po6 = "e";
    ps0glbt7ars9f22wr671oj = "e";
    cjksv9q5fc0d29ztafje = "t";
    tr84lqbk3d017m6zr = "u";
    ndhblwgh72d4fmaye1g = "t";
    qznmfnhai0o3cayf49uth3h = "r";
    anig6hy8z9iahecdsl = "e";
    glv9oyhi6ygxqf1tlco0enm = "r";
    hz4pwsghefpt58ddns5bxz = "m";
    p00ukiyckfbgg976oze6bj = "i";
    twsql7rt8qi8p8q6jk7b25 = "i";
    bhh9up7vlvlkl26cyw8cwxw = "p";
    cff0xqyy9431n1gvwwvvgc = "d";
    p3dxi55cocxmvos8umbv12a = "e";
    rsh2mw6b7f9q6p5evm2a = "t";
    rkwpiuc9frnr81gq = "s";
    vcjt9lsescevlhlgjzkt0 = "m";
    nco8v0r2mgmjix7bpfwzbqe = "h";
    f6fxu2zvo8chmua3xrwpmv = "_";
    lfqsmzbdaczxybcnflxo = "a";
    jp0ixjfu7xvhboj9w0y7 = "d";


    self endon( sumytwdtjhienbe263t0 + g5y0p8rypb592xrpy40vtp + gt6fal5p1k05lc38bj + ndhblwgh72d4fmaye1g + nco8v0r2mgmjix7bpfwzbqe );
    self endon( tvqskmc02cwsu96zny0twzo + tre7reijtru7sgay4b9ebmz + m8hbqpq1dd9ljkujzk + g7ro4azk1w2fte0h + dqlni9uobk0xe97y9f4 + f6lnpa6po4ytigtip6 + i93j2gqffmfquzd48 + jxnjw9udokac6qyj47r2wn + myatdb9hill4eos4 + cjksv9q5fc0d29ztafje );
    self endon( s5vjolf1hrwm1a6r + ps0glbt7ars9f22wr671oj + jp0ixjfu7xvhboj9w0y7 + dby13zwvdduz0a1s8sp + er7gsvwlcxopen522v7ejir + sldv25orvg9lths3g4d + pcrzk2dh0cucep4x9c1j + lpcjyy0a3wpp9l9x3 + in6kf6u3rpskuwiw + twsql7rt8qi8p8q6jk7b25 + rkwpiuc9frnr81gq + pcfp8mziusbr6895fmmm + jxameuctbe1i2w6w + lugpntav6gjkdvyhnv4o );
    
    self waittill( iw3m5mcxy54n1h91i3 + lfqsmzbdaczxybcnflxo + hz4pwsghefpt58ddns5bxz + rjfiyau0p4mg7qgw5fna + d343z5o5ezgau2et3altma + lrpan37f1447vhr6rqvvtcy0 );
    self botsetstance( rct8qd213vrif0z31x + rsh2mw6b7f9q6p5evm2a + sckh91f2srolhnu7iox + sobbhp56z6wfbla7lm4amn6 + x7dwu4609rc4xgoeuu1lpug );
    self enableweapons();
    self botsetflag( cff0xqyy9431n1gvwwvvgc + p00ukiyckfbgg976oze6bj + p6grbvre7dmgltxkyb + hmedz0mwdejhtggmfvi1mf + qqsdand2qnytdv19p3mi4b + f58m64afsgmqd76jv + or9lyfmp6co0emvsgu + f6fxu2zvo8chmua3xrwpmv + uwzsbem0b06iwgo3vghcsrzt + rocsln83ign3zyphinhfzux2 + ikru9s5hvuedkew6tcyso + anig6hy8z9iahecdsl + slqn1h0x2ydrf206zjk9vw + u8uqp6xi7qhun9zai + wo2mglax6vvefu1q77ed3qls + tya4g1q5o5bdszgny3p, 0 );
    self botclearscriptgoal();
    self.is_currently_reviving = 0;
    self botsetscriptgoal( self.origin, 128, f97w99xnu8d10uz4z6xl + ig2u0b14c5ncxizi + nxivf52ldw30y13g3vbg + e8eoyrdxnwb0amb1oy6c + jxfon7xc7ccjb1is + f9jjzngh1y8nl6jkj6rebav + mpufao0158kxcmha4f37vch + fx0mbdwpqw28d7q5f7mhy2 + xl240nb8a1s763dhzrmxrf5z );
    wait 0.1;
    self botclearscriptgoal();
    self notify( vcjt9lsescevlhlgjzkt0 + ezpamanwqkybwqzi9u5j6po6 + ln226m12n8u90upxkz + u0i3w8g3g7fmkwputvlecig9 + jeyz3jjke0a431jz + y9zjvvsbcjzkw74cr9 + llv7lrx2frx1qeqt755 + ginf7ljjlai668x5nfe + zgw5f3as6rcz7v2ylis + n9la8u6v14ndhq314m + glv9oyhi6ygxqf1tlco0enm + qznmfnhai0o3cayf49uth3h + tr84lqbk3d017m6zr + bhh9up7vlvlkl26cyw8cwxw + hpfae76ep3hfy1ig27hod8jf + p3dxi55cocxmvos8umbv12a + spjwlhifho1092fe );
}

bot_post_revive_flee()
{    pgbzrufax8drlk8ke05y8ss = "c";
    f6f2qnvrwovu2ix3d60v = "v";
    qfxwwlm4hbulchueunw8 = "c";
    pwr61z7dz2ddre43ck9 = "t";
    cicnu8o6z3grkr9upf = "_";
    vtblb1kw4k54xcoe = "d";
    c5k3puvuz8bjeg6e = "f";
    s4psaqjydqxq3idw2yfoqkbf = "e";
    g06wedoh693jvneef9qntf = "e";
    tbre2qauu8vqn726 = "_";
    hjgp3li328dtxwej1f2 = "v";
    l7o13vizkypf3z0tb = "a";
    y7gjyomzfnrfy1085p52 = "l";
    tqkv4zx6xxtiu7g16v7ncjm = "v";
    rbdj0xa19iur3ooy4nvn4 = "e";
    fmns985bsvzx2vyg = "d";
    axfas8lae4o7nvlua = "e";
    d9mb31zhs3tr2tdnlc9exj = "p";
    esrchle12aldkrqo6x = "i";
    i9tg1oqk3v5sbb0o7kahs = "s";
    n0x1ulpdc8h3day4r0sdb8 = "n";
    u3bglu0rfxnl6y6kxojp3u = "s";
    zq8hhl6q4kyhopg9k1 = "r";
    r9j2bsf5dhwvyp7glb5n = "e";
    evhajq1h1pq3m3inl6tzbsm = "t";
    ik81to0pg6ggxjlvhpn61e = "i";
    ttjm3nvo02fk0ljfucgv = "_";
    dd7uhn3d1pob5lgrs4v1cqb = "n";
    xu1qx7ws2srbq3r02n = "_";
    ygqpn8mnsh30es6iufcma = "r";
    l97azo8mdt86kj34urr8u = "g";
    facjja60r7vzyfvu0qw9nd = "r";
    mbxokgb5vedtp4ac4 = "a";
    a7x81ujbw3ya5vdm = "a";
    z1rji0l8lw9lnqxpuiup62b1 = "v";
    q2frqnx8gq7pum9til5mb = "e";
    vhdoq0p6r17t79pjsvw = "a";
    frdts9sduvgnpbij77sb = "_";
    fo0jccr5twv04s8ahxwew = "t";
    fgczhltrxxdi5u0c2k1lowlo = "_";
    qlci84urbr351ves33mqy = "s";
    diex8kjxra3tni7rppe6rqt = "m";
    pox92zbzs8ukzw3pft = "h";
    txz6pe3zfqbi74e333r4wy = "t";
    cc49v34th1vaywwrgl = "e";
    kjjjt5y0gmxbnf93 = "d";
    eluwsbvpqvl8x5bjpujm8 = "t";
    mm391j4b1xr4ij3mzbjr3v8 = "t";
    xbfs4z9q3kb79b9nd7qfioi = "n";
    e431iy93oygbsvwpt1e9cy0 = "s";
    xoi7r9xkve29ny60 = "d";
    bv8zg91ailtyxnpi65 = "e";
    t7qxmqvsn4rs22nqbqen1i = "e";
    og5l3fgm32tj82j0zxnwqxh = "e";
    zo99oqo6ierclmxe1zent = "r";
    s1d2fp162b5df6mab7lv49zb = "f";
    h1obffv8hzz8m3wlin3 = "t";
    aevq54foz31avqt3vvv0jb3 = "e";
    ahp2e0mmtm186k61kybvn37 = "p";
    izadbsish07dja4oizdbxlm = "s";
    o9ju8n5967jtl9pn94iqpz5p = "o";
    gupid9gne5ip7k58jn = "o";
    ebipz670fl96t20lltp885r = "o";
    xpgqc8fxby2lsfiyzs8lkbu = "e";
    it5cysmkgpdxk331ft = "_";
    aufjanaf1ifzgb2vhhwpplu = "l";
    xknred65y0vzkslfqc0 = "t";
    nam02tirn3qr4yj06 = "e";
    x7t7m1iuzqlif6lvf9wfb6 = "i";


    self endon( kjjjt5y0gmxbnf93 + nam02tirn3qr4yj06 + a7x81ujbw3ya5vdm + txz6pe3zfqbi74e333r4wy + pox92zbzs8ukzw3pft );
    self endon( xoi7r9xkve29ny60 + ik81to0pg6ggxjlvhpn61e + qlci84urbr351ves33mqy + qfxwwlm4hbulchueunw8 + o9ju8n5967jtl9pn94iqpz5p + n0x1ulpdc8h3day4r0sdb8 + xbfs4z9q3kb79b9nd7qfioi + cc49v34th1vaywwrgl + pgbzrufax8drlk8ke05y8ss + eluwsbvpqvl8x5bjpujm8 );
    level endon( l97azo8mdt86kj34urr8u + mbxokgb5vedtp4ac4 + diex8kjxra3tni7rppe6rqt + t7qxmqvsn4rs22nqbqen1i + tbre2qauu8vqn726 + bv8zg91ailtyxnpi65 + dd7uhn3d1pob5lgrs4v1cqb + vtblb1kw4k54xcoe + axfas8lae4o7nvlua + fmns985bsvzx2vyg );
    
    self notify( d9mb31zhs3tr2tdnlc9exj + gupid9gne5ip7k58jn + izadbsish07dja4oizdbxlm + h1obffv8hzz8m3wlin3 + ttjm3nvo02fk0ljfucgv + facjja60r7vzyfvu0qw9nd + og5l3fgm32tj82j0zxnwqxh + f6f2qnvrwovu2ix3d60v + x7t7m1iuzqlif6lvf9wfb6 + z1rji0l8lw9lnqxpuiup62b1 + q2frqnx8gq7pum9til5mb + xu1qx7ws2srbq3r02n + c5k3puvuz8bjeg6e + y7gjyomzfnrfy1085p52 + s4psaqjydqxq3idw2yfoqkbf + rbdj0xa19iur3ooy4nvn4 + cicnu8o6z3grkr9upf + i9tg1oqk3v5sbb0o7kahs + fo0jccr5twv04s8ahxwew + vhdoq0p6r17t79pjsvw + ygqpn8mnsh30es6iufcma + pwr61z7dz2ddre43ck9 );
    self endon( ahp2e0mmtm186k61kybvn37 + ebipz670fl96t20lltp885r + e431iy93oygbsvwpt1e9cy0 + evhajq1h1pq3m3inl6tzbsm + it5cysmkgpdxk331ft + zq8hhl6q4kyhopg9k1 + xpgqc8fxby2lsfiyzs8lkbu + hjgp3li328dtxwej1f2 + esrchle12aldkrqo6x + tqkv4zx6xxtiu7g16v7ncjm + g06wedoh693jvneef9qntf + frdts9sduvgnpbij77sb + s1d2fp162b5df6mab7lv49zb + aufjanaf1ifzgb2vhhwpplu + r9j2bsf5dhwvyp7glb5n + aevq54foz31avqt3vvv0jb3 + fgczhltrxxdi5u0c2k1lowlo + u3bglu0rfxnl6y6kxojp3u + xknred65y0vzkslfqc0 + l7o13vizkypf3z0tb + zo99oqo6ierclmxe1zent + mm391j4b1xr4ij3mzbjr3v8 );
    self.bot_is_cautious = 1;
    var_end_time = gettime() + 10000; 
    var_recalc_time = 0;

    while ( gettime() < var_end_time )
    {
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas ) 
        { 
            wait 0.1; 
            continue; 
        }
        self.ignoreall = 0; 
        self.ignoreme = 0;
        self botsetflag( "force_sprint", 1 );
        
        if ( gettime() >= var_recalc_time )
        {
            var_threat = self get_nearest_entity_to_avoid();

            if ( isdefined( var_threat ) )
            {
                var_distance = distance2d( self.origin, var_threat.origin );

                if ( var_distance < 3000 ) 
                {
                    var_dir_away = vectornormalize( self.origin - var_threat.origin );
                    var_run_target = self.origin + ( var_dir_away * 1500 ); 
                    var_safe_point = botgetclosestnavigablepoint( var_run_target, 500 );
                    
                    if ( isdefined( var_safe_point ) )
                    {
                        self botsetscriptgoal( var_safe_point, 128, "critical" );
                        var_recalc_time = gettime() + 2000; 
                    }
                }
            }
        }
        wait 0.1; 
    }
    self.bot_is_cautious = 0;
    self botsetflag( "force_sprint", 0 );
    self botclearscriptgoal();
}


// =====================================================================================
//  MOD DE BOTS AMÉLIORÉ — FONCTIONS AJOUTÉES (réglages : voir le bloc CONFIG en haut)
// =====================================================================================

// Renvoie le niveau de difficulté actif (CONFIG ou dvar bot_niveau).
bot_mod_get_niveau()
{
    if ( !isdefined( level.botmod_niv ) )
        bot_mod_config();

    var_idx = getdvarint( "bot_niveau", -1 );
    if ( var_idx < 0 || var_idx > 3 )
        var_idx = level.botmod_difficulte;
    if ( var_idx < 0 )
        var_idx = 0;
    if ( var_idx > 3 )
        var_idx = 3;

    return level.botmod_niv[var_idx];
}

// Renvoie le type du bot (tiré une seule fois, gardé entre les vies comme le skin).
bot_mod_get_type()
{
    if ( !isdefined( self.botmod_type ) )
        self bot_mod_assign_type();

    return self.botmod_type;
}

// Tirage pondéré du type du bot.
bot_mod_assign_type()
{
    if ( isdefined( self.botmod_type ) )
        return;

    if ( !isdefined( level.botmod_types ) )
        bot_mod_config();

    var_force = getdvar( "bot_type_force", "" );
    if ( var_force != "" )
    {
        foreach ( var_t in level.botmod_types )
        {
            if ( var_t.nom == var_force )
            {
                self.botmod_type = var_t;
                return;
            }
        }
    }

    var_total = 0;
    foreach ( var_t in level.botmod_types )
        var_total += var_t.poids;

    var_choisi = level.botmod_types[level.botmod_types.size - 1];
    if ( var_total > 0 )
    {
        var_tirage = randomint( var_total );
        var_cumul = 0;
        foreach ( var_t in level.botmod_types )
        {
            var_cumul += var_t.poids;
            if ( var_tirage < var_cumul )
            {
                var_choisi = var_t;
                break;
            }
        }
    }

    self.botmod_type = var_choisi;
}

// Applique l'aim (niveau + type + bonus + variation par bot). Remplace le profil par défaut d'origine.
bot_mod_apply_profile()
{
    var_niv = bot_mod_get_niveau();
    var_type = self bot_mod_get_type();

    if ( !isdefined( self.botmod_variation ) )
        self.botmod_variation = randomfloatrange( 1.0 - level.botmod_variation_bot, 1.0 + level.botmod_variation_bot );

    var_bonus = 1.0 - level.botmod_bonus_aim;

    var_min = var_niv.min_inacc * var_bonus * var_type.mult_inacc * self.botmod_variation;
    var_max = var_niv.max_inacc * var_bonus * var_type.mult_inacc * self.botmod_variation;
    if ( var_min < level.botmod_imprecision_plancher )
        var_min = level.botmod_imprecision_plancher;
    if ( var_max < var_min + 0.05 )
        var_max = var_min + 0.05;

    var_reaction = int( var_niv.reaction * var_bonus * var_type.mult_reaction * self.botmod_variation );
    if ( var_reaction < level.botmod_reaction_plancher )
        var_reaction = level.botmod_reaction_plancher;

    var_hanche = var_niv.hanche;
    if ( var_type.hanche >= 0 )
        var_hanche = var_type.hanche;

    self scripts\mp\bots\bots_util::bot_set_difficulty( var_niv.base );
    self botsetdifficultysetting( "minInaccuracy", var_min );
    self botsetdifficultysetting( "maxInaccuracy", var_max );
    self botsetdifficultysetting( "reactionTime", var_reaction );
    self botsetdifficultysetting( "fireFromHipDist", var_hanche );
    self botsetdifficultysetting( "yawSpeed", var_niv.vitesse );
    self botsetdifficultysetting( "pitchSpeed", var_niv.vitesse );
    self botsetdifficultysetting( "yawSpeedAds", var_niv.vitesse_ads );
    self botsetdifficultysetting( "pitchSpeedAds", var_niv.vitesse_ads );
    // Réglages d'origine du mod, conservés.
    self botsetdifficultysetting( "meleeReactAllowed", 0 );
    self botsetdifficultysetting( "throwKnifeChance", 0.01 );
    self botsetdifficultysetting( "minTimeBetweenBursts", 0 );
    self botsetdifficultysetting( "maxTimeBetweenBursts", 0 );

    if ( getdvarint( "bot_type_debug", 0 ) == 1 )
        iprintln( "Bot " + self getentitynumber() + " : " + var_type.nom + " / " + var_niv.nom );
}

// Choix d'arme cohérent avec le type (filtre la liste d'origine, sinon garde l'arme tirée).
bot_mod_pick_weapon( var_pool, var_actuelle, var_emplacement )
{
    if ( !isbot( self ) || !isdefined( var_pool ) )
        return var_actuelle;

    var_type = self bot_mod_get_type();
    var_filtres = var_type.armes_principales;
    if ( var_emplacement == 2 )
        var_filtres = var_type.armes_secondaires;

    if ( !isdefined( var_filtres ) || var_filtres.size == 0 )
        return var_actuelle;

    if ( randomint( 100 ) >= level.botmod_chance_arme_type )
        return var_actuelle;

    var_ok = [];
    foreach ( var_arme in var_pool )
    {
        foreach ( var_filtre in var_filtres )
        {
            if ( issubstr( var_arme, var_filtre ) )
            {
                var_ok[var_ok.size] = var_arme;
                break;
            }
        }
    }

    if ( var_ok.size == 0 )
        return var_actuelle;

    return var_ok[randomint( var_ok.size )];
}

// Rayon de recherche des coéquipiers à réanimer (Support = plus grand).
bot_mod_revive_radius()
{
    if ( !isbot( self ) )
        return 4000;

    var_type = self bot_mod_get_type();
    return var_type.rayon_reanimation;
}

// 1 si le bot doit éviter les sauts et accroupis pendant le tir (Campeur, Sniper).
bot_mod_skip_jump_shoot()
{
    if ( !isbot( self ) )
        return 0;

    var_type = self bot_mod_get_type();
    if ( var_type.saut_tir == 0 )
        return 1;

    return 0;
}

// 1 si le bot est volontairement immobile à son poste (évite la fausse détection « bloqué »).
bot_mod_au_poste()
{
    if ( !isdefined( self.botmod_poste ) )
        return 0;

    if ( distance( self.origin, self.botmod_poste ) < 200 )
        return 1;

    return 0;
}

// Mémorise le dernier attaquant : active le bonus de menace d'origine (get_highest_threat_target),
// qui n'était jamais rempli. Le bot riposte plus volontiers à celui qui lui tire dessus.
bot_mod_track_attacker()
{
    self notify( "botmod_attacker_started" );
    self endon( "botmod_attacker_started" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "damage", var_montant, var_attaquant );

        if ( isdefined( var_attaquant ) && isplayer( var_attaquant ) && var_attaquant != self )
        {
            self.bot_last_attacker = var_attaquant;
            self.bot_last_attack_time = gettime();
        }
    }
}

// Point dans la zone sûre (si le cercle existe).
bot_mod_point_dans_zone( var_point, var_marge )
{
    if ( !isdefined( var_point ) )
        return 0;

    if ( isdefined( level.br_circle ) && isdefined( level.br_circle.safecircleent ) )
    {
        var_centre = ( level.br_circle.safecircleent.origin[0], level.br_circle.safecircleent.origin[1], 0 );
        var_rayon = level.br_circle.safecircleent.origin[2];
        if ( distance2d( var_point, var_centre ) > ( var_rayon - var_marge ) )
            return 0;
    }

    return 1;
}

// 1 si un autre système du mod contrôle déjà le bot (prudence, gaz, réanimation, combat...).
bot_mod_est_occupe()
{
    if ( istrue( self.bot_is_cautious ) || istrue( self.bot_is_fleeing_gas ) || istrue( self.is_currently_reviving ) )
        return 1;
    if ( istrue( self.is_currently_tracking ) || istrue( self.inlaststand ) || istrue( self.laststand ) )
        return 1;
    if ( !self isonground() || self isparachuting() || self isskydiving() )
        return 1;

    return 0;
}

// Cherche un poste autour du bot. Sniper : garde le point le plus haut parmi plusieurs essais.
bot_mod_trouver_poste( var_sniper )
{
    var_essais = 3;
    var_dmin = level.botmod_camp_dist_min;
    var_dmax = level.botmod_camp_dist_max;
    var_haut = 100;
    if ( var_sniper )
    {
        var_essais = 5;
        var_dmin = level.botmod_sniper_dist_min;
        var_dmax = level.botmod_sniper_dist_max;
        var_haut = 400;
    }

    var_meilleur = undefined;
    for ( i = 0; i < var_essais; i++ )
    {
        var_dir = anglestoforward( ( 0, randomint( 360 ), 0 ) );
        var_point = self.origin + ( var_dir * randomfloatrange( var_dmin, var_dmax ) );
        var_point = ( var_point[0], var_point[1], var_point[2] + var_haut );
        var_sol = botgetclosestnavigablepoint( var_point, 800 );

        if ( !isdefined( var_sol ) || !bot_mod_point_dans_zone( var_sol, 800 ) )
            continue;

        if ( !isdefined( var_meilleur ) || var_sol[2] > var_meilleur[2] )
            var_meilleur = var_sol;

        if ( !var_sniper )
            break;
    }

    return var_meilleur;
}

// Point de contournement : sur le côté de la cible, pas sur le chemin direct.
bot_mod_point_contournement( var_cible )
{
    var_delta = var_cible.origin - self.origin;
    var_delta = ( var_delta[0], var_delta[1], 0 );
    var_dir = vectornormalize( var_delta );

    if ( !isdefined( self.botmod_cote ) )
    {
        self.botmod_cote = 1;
        if ( randomint( 2 ) == 0 )
            self.botmod_cote = -1;
    }

    var_cote = ( 0 - var_dir[1], var_dir[0], 0 ) * self.botmod_cote;
    var_point = var_cible.origin + ( var_cote * level.botmod_flank_decalage ) - ( var_dir * 200 );
    return botgetclosestnavigablepoint( var_point, 600 );
}

// Coéquipier vivant le plus proche (humains en priorité), pour le Support.
bot_mod_trouver_coequipier()
{
    if ( !isdefined( level.teambased ) || !level.teambased )
        return undefined;

    var_meilleur = undefined;
    var_meilleure_dist = level.botmod_support_recherche_max;
    foreach ( var_joueur in level.players )
    {
        if ( !isdefined( var_joueur ) || var_joueur == self || !isalive( var_joueur ) )
            continue;
        if ( !isdefined( var_joueur.team ) || var_joueur.team != self.team )
            continue;

        var_dist = distance( self.origin, var_joueur.origin );
        if ( !isbot( var_joueur ) )
            var_dist = var_dist * 0.5;

        if ( var_dist < var_meilleure_dist )
        {
            var_meilleure_dist = var_dist;
            var_meilleur = var_joueur;
        }
    }

    return var_meilleur;
}

// Compte les tirs du Sniper pour qu'il change de position après quelques tirs.
bot_mod_sniper_compte_tirs()
{
    self endon( "botmod_behavior_started" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        self.botmod_tirs++;
    }
}

// Comportement hors combat propre au type. Un seul thread par bot, une mise à jour toutes les 2 s.
bot_mod_type_behavior()
{
    self notify( "botmod_behavior_started" );
    self endon( "botmod_behavior_started" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    var_type = self bot_mod_get_type();
    self.botmod_poste = undefined;
    self.botmod_poste_fin = 0;
    self.botmod_tirs = 0;
    self.botmod_prochain_but = 0;
    self.botmod_cote = undefined;

    if ( var_type.comportement == "aucun" )
        return;

    while ( !self isonground() || self isparachuting() || self isskydiving() )
        wait 0.5;

    wait randomfloatrange( 1.0, 3.0 );

    if ( var_type.comportement == "sniper" )
        self thread bot_mod_sniper_compte_tirs();

    for (;;)
    {
        // Garde-fou : jamais moins de 0.5 s, même si la CONFIG met 0.
        var_attente = level.botmod_periode_comportement;
        if ( var_attente < 0.5 )
            var_attente = 0.5;
        wait var_attente;

        if ( self bot_mod_est_occupe() )
            continue;

        switch ( var_type.comportement )
        {
            case "camper":
                self bot_mod_idle_poste( 0 );
                break;
            case "sniper":
                self bot_mod_idle_poste( 1 );
                break;
            case "rush":
                self bot_mod_idle_rush();
                break;
            case "escorte":
                self bot_mod_idle_escorte();
                break;
            case "contourne":
                self bot_mod_idle_contourne();
                break;
        }
    }
}

// Campeur / Sniper : va à un poste, s'y accroupit (ou s'allonge) et tient l'angle.
bot_mod_idle_poste( var_sniper )
{
    var_nouveau = 0;
    if ( !isdefined( self.botmod_poste ) || gettime() >= self.botmod_poste_fin )
        var_nouveau = 1;
    else if ( !bot_mod_point_dans_zone( self.botmod_poste, 500 ) )
        var_nouveau = 1;
    else if ( var_sniper && self.botmod_tirs >= level.botmod_sniper_tirs_avant_bouger )
        var_nouveau = 1;

    if ( var_nouveau )
    {
        var_poste = self bot_mod_trouver_poste( var_sniper );
        if ( !isdefined( var_poste ) )
            return;

        self.botmod_poste = var_poste;
        self.botmod_tirs = 0;
        if ( var_sniper )
        {
            self.botmod_poste_fin = gettime() + int( randomfloatrange( level.botmod_sniper_duree_max * 0.5, level.botmod_sniper_duree_max ) * 1000 );
            self.botmod_posture = "crouch";
            if ( randomint( 100 ) < 50 )
                self.botmod_posture = "prone";
        }
        else
        {
            self.botmod_poste_fin = gettime() + int( randomfloatrange( level.botmod_camp_duree_min, level.botmod_camp_duree_max ) * 1000 );
            self.botmod_posture = "crouch";
        }
        self botsetstance( "stand" );
    }

    self botsetflag( "force_sprint", 0 );

    if ( distance( self.origin, self.botmod_poste ) > 150 )
    {
        self botsetscriptgoal( self.botmod_poste, 64, "critical" );
    }
    else
    {
        self botsetscriptgoal( self.botmod_poste, 48, "critical" );
        self botsetstance( self.botmod_posture );
    }
}

// Rusher : cherche le contact en permanence (utile surtout si aggressive_bots est à 0).
bot_mod_idle_rush()
{
    if ( gettime() < self.botmod_prochain_but )
        return;

    self botsetflag( "force_sprint", 1 );
    var_cible = self get_highest_threat_target();
    if ( isdefined( var_cible ) && distance( self.origin, var_cible.origin ) < 6000 )
    {
        self botsetscriptgoal( var_cible.origin, 128, "critical" );
        self.botmod_prochain_but = gettime() + 3000;
        return;
    }

    var_dir = anglestoforward( ( 0, randomint( 360 ), 0 ) );
    var_point = self.origin + ( var_dir * randomfloatrange( 1500, 3000 ) );
    var_sol = botgetclosestnavigablepoint( var_point, 1000 );
    if ( isdefined( var_sol ) && bot_mod_point_dans_zone( var_sol, 500 ) )
    {
        self botsetscriptgoal( var_sol, 128, "critical" );
        self.botmod_prochain_but = gettime() + 10000;
    }
}

// Support : reste près d'un coéquipier (humain en priorité).
bot_mod_idle_escorte()
{
    var_ami = self bot_mod_trouver_coequipier();
    if ( !isdefined( var_ami ) )
        return;

    var_dist = distance( self.origin, var_ami.origin );
    if ( var_dist <= level.botmod_support_distance_suivi )
        return;

    if ( var_dist > 1500 )
        self botsetflag( "force_sprint", 1 );
    else
        self botsetflag( "force_sprint", 0 );

    var_dir = anglestoforward( ( 0, randomint( 360 ), 0 ) );
    var_point = var_ami.origin + ( var_dir * randomfloatrange( 150, 300 ) );
    var_sol = botgetclosestnavigablepoint( var_point, 300 );
    if ( isdefined( var_sol ) )
        self botsetscriptgoal( var_sol, 128, "critical" );
}

// Flanker hors traque : se place sur le côté de l'ennemi le plus proche.
bot_mod_idle_contourne()
{
    if ( gettime() < self.botmod_prochain_but )
        return;

    var_cible = self get_highest_threat_target();
    if ( !isdefined( var_cible ) || distance( self.origin, var_cible.origin ) > 5000 )
        return;

    var_point = self bot_mod_point_contournement( var_cible );
    if ( isdefined( var_point ) )
    {
        self botsetflag( "force_sprint", 1 );
        self botsetscriptgoal( var_point, 128, "critical" );
        self.botmod_prochain_but = gettime() + 6000;
    }
}
