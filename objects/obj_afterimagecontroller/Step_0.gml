for (var i = 0; i < ds_list_size(global.afterimage_list); i++)
{
    var b = global.afterimage_list[| i];
    
    with (b)
    {
        for (var l = 0; l < array_length(alarm); l++)
        {
            if (alarm[l] >= 0)
                alarm[l]--;
        }
        
        switch (identifier)
        {
            case afterimagetype.mach3effect:
                if (!(playerid.state == states.jump && playerid.sprite_index == spr_playerN_noisebombspinjump) && playerid.pizzapepper == 0 && playerid.sprite_index != spr_player_barrelroll && playerid.state != states.grabbing && playerid.state != states.Parry && playerid.state != states.chainsawbump && playerid.state != states.punch && playerid.state != states.chainsawbump && playerid.state != states.rideweenie && playerid.state != states.crouchslide && playerid.state != states.grabbed && playerid.pogochargeactive == 0 && playerid.state != states.tacklecharge && playerid.state != states.mach3 && playerid.state != states.climbwall && playerid.state != states.hookshot && playerid.state != UnknownEnum.Value_128 && playerid.state != states.mach2 && playerid.state != states.handstandjump && playerid.state != states.machslide && playerid.state != states.slam && playerid.state != UnknownEnum.Value_63 && playerid.state != states.machfreefall && playerid.state != states.superslam && playerid.state != states.machroll && playerid.state != states.chainsaw && playerid.state != states.Sjump && playerid.state != states.boxxedpep)
                    alarm[0] = 0;
                
                if (playerid.state == states.mach2 || playerid.state == states.mach1 || playerid.state == states.mach3)
                {
                    var p = 4;
                    var m = playerid.movespeed - p;
                    var t = spr_railhright - p;
                    alpha = m / t;
                    alpha = clamp(alpha, 0, 1);
                }
                
                visible = playerid.visible;
                break;
            
            case afterimagetype.heatattack:
                x += hsp;
                y += vsp;
                break;
            
            case afterimagetype.firemouth:
                alpha -= 0.05;
                
                if (alpha <= 0 && alarm[0] != 0)
                    alarm[0] = 0;
                
                break;
                break;
            
            case afterimagetype.blue:
                alpha -= 0.15;
                
                if (alpha <= 0 && alarm[0] != 0)
                    alarm[0] = 0;
                
                break;
        }
        
        if (alarm[1] == 0)
        {
            other.alpha[identifier] = 0;
            alarm[2] = 3;
        }
        
        if (alarm[2] == 0)
        {
            other.alpha[identifier] = 1;
            
            if (identifier == afterimagetype.mach3effect)
                other.alpha[identifier] = alpha;
            
            alarm[2] = 3;
        }
        
        if (alarm[0] == 0)
        {
            b = undefined;
            ds_list_delete(global.afterimage_list, i);
            i--;
        }
        else
        {
        }
    }
}
