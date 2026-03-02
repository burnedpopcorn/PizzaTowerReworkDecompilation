#region 2D Vector Class
function Vector2(_x, _y) constructor
{
    static Update = function(_x, _y)
    {
        x = _x;
        y = _y;
    };
    
    static UpdateVector = function(_vec)
    {
        x = _vec.x;
        y = _vec.y;
    };
    
    static Add = function(_x, _y)
    {
        x += _x;
        y += _y;
    };
    
    static AddVector = function(_vec)
    {
        x += _vec.x;
        y += _vec.y;
    };
    
    static Multiply = function(_x, _y)
    {
        x *= _x;
        y *= _y;
    };
    
    static Divide = function(_x, _y)
    {
        x /= _x;
        y /= _y;
    };
    
    static MultiplyVector = function(_vec)
    {
        x *= _vec.x;
        y *= _vec.y;
    };
    
    static DivideVector = function(_vec)
    {
        x /= _vec.x;
        y /= _vec.y;
    };
    
    x = _x;
    y = _y;
}
#endregion

// https://yal.cc/angular-rotations-explained/
function cycle(_value, _min, _max)
{
	var delta = (_max - _min);
	// % is remainder-of-division operator here.
    // limit input to (-delta .. +delta):
	var result = (_value - _min) % delta;
	// wrap negative results around the limit:
	if (result < 0) 
		result += delta;
	// return adjusted input:
	return result + _min;
}

// https://yal.cc/angular-rotations-explained/
function angle_rotate(_angle, _target, _speed)
{
	// 180 is to be replaced by "pi" for radians
	var diff = cycle(_target - _angle, -180, 180);
	// clamp rotations by speed:
	if (diff < -_speed) 
		return _angle - _speed;
	if (diff > _speed) 
		return _angle + _speed;
	// if difference within speed, rotation's done:
	return _target;
}

function get_velocity(a, b) {
	return a / b;
}

// https://forum.gamemaker.io/index.php?threads/wave-script.62475/
function Wave(from, to, duration, offset, time = noone)
{
	var a4 = (to - from) * 0.5;
	var t = current_time;
	if (time != noone)
		t = time;
	return from + a4 + (sin((((t * 0.001) + (duration * offset)) / duration) * (pi * 2)) * a4);
}

function distance_to_pos(x1, y1, x2, y2, threshold_x, threshold_y) {
	return abs(x1 - x2) <= threshold_x && abs(y1 - y2) <= threshold_y;
}

function distance_between_points(x1, y1, x2, y2) {
	return sqrt(sqr(x2 - x1) + sqr(y2 - y1));
}
