func = function(arg0)
{
    if (active == 0 && arg0.state == states.Sjump && arg0.vsp == 20)
    {
        active = 1;
        ds_list_add(global.saveroom, id);
    }
};

trigger = 1;
