function cutscene_player_check_ground(arg0)
{
    var player = arg0;
    var finish = 0;
    
    with (player)
    {
        if (grounded)
            finish = 1;
    }
    
    if (finish)
        cutscene_end_action();
}
