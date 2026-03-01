for (var i = 0; i < ds_list_size(global.afterimage_list); i++)
{
    var b = global.afterimage_list[| i];
    
    with (b)
    {
        if (visible)
        {
            var a = other.alpha[identifier];
            
            if (identifier == afterimagetype.firemouth)
            {
                a = alpha;
                shader_set(shd_firemouth_afterimage);
            }
            else if (identifier == afterimagetype.blur)
            {
                a = alpha;
                
                if (playerid != noone)
                {
                    shader_set(global.Pal_Shader);
                    pal_swap_set(playerid.spr_palette, playerid.paletteselect, 0);
                }
            }
            
            draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, 1, 0, image_blend, a);
            
            if (identifier == afterimagetype.firemouth || (identifier == afterimagetype.blur && playerid != noone))
                shader_reset();
        }
    }
}
