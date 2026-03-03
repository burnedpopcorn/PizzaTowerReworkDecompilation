enum tvprompt
{
	normal = 0,
	trigger = 1,
	transfo = 2,
}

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

function tv_create_prompt(_text, _type, _sprite, _scroll_speed)
{
    return [_text, _type, _sprite, _scroll_speed];
}

function tv_push_prompt(_text, _type, _sprite, _scroll_speed)
{
    with (obj_tv)
    {
        var b = [_text, _type, _sprite, _scroll_speed];
        var play = 0;
        
        switch (_type)
        {
            case tvprompt.normal:
                play = 1;
                ds_list_insert(tvprompts_list, 0, b);
                break;
            
            case tvprompt.trigger:
                var placed = 0;
                
                for (var i = 0; i < ds_list_size(tvprompts_list); i++)
                {
                    var b2 = tvprompts_list[| i];
                    
                    if (b2[1] == tvprompt.transfo)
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
            
            case tvprompt.transfo:
                ds_list_add(tvprompts_list, b);
                break;
        }
        
        if (play)
            state = states.normal;
    }
}

function tv_push_prompt_array(_array)
{
    for (var i = 0; i < array_length(_array); i++)
    {
        with (obj_tv)
        {
            var b = _array[i];
            tv_push_prompt(b[0], b[1], b[2], b[3]);
        }
    }
}

function tv_push_prompt_once(_prompt, _save_entry)
{
    with (obj_tv)
    {
        if (special_prompts == noone)
            return false;
        
        var b = special_prompts[? _save_entry];
        
        if (is_undefined(b))
            return false;
        
        if (b != 1)
        {
            tv_push_prompt(_prompt[0], _prompt[1], _prompt[2], _prompt[3]);
            special_prompts[? _save_entry] = 1;
            ini_open_from_string(obj_savesystem.ini_str);
            ini_write_real("Prompts", _save_entry, 1);
            obj_savesystem.ini_str = ini_close();
            return true;
        }
        
        return false;
    }
}

function tv_default_condition() {
    return place_meeting(x, y, obj_player);
}
