func = function(arg0)
{
    if (active == 0 && arg0.state == states.ghostpossess)
    {
        active = 1;
        ds_list_add(global.saveroom, id);
    }
};
