function following_character_delete()
{
    var p = ds_list_find_index(global.followerlist, id);
    
    if (p != -1)
    {
        ds_list_delete(global.followerlist, p);
        var _id = id;
        
        with (obj_followcharacter)
        {
            if (id != _id)
            {
                pos = ds_list_find_index(global.followerlist, id);
                followid = (pos > 0) ? global.followerlist[| pos - 1] : noone;
            }
        }
    }
}

function following_character_calculate()
{
    with (obj_followcharacter)
    {
        pos = ds_list_find_index(global.followerlist, id);
        followid = (pos > 0) ? global.followerlist[| pos - 1] : noone;
    }
}

function following_add_to_front()
{
    if (ds_list_find_index(global.followerlist, id) != -1)
        ds_list_delete(global.followerlist, ds_list_find_index(global.followerlist, id));
    
    ds_list_insert(global.followerlist, 0, id);
    pos = ds_list_find_index(global.followerlist, id);
    followid = (pos > 0) ? global.followerlist[| pos - 1] : noone;
    following_character_calculate();
}

function farmer_rearrange()
{
    with (obj_farmer1follow)
    {
        if (farmerpos == obj_player1.farmerpos)
            following_add_to_front();
    }
}

function following_has_follower(_follower)
{
    for (var i = 0; i < ds_list_size(global.followerlist); i++)
    {
        var b = global.followerlist[| i];
        
        if (instance_exists(b) && b.object_index == _follower)
            return true;
    }
    
    return false;
}

function following_count(_followerID)
{
    var n = 0;
    
    for (var i = 0; i < ds_list_size(global.followerlist); i++)
    {
        var b = global.followerlist[| i];
        
        if (instance_exists(b) && b.object_index == _followerID)
            n++;
    }
    
    return n;
}
