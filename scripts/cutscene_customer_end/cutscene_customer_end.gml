function cutscene_customer_check(_gnomeID, _player, _customer)
{
    with (obj_gnome_checklist)
        gnome_check[_gnomeID] = 1;
    
    global.pizzasdelivered++;
    
    if (instance_exists(obj_gnomecustomerblock))
        instance_destroy(obj_gnomecustomerblock);
    
    with (instance_create(_player.x, _player.y, obj_pizzaboxunopen))
    {
        content = _customer.content;
        depth = _player.depth;
        visible = false;
    }
    
    ds_list_add(global.saveroom, _customer.id);
    cutscene_end_action();
}

function cutscene_customer_end(_player)
{
    with (obj_customeractor)
        happy = 1;
    
    with (_player)
        state = states.normal;
    
    global.pizzadelivery = 1;
    cutscene_end_action();
}
