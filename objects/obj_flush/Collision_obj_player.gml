if (state == UnknownEnum.Value_219)
{
    state = UnknownEnum.Value_220;
    var _found = 0;
    
    with (obj_flush)
    {
        if (state == UnknownEnum.Value_219 && trigger == other.trigger)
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
