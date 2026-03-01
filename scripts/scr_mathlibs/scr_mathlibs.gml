function Vector2(arg0, arg1) constructor
{
    static Update = function(arg0, arg1)
    {
        x = arg0;
        y = arg1;
    };
    
    static UpdateVector = function(arg0)
    {
        x = arg0.x;
        y = arg0.y;
    };
    
    static Add = function(arg0, arg1)
    {
        x += arg0;
        y += arg1;
    };
    
    static AddVector = function(arg0)
    {
        x += arg0.x;
        y += arg0.y;
    };
    
    static Multiply = function(arg0, arg1)
    {
        x *= arg0;
        y *= arg1;
    };
    
    static Divide = function(arg0, arg1)
    {
        x /= arg0;
        y /= arg1;
    };
    
    static MultiplyVector = function(arg0)
    {
        x *= arg0.x;
        y *= arg0.y;
    };
    
    static DivideVector = function(arg0)
    {
        x /= arg0.x;
        y /= arg0.y;
    };
    
    x = arg0;
    y = arg1;
}

function cycle(arg0, arg1, arg2)
{
    var delta = arg2 - arg1;
    var result = (arg0 - arg1) % delta;
    
    if (result < 0)
        result += delta;
    
    return result + arg1;
}

function angle_rotate(arg0, arg1, arg2)
{
    var diff = cycle(arg1 - arg0, -180, 180);
    
    if (diff < -arg2)
        return arg0 - arg2;
    
    if (diff > arg2)
        return arg0 + arg2;
    
    return arg1;
}

function get_velocity(arg0, arg1)
{
    return arg0 / arg1;
}

function Wave(arg0, arg1, arg2, arg3)
{
    var a4 = (arg1 - arg0) * 0.5;
    return arg0 + a4 + (sin((((current_time * 0.001) + (arg2 * arg3)) / arg2) * (2 * pi)) * a4);
}

function distance_to_pos(arg0, arg1, arg2, arg3, arg4, arg5)
{
    return abs(arg0 - arg2) <= arg4 && abs(arg1 - arg3) <= arg5;
}

function distance_between_points(arg0, arg1, arg2, arg3)
{
    return sqrt(sqr(arg2 - arg0) + sqr(arg3 - arg1));
}
