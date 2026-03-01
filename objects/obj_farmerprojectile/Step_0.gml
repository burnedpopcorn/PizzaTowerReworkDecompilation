x += hsp;
y += vsp;
var num = collision_line_list(x, y, xprevious, yprevious, obj_haystack, false, true, global.instancelist, 0);

if (num > 0)
{
    for (var i = 0; i < num; i++)
    {
        var b = global.instancelist[| i];
        var t = spr_plug;
        
        with (b)
        {
            if (state == states.normal)
            {
                state = states.transitioncutscene;
                
                if (other.func(b, other.id))
                {
                    t = spr_cheeseblob;
                }
                else
                {
                    state = states.normal;
                    t = spr_plug;
                }
            }
        }
        
        if (t)
        {
            instance_destroy();
            break;
        }
    }
}

ds_list_clear(global.instancelist);
