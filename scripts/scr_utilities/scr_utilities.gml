function Approach(a, b, amount)
{
    if (a < b)
    {
        a += amount;
		if (a > b) 
			return b;
    }
    else
    {
        a -= amount;
        if (a < b)
            return b;
    }
    
    return a;
}

function camera_zoom(_zoom_target, _zoom_speed)
{
    with (obj_camera)
    {
        targetzoom = _zoom_target;
        targetzoom = clamp(targetzoom, 0, max_zoom);
        
        if (_zoom_speed != undefined)
            zoomspd = abs(_zoom_speed);
    }
}

function camera_set_zoom(_zoom)
{
    with (obj_camera)
        zoom = _zoom;
}

// _obj is never used, but old code means it can't be easily removed
function try_solid(_xplus, _yplus, _obj, _iterations)
{
    var old_x = x;
    var old_y = y;
    var n = -1;
    
    for (var i = 0; i < _iterations; i++)
    {
        x += _xplus;
        y += _yplus;
        
        if (!scr_solid(x, y))
        {
            n = i + 1;
            break;
        }
    }
    
    x = old_x;
    y = old_y;
    return n;
}

function ledge_bump(_px)
{
    var old_x = x;
    x += (xscale * 4);
    var ty = try_solid(0, -1, obj_solid, _px);
    x = old_x;
    
    if (ty != -1)
    {
        y -= ty;
        x += xscale;
        
        if (scr_solid(x, y))
        {
            x = old_x;
            return true;
        }
        
        return false;
    }
    
    return true;
}

function instance_create_unique(_x, _y, _obj)
{
    if (instance_exists(_obj))
        return noone;
    
    var b = instance_create(_x, _y, _obj);
    return b;
}

function get_solid_difference(_x, _y, _iterations)
{
    var old_x = x;
    var old_y = y;
    var n = 0;
    
    for (var i = 0; i < _iterations; i++)
    {
        x += _x;
        y += _y;
        
        if (!scr_solid(x, y))
            n++;
    }
    
    x = old_x;
    y = old_y;
    return n;
}

function trace()
{
    var _string = "";
    
    for (var i = 0; i < argument_count; i++)
        _string += string(argument[i]);
    
    show_debug_message(_string);
}

function concat()
{
    var _string = "";
    
    for (var i = 0; i < argument_count; i++)
        _string += string(argument[i]);
    
    return _string;
}

function ds_list_add_unique(_id)
{
    if (argument_count > 1)
    {
        for (var i = 1; i < argument_count; i++)
        {
            var b = argument[i];
            
            if (ds_list_find_index(_id, b) == -1)
                ds_list_add(_id, b);
        }
    }
}

function point_in_camera(_x, _y, _cam)
{
    var cam_x = camera_get_view_x(_cam);
    var cam_y = camera_get_view_y(_cam);
    var cam_w = camera_get_view_width(_cam);
    var cam_h = camera_get_view_height(_cam);
    return point_in_rectangle(_x, _y, cam_x, cam_y, cam_x + cam_w, cam_y + cam_h);
}

function point_in_camera_ext(_x, _y, _cam, _xpad, _ypad)
{
    var cam_x = camera_get_view_x(_cam);
    var cam_y = camera_get_view_y(_cam);
    var cam_w = camera_get_view_width(_cam);
    var cam_h = camera_get_view_height(_cam);
    return point_in_rectangle(_x, _y, cam_x - _xpad, cam_y - _ypad, cam_x + cam_w + _xpad, cam_y + cam_h + _ypad);
}

function bbox_in_camera(_cam, _padding = 0)
{
    var cam_x = camera_get_view_x(_cam);
    var cam_y = camera_get_view_y(_cam);
    var cam_w = camera_get_view_width(_cam);
    var cam_h = camera_get_view_height(_cam);
    return bbox_left < (cam_x + cam_w + _padding) && bbox_right > (cam_x - _padding) && bbox_top < (cam_y + cam_h + _padding) && bbox_bottom > (cam_y - _padding);
}
