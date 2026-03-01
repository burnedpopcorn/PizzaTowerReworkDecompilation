function tv_set_idle()
{
    with (obj_tv)
    {
        state = states.normal;
        sprite_index = spr_tv_idle;
    }
}

function tv_reset()
{
    with (obj_tv)
    {
        state = states.normal;
        sprite_index = spr_tv_idle;
        ds_list_clear(tvprompts_list);
    }
}

function tv_create_prompt(arg0, arg1, arg2, arg3)
{
    return [arg0, arg1, arg2, arg3];
}

function tv_push_prompt(arg0, arg1, arg2, arg3)
{
    with (obj_tv)
    {
        var b = [arg0, arg1, arg2, arg3];
        var play = 0;
        
        switch (arg1)
        {
            case UnknownEnum.Value_0:
                play = 1;
                ds_list_insert(tvprompts_list, 0, b);
                break;
            
            case UnknownEnum.Value_1:
                var placed = 0;
                
                for (var i = 0; i < ds_list_size(tvprompts_list); i++)
                {
                    var b2 = tvprompts_list[| i];
                    
                    if (b2[1] == UnknownEnum.Value_2)
                    {
                        if (i == 0)
                            play = 1;
                        
                        ds_list_insert(tvprompts_list, i, b);
                        placed = 1;
                        break;
                    }
                }
                
                if (!placed)
                    ds_list_add(tvprompts_list, b);
                
                break;
            
            case UnknownEnum.Value_2:
                ds_list_add(tvprompts_list, b);
                break;
        }
        
        if (play)
            state = states.normal;
    }
}

function tv_push_prompt_array(arg0)
{
    for (var i = 0; i < array_length(arg0); i++)
    {
        with (obj_tv)
        {
            var b = arg0[i];
            tv_push_prompt(b[0], b[1], b[2], b[3]);
        }
    }
}

function tv_push_prompt_once(arg0, arg1)
{
    with (obj_tv)
    {
        if (special_prompts == -4)
            return 0;
        
        var b = special_prompts[? arg1];
        
        if (is_undefined(b))
            return 0;
        
        if (b != 1)
        {
            tv_push_prompt(arg0[0], arg0[1], arg0[2], arg0[3]);
            special_prompts[? arg1] = 1;
            ini_open_from_string(obj_savesystem.ini_str);
            ini_write_real("Prompts", arg1, 1);
            obj_savesystem.ini_str = ini_close();
            return 1;
        }
        
        return 0;
    }
}

function tv_default_condition()
{
    return place_meeting(x, y, obj_player);
}
