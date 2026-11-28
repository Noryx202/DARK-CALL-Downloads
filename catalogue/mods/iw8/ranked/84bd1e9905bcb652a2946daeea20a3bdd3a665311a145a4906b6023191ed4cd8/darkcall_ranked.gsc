// Source IW8 1.64.5. Active uniquement sur un hôte configuré pour DARK CALL.
main()
{
    if (isdefined(level.darkcall_ranked_actif))
        return;

    cle = getdvar("darkcall_ranked_key");
    if (!isdefined(cle) || cle.size != 32)
        return;

    level.darkcall_ranked_actif = 1;
    level thread dc_ranked_partie(cle);
}

dc_ranked_partie(cle)
{
    level waittill("br_prematchEnded");
    if (getdvarint("darkcall_ranked_mode", 0) != 1)
        return;

    // Le choix s’applique à cette partie. La prochaine revient au mode normal.
    setdvar("darkcall_ranked_mode", "0");
    identifiant = getsystemtime() + "-" + randomint(1000000000);
    entete = "DARKCALL-RK2|" + cle + "|" + identifiant + "|";
    level.darkcall_scores = [];
    level.darkcall_direct = [];
    level thread dc_ranked_collecter(entete);
    level waittill("game_ended");

    // Le moteur renseigne certaines places, dont celle des gagnants, après ce signal.
    wait 1;
    dc_ranked_capturer(undefined);
    joueurs = getarraykeys(level.darkcall_scores);
    if (joueurs.size == 0 || joueurs.size > 150)
    {
        logprint(entete + "ABSENT\n");
        return;
    }

    logprint(entete + "DEBUT|" + getsystemtime() + "|" + joueurs.size + "\n");
    foreach (xuid in joueurs)
    {
        score = level.darkcall_scores[xuid];
        logprint(entete + "JOUEUR|" + xuid + "|" + score[0] + "|" + score[1] + "|" + score[2] + "\n");
    }
    logprint(entete + "FIN\n");
}

dc_ranked_collecter(entete)
{
    level endon("game_ended");
    for (;;)
    {
        dc_ranked_capturer(entete);
        wait 1;
    }
}

dc_ranked_capturer(entete)
{
    instant = getsystemtime();
    foreach (joueur in level.players)
    {
        if (isbot(joueur) || !isdefined(joueur.kills) || !isdefined(joueur.deaths))
            continue;

        xuid = "" + (joueur getxuid());
        kills = int(joueur.kills);
        morts = int(joueur.deaths);
        if (isdefined(entete))
        {
            ancien = level.darkcall_direct[xuid];
            if (!isdefined(ancien) || ancien[0] != kills || ancien[1] != morts || instant - ancien[2] >= 5)
            {
                logprint(entete + "DIRECT|" + xuid + "|" + kills + "|" + morts + "|" + instant + "\n");
                level.darkcall_direct[xuid] = [kills, morts, instant];
            }
        }

        if (!isdefined(joueur._id_13AB8))
            continue;
        placement = int(joueur._id_13AB8);
        if (placement < 1 || placement > 150)
            continue;

        level.darkcall_scores[xuid] = [placement, kills, morts];
    }
}
