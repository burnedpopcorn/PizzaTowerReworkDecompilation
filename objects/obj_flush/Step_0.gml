if (state == states.flushtransition)
{
    switch (type)
    {
        case 0:
            sprite_index = spr_flush_pizza;
            break;
        
        case 1:
            sprite_index = spr_flush_skull;
            break;
        
        case 2:
            sprite_index = spr_flush_rat;
            break;
    }
}
