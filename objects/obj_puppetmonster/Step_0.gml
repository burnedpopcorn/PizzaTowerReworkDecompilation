image_speed = 0.35;

switch (state)
{
    case UnknownEnum.Value_215:
        sprite_index = spr_monstertomato_idle;
        x = camera_get_view_x(view_camera[0]) + 480;
        y = camera_get_view_y(view_camera[0]) + ys;
        
        switch (substate)
        {
            case UnknownEnum.Value_135:
                ys += 2;
                
                if (ys > 440)
                {
                    var pid = scr_puppet_detect();
                    trace(pid);
                    
                    if (pid != -4)
                    {
                        playerid = pid;
                        substate = UnknownEnum.Value_141;
                    }
                    else
                    {
                        substate = states.jump;
                    }
                }
                
                break;
            
            case states.jump:
                ys -= 3;
                
                if (ys < -100)
                {
                    destroy = 0;
                    
                    with (obj_monstertrackingrooms)
                    {
                        sound_buffer = 0;
                        monster_pos[other.monsterid].x = last_puppet_pos.x;
                        monster_pos[other.monsterid].y = last_puppet_pos.y;
                    }
                    
                    instance_destroy();
                }
                
                break;
            
            case UnknownEnum.Value_141:
                ys -= 10;
                
                if (ys < -100)
                    scr_puppet_appear(playerid);
                
                break;
        }
        
        break;
    
    case UnknownEnum.Value_216:
        switch (substate)
        {
            case UnknownEnum.Value_135:
                sprite_index = spr_monstertomato_chase;
                
                if (grounded && vsp > 0)
                    substate = UnknownEnum.Value_141;
                
                scr_collide();
                break;
            
            case UnknownEnum.Value_141:
                sprite_index = spr_monstertomato_chase;
                var dir = point_direction(x, y, playerid.x, playerid.y);
                x += lengthdir_x(6, dir);
                y += lengthdir_y(6, dir);
                
                if (x != playerid.x)
                    image_xscale = sign(playerid.x - x);
                
                break;
        }
        
        break;
}

depth = (state == UnknownEnum.Value_215) ? 100 : -6;
