function scr_timedgate_object(_gateObj)
{
    if (timedgate)
    {
        if (ds_list_find_index(_gateObj, id) == -1)
            ds_list_add(_gateObj, id);
        
        with (instance_create(x, y, obj_timedgatespawn))
        {
            content = other.object_index;
            image_xscale = other.image_xscale;
            image_yscale = other.image_yscale;
        }
        
        instance_destroy();
    }
}

function timedgate_trigger()
{
    with (obj_timedgatespawn)
    {
        if (!instance_exists(contentID))
        {
            with (instance_create(x, y, content))
            {
                other.contentID = id;
                important = 1;
                image_xscale = other.image_xscale;
                image_yscale = other.image_yscale;
                create_particle(x, y, particle.cloudeffect, 0);
            }
        }
    }
}

function timedgate_add_objects(_timegate, _gateObj)
{
    with (_timegate)
    {
        if (!variable_instance_exists(id, "timedgate"))
            timedgate = 0;
        
        scr_timedgate_object(_gateObj);
    }
}
