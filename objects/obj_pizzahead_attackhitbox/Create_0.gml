event_inherited();
dmg = 30;
parryable = 1;

boss_parry_hitbox = function(_player, _boss)
{
    if (!_boss.collisioned)
    {
        SUPER_parry();
        
        with (obj_pizzafaceboss)
            SUPER_boss_hurt(30, _player);
        
        with (_boss)
            event_user(0);
    }
};
