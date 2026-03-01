if (state == states.flushidle)
{
    state = states.flushtransition;
    var _found = 0;
    
    with (obj_flush)
    {
        if (state == states.flushidle && trigger == other.trigger)
            _found = 1;
    }
    
    if (!_found)
    {
        with (obj_flush)
        {
            if (trigger == other.trigger)
                instance_destroy();
        }
    }
}
