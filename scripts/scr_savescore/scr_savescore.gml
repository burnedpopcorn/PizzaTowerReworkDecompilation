function scr_savescore(_level)
{
	#region Calculate Rank
    if ((global.collect + global.collectN) >= global.srank)
    {
        global.rank = "s";
        
        if (global.snickchallenge == 1)
            global.SAGEsnicksrank = 1;
    }
    else if ((global.collect + global.collectN) > global.arank)
        global.rank = "a";
    else if ((global.collect + global.collectN) > global.brank)
        global.rank = "b";
    else if ((global.collect + global.collectN) > global.crank)
        global.rank = "c";
    else
        global.rank = "d";
    #endregion
	#region Play Rank Music
    if (global.rank == "s")
        scr_soundeffect(mu_ranks);
    if (global.rank == "a")
        scr_soundeffect(mu_ranka);
    if (global.rank == "b")
        scr_soundeffect(mu_rankc);
    if (global.rank == "c")
        scr_soundeffect(mu_rankc);
    if (global.rank == "d")
        scr_soundeffect(mu_rankd);
    #endregion
	#region Stop Escape Sounds
    audio_stop_sound(mu_pizzatime);
    audio_stop_sound(mu_noiseescape);
    audio_stop_sound(mu_dragonlair);
    audio_stop_sound(mu_snickchallenge);
    audio_stop_sound(mu_snickchallengeend);
	#endregion
	#region Save Level Score
    ini_open_from_string(obj_savesystem.ini_str);
    
    if (ini_read_real("Highscore", _level, 0) < global.collect)
        ini_write_real("Highscore", _level, global.collect);
    
    if (ini_read_real("Treasure", _level, 0) == 0)
        ini_write_real("Treasure", _level, global.treasure);
    
    if (ini_read_real("Secret", _level, 0) < global.secretfound)
        ini_write_string("Secret", _level, global.secretfound);
    
    if (ini_read_real("Toppin", _level + "1", 0) == 0)
        ini_write_real("Toppin", _level + "1", global.shroomfollow);
    
    if (ini_read_real("Toppin", _level + "2", 0) == 0)
        ini_write_real("Toppin", _level + "2", global.cheesefollow);
    
    if (ini_read_real("Toppin", _level + "3", 0) == 0)
        ini_write_real("Toppin", _level + "3", global.tomatofollow);
    
    if (ini_read_real("Toppin", _level + "4", 0) == 0)
        ini_write_real("Toppin", _level + "4", global.sausagefollow);
    
    if (ini_read_real("Toppin", _level + "5", 0) == 0)
        ini_write_real("Toppin", _level + "5", global.pineapplefollow);
    
    if (global.rank == "s")
        ini_write_string("Ranks", _level, global.rank);
    
    if (global.rank == "a" && "s" != ini_read_string("Ranks", _level, "none"))
        ini_write_string("Ranks", _level, global.rank);
    
    if (global.rank == "b" && "s" != ini_read_string("Ranks", _level, "none") && "a" != ini_read_string("Ranks", _level, "none"))
        ini_write_string("Ranks", _level, global.rank);
    
    if (global.rank == "c" && "s" != ini_read_string("Ranks", _level, "none") && "a" != ini_read_string("Ranks", _level, "none") && "b" != ini_read_string("Ranks", _level, "none"))
        ini_write_string("Ranks", _level, global.rank);
    
    if (global.rank == "d" && "s" != ini_read_string("Ranks", _level, "none") && "a" != ini_read_string("Ranks", _level, "none") && "b" != ini_read_string("Ranks", _level, "none") && "c" != ini_read_string("Ranks", _level, "none"))
        ini_write_string("Ranks", _level, global.rank);
    
    obj_savesystem.ini_str = ini_close();
	#endregion
}
