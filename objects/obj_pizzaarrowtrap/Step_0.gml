if (!shot)
{
    var i = 0;
    var t = spr_railh2left;
    var h = sprite_height;
    var n = h / t;
    var range = 500;
    
    for (i = 0; i < t; i++)
    {
        if (collision_line(x, y + (i * n), x + (image_xscale * range), y + (i * n), obj_player, false, true) != noone)
        {
            shot = 1;
            break;
        }
    }
    
    if (shot)
    {
        cooldown = 100;
        
        with (instance_create(x + (image_xscale * 32), y + 32, obj_pizzaarrow))
            image_xscale = other.image_xscale;
    }
}
else if (cooldown > 0)
{
    cooldown--;
}
else
{
    shot = 0;
}
