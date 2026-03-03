event_inherited();
player_hurtstates[? states.handstandjump] = 30;
player_hurtstates[? states.chainsawbump] = 50;
player_hurtstates[? states.mach2] = 20;
player_hurtstates[? states.mach3] = 30;
player_hurtstates[? states.knightpep] = 60;
boss_hurtstates[? states.pizzahead_spinningkick] = 60;
boss_hurtstates[? states.pizzahead_spinningpunch] = 50;
boss_hurtstates[? states.pizzahead_groundpunch] = 50;
boss_hurtstates[? states.pizzahead_slamhead] = 50;
boss_hurtstates[? states.pizzahead_slamhead2] = 50;
hitlist = ds_list_create();
image_speed = 0.35;
max_hp = 3600;
hp = max_hp;
shot = 0;
phase = 0;
has_attacked = 0;
floatdir = 1;
attackbuffermax = 180;
attackbuffer = attackbuffermax;
phase1attacks = [states.pizzaface_moustache, states.pizzaface_eyes, states.pizzaface_mouth, states.pizzaface_nose];
lostattacks = array_length(phase1attacks);
parrycount = 0;
transitionstate = 0;
bombtimer = 0;
hasbomb = 0;
bombgrabID = noone;
knightbuffer = 0;
spawnpool = [obj_forknight, obj_cheeseslime];
hitplayer = 0;

function player_hurt(_hp, _player)
{
    var _prevstate = state;
    
    if (phase < 2)
        SUPER_player_hurt(_hp, _player);
    else if ((_player.state != states.backbreaker || _player.parry_inst == noone) && _player.state != states.Parry && ds_list_find_index(hitlist, _player) == -1)
    {
        ds_list_add(hitlist, _player);
        SUPER_player_hurt(_hp, _player);
        state = _prevstate;
        hitplayer = 1;
    }
}

function boss_hurt(_hp, _player)
{
    if (phase == 0)
        SUPER_boss_hurt(_hp, _player);
    else
    {
        var _removehp = true;
        
        with (_player)
        {
            if (state != states.lungeattack && state != states.knightpep)
                scr_pummel();
            else if (state == states.knightpep && vsp > 0 && y < (other.y - 30))
            {
                sprite_index = spr_knightpep_doublejump;
                image_index = 0;
                vsp = -11;
                movespeed = 6;
            }
            else if (state != states.lungeattack && state != states.Parry)
                _removehp = false;
            
            if (state == states.lungeattack)
                movespeed = 4;
        }
        
        if (_removehp)
        {
            hp -= _hp;
            scr_soundeffect(sfx_killingblow);
        }
    }
}

function boss_hurt_noplayer(_hp)
{
    if (inv_timer <= 0)
    {
        hp -= _hp;
        inv_timer = 10;
    }
}
