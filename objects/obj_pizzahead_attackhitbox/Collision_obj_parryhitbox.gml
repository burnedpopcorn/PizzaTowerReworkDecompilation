if (!parryable)
    exit;

boss_parry_hitbox((other.player_id == 1) ? obj_player1 : obj_player2, other.id);
