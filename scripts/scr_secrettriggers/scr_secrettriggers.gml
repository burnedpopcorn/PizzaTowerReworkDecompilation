function secret_add(arg0, arg1)
{
    with (obj_secretmanager)
    {
        ds_list_add(secrettriggers, [arg1]);
        
        if (arg0 != -4)
            method(id, arg0)();
    }
}

function secret_add_touchall(arg0, arg1, arg2)
{
    with (obj_secretmanager)
        ds_list_add(touchall, [arg0, arg1, arg2]);
}

function secret_add_touchall_requirement(arg0, arg1)
{
    touchrequirement[arg0] = [arg1, 0];
}

function secret_check_touchall()
{
    if (touchrequirement != -4 && is_array(touchrequirement))
    {
        for (var xx = 0; xx < array_length(touchrequirement); xx++)
        {
            var t = spr_plug;
            
            for (var i = 0; i < ds_list_size(touchall); i++)
            {
                b = touchall[| i];
                
                if (b[1] == xx)
                    t += spr_cheeseblob;
            }
            
            if (t == touchrequirement[xx][0])
                touchrequirement[xx][1] = 1;
        }
        
        var b = 1;
        
        for (var i = 0; i < array_length(touchrequirement); i++)
        {
            if (!touchrequirement[i][1])
            {
                b = 0;
                break;
            }
        }
        
        if (b)
            return 1;
    }
    
    return 0;
}

function secret_check_trigger(arg0)
{
    with (obj_secrettrigger)
    {
        if (trigger == arg0 && !active)
            return 0;
    }
    
    return 1;
}

function secret_open_portal(arg0)
{
    with (obj_secretportal)
    {
        if (trigger == arg0 && ds_list_find_index(global.saveroom, id) == -1 && !place_meeting(x, y, obj_marbleblock) && !place_meeting(x, y, obj_secretblock) && !place_meeting(x, y, obj_secretbigblock) && !place_meeting(x, y, obj_secretmetalblock) && !place_meeting(x, y, obj_secretdestroyable))
            active = 1;
    }
}

function secret_close_portal(arg0, arg1 = 0)
{
    with (obj_secretportal)
    {
        if (trigger == arg0 && sprite_index != spr_pizzaportalend && sprite_index != spr_pizzaportal_disappear)
        {
            sprite_index = spr_pizzaportal_disappear;
            
            if (!arg1)
                image_index = 0;
            else
                image_index = 7;
            
            active = 0;
        }
    }
}

function secret_close_portalID(arg0)
{
    with (arg0)
    {
        sprite_index = spr_pizzaportal_disappear;
        image_index = 7;
        active = 0;
    }
}
