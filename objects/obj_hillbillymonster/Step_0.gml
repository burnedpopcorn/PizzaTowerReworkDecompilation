switch (state)
{
    case states.robotidle:
        targetplayer = instance_nearest(x, y, obj_player);
        image_speed = 0.35;
        sprite_index = spr_hillbilly_chase;
        hsp = image_xscale * 4;
        
        if (place_meeting(x + sign(hsp), y, obj_monstersolid) && (!place_meeting(x + sign(hsp), y, obj_monsterslope) || place_meeting(x + sign(hsp), y - 4, obj_solid)))
            image_xscale *= -1;
        
        scr_monster_detect_audio();
        
        if (scr_monster_detect(300, room_height, targetplayer))
            state = states.robotintro;
        
        break;
    
    case states.robotintro:
        sprite_index = spr_hillbilly_chase;
        
        if (x != targetplayer.x && grounded)
        {
            image_xscale = sign(targetplayer.x - x);
            
            if (abs(x - targetplayer.x) > 50)
                hsp = image_xscale * 8;
            else
                hsp = Approach(hsp, 0, 0.5);
        }
        
        if (targetplayer.y < (y - 250))
            vsp = -14;
        
        if (!point_in_camera(x, y, view_camera[0]))
            state = states.robotchase;
        
        break;
    
    case states.robotchase:
        targetplayer = instance_nearest(x, y, obj_player);
        hsp = image_xscale * 6;
        
        if (place_meeting(x + sign(hsp), y, obj_monstersolid) && (!place_meeting(x + sign(hsp), y, obj_monsterslope) || place_meeting(x + sign(hsp), y - 4, obj_solid)))
            state = states.robotidle;
        
        if (scr_monster_detect(300, room_height, targetplayer))
            state = states.robotintro;
        
        break;
    
    case states.robotroaming:
        scr_monsterinvestigate(10, spr_hillbilly_chase, spr_hillbilly_idle);
        break;
}

if (state == states.robotintro || state == states.robotchase || state == states.robotroaming)
    instance_destroy(instance_place(x + hsp, y, obj_wirewall));

scr_monster_collide();
