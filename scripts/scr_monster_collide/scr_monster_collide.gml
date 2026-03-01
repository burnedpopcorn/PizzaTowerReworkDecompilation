function scr_monster_collide()
{
    repeat (abs(vsp))
    {
        if (!scr_monster_solid(x, y + sign(vsp)))
        {
            y += sign(vsp);
        }
        else
        {
            vsp = 0;
            break;
        }
    }
    
    repeat (abs(hsp))
    {
        if (scr_monster_solid(x + sign(hsp), y) && !scr_monster_solid(x + sign(hsp), y - 1))
            y--;
        
        if (!scr_monster_solid(x + sign(hsp), y) && !scr_monster_solid(x + sign(hsp), y + 1) && scr_monster_solid(x + sign(hsp), y + 2))
            y++;
        
        if (!scr_monster_solid(x + sign(hsp), y))
        {
            x += sign(hsp);
        }
        else
        {
            hsp = 0;
            break;
        }
    }
    
    if (vsp < 20)
        vsp += grav;
    
    grounded = scr_monster_solid(x, y + 1);
}

function scr_monster_solid(arg0, arg1)
{
    var old_x = x;
    var old_y = y;
    x = arg0;
    y = arg1;
    
    if (place_meeting(x, y, obj_monstersolid))
    {
        x = old_x;
        y = old_y;
        return 1;
    }
    
    if (check_slope(obj_monsterslope))
    {
        x = old_x;
        y = old_y;
        return 1;
    }
    
    x = old_x;
    y = old_y;
    return 0;
}
