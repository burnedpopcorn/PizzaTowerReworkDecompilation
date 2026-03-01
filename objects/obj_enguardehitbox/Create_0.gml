event_inherited();
dmg = 10;
col_buffer = 0;
col_max = 20;

function player_hurt(arg0, arg1)
{
    if (!collisioned && arg1.state != UnknownEnum.Value_145)
    {
        var _prevstate = arg1.state;
        col_buffer = col_max;
        SUPER_player_hurt(arg0, arg1);
        
        if (_prevstate == states.knightpep)
        {
            with (arg1)
            {
                state = states.knightpep;
                hsp = hithsp;
                vsp = hitvsp;
                xscale = other.baddieID.image_xscale;
                sprite_index = spr_knightpep_doublejump;
                image_index = 0;
            }
        }
    }
}
