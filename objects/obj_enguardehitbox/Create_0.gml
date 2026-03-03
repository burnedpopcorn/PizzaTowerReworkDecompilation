event_inherited();
dmg = 10;
col_buffer = 0;
col_max = 20;

function player_hurt(_hp, _player)
{
    if (!collisioned && _player.state != states.arenaround)
    {
        var _prevstate = _player.state;
        col_buffer = col_max;
        SUPER_player_hurt(_hp, _player);
        
        if (_prevstate == states.knightpep)
        {
            with (_player)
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
