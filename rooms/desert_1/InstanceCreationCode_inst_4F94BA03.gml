func = function(arg0)
{
    if (active == 0 && arg0.state == states.backbreaker)
    {
        active = 1;
        obj_secretmanager.touchedtriggers += 1;
    }
};
