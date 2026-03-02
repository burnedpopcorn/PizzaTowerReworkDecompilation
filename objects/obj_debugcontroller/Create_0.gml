enum debug_type
{
	normal = 0,
	command = 1,
	debug = 2,
	error = 3
}

depth = -500;

#region Check if Debug
DEBUG = true;

if (parameter_count() > 2)
    DEBUG = true;

if (!DEBUG)
{
    var n = parameter_count();
    
    for (var i = 0; i < n; i++)
    {
        if (parameter_string(i) == "-debug")
            DEBUG = true;
    }
}

if (!DEBUG)
    instance_destroy();
#endregion

if (DEBUG)
{
    active = 0;
	
	#region Give Key Command
    GIVEKEY = new DebugCommand("givekey", "", "", function()
    {
        global.key_inv = 1;
    });
	#endregion
	#region Load Test Command
    LOADTEST = new DebugCommand("loadtest", "", "", function()
    {
        with (obj_debugcontroller)
        {
            DoCommand("showcollisions 1");
            DoCommand("player_room rm_testing4 A");
        }
    });
	#endregion
	#region Set Combo Command
    SETCOMBO = new DebugCommand("set_combo", "Set the combo", "<combo> <combotime:optional>", function(_combo, _combotime)
    {
        if (_combo == undefined)
            exit;
        
        if (_combotime == undefined)
            _combotime = 60;
        
        global.combo = _combo;
        global.combotime = _combotime;
        
        with (obj_player)
            supercharge = 10;
    });
	#endregion
	#region Give Heat Command
    GIVEHEAT = new DebugCommand("giveheat", "Gives heat", "", function()
    {
        global.style += 100;
    });
	#endregion
	#region Give All Toppins Command
    ALLTOPPINS = new DebugCommand("alltoppins", "Adds all the toppins", "", function()
    {
        if (!instance_exists(obj_pizzakincheese))
            instance_create(obj_player1.x, obj_player1.y, obj_pizzakincheese);
        
        if (!instance_exists(obj_pizzakintomato))
            instance_create(obj_player1.x, obj_player1.y, obj_pizzakintomato);
        
        if (!instance_exists(obj_pizzakinsausage))
            instance_create(obj_player1.x, obj_player1.y, obj_pizzakinsausage);
        
        if (!instance_exists(obj_pizzakinpineapple))
            instance_create(obj_player1.x, obj_player1.y, obj_pizzakinpineapple);
        
        if (!instance_exists(obj_pizzakinshroom))
            instance_create(obj_player1.x, obj_player1.y, obj_pizzakinshroom);
        
        global.cheesefollow = 1;
        global.tomatofollow = 1;
        global.sausagefollow = 1;
        global.pineapplefollow = 1;
        global.shroomfollow = 1;
    });
	#endregion
	#region Start Pizza Time Command
    PANIC = new DebugCommand("panic", "Toggles pizza time", "<minutes> <seconds>", function(_minutes, _seconds)
    {
        if (_minutes != undefined)
        {
            _minutes = get_number_string(_minutes);
            global.minutes = _minutes;
        }
        
        if (_seconds != undefined)
        {
            _seconds = get_number_string(_seconds);
            global.seconds = clamp(_seconds, 0, 60);
        }
        
        global.panic = !global.panic;
        
        if (global.panic)
            obj_camera.alarm[1] = 60;
    });
	#endregion
	#region Show Collisions Command
    SHOW_COLLISIONS = new DebugCommand("showcollisions", "Shows the collisions", "<bool>", function(_showcollisions)
    {
        if (_showcollisions == undefined)
            exit;
        
        _showcollisions = get_bool(_showcollisions);
        
        if (_showcollisions != undefined)
        {
            showcollisions = _showcollisions;
            event_perform(ev_other, ev_room_start);
        }
    });
	#endregion
	#region Show HUD Command
    SHOW_HUD = new DebugCommand("showhud", "Shows the HUD", "<bool>", function(_showhud)
    {
        if (_showhud == undefined)
            exit;
        
        _showhud = get_bool(_showhud);
        show_debug_message(!_showhud);
        
        if (_showhud != undefined)
        {
            showhud = _showhud;
            
            with (obj_tv)
            {
                visible = _showhud;
                show_debug_message(visible);
            }
            
            with (obj_camera)
            {
                visible = _showhud;
                show_debug_message(visible);
            }
            
            with (obj_roomname)
            {
                visible = _showhud;
                show_debug_message(visible);
            }
            
            with (obj_pigtotal)
            {
                visible = _showhud;
                show_debug_message(visible);
            }
        }
    });
	#endregion
	#region Warp to Room Command
    PLAYER_ROOM = new DebugCommand("player_room", "Go to given room", "<targetRoom> <targetDoor>", function(_targetRoom, _targetDoor)
    {
        if (_targetRoom == undefined)
            exit;
        
        if (_targetDoor == undefined)
            exit;
        
        _targetRoom = asset_get_index(_targetRoom);
        
        if (_targetRoom == -1)
            exit;
        
        with (obj_player)
        {
            targetRoom = _targetRoom;
            targetDoor = _targetDoor;
        }
        
        instance_create(x, y, obj_fadeout);
    });
	#endregion
	#region Camera Zoom Command
    CAMERA_ZOOM = new DebugCommand("camera_zoom", "Zoom", "<targetzoom> <spd>", function(_targetzoom, _spd)
    {
        if (_targetzoom == undefined)
            exit;
        
        if (_spd != undefined)
            _spd = get_number_string(_spd);
        
        with (obj_camera)
        {
            targetzoom = _targetzoom;
            targetzoom = clamp(targetzoom, 0, max_zoom);
            
            if (_spd != undefined)
                zoomspd = abs(_spd);
        }
    });
	#endregion
	#region Destroy All Ice Blocks Command
    DESTROYICE = new DebugCommand("destroyice", "", "", function()
    {
        instance_destroy(obj_iceblock);
        instance_destroy(obj_iceblockslope);
    });
	#endregion
	#region Enable Hard Mode
    HARDMODE = new DebugCommand("hardmode", "Toggles hardmode", "<bool>", function(_hardmode)
    {
        if (_hardmode == undefined)
            exit;
        
        _hardmode = get_bool(_hardmode);
        show_debug_message(!_hardmode);
        
        if (_hardmode != undefined)
        {
            global.hardmode = _hardmode;
            
            with (obj_hardmode)
                event_perform(ev_other, ev_room_start);
        }
    });
	#endregion
	#region Set Player State Command
    PLAYER_SET_STATE = new DebugCommand("player_set_state", "Changes the player state", "<states.state>", function(_state)
    {
        if (_state == undefined)
            exit;
        
        _state = state_map[? _state];
        
        if (!is_undefined(_state))
        {
            with (obj_player)
            {
                if (object_index == obj_player1 || global.coop)
                {
                    state = _state;
                    var _spr = sprite_index;
                    
                    switch (_state)
                    {
                        case states.normal: _spr = spr_idle; break;
                        case states.cheesepep: _spr = spr_cheesepep_idle; break;
                        case states.knightpep: _spr = spr_knightpepidle; break;
                        case states.firemouth: _spr = spr_firemouth; break;
                        case states.ratmount: _spr = spr_player_ratmountidle; break;
                    }
                    
                    sprite_index = _spr;
                    image_index = 0;
                }
            }
        }
    });
	#endregion
	
    active = 0;
    showcollisions = 1;
    showhud = 1;
	
	// add player states
    state_map = ds_map_create();
    state_map[? "states.normal"] = states.normal;
    state_map[? "states.cheesepep"] = states.cheesepep;
    state_map[? "states.knightpep"] = states.knightpep;
    state_map[? "states.firemouth"] = states.firemouth;
    state_map[? "states.ratmount"] = states.ratmount;
	
	// add all commands
    command_list = ds_list_create();
    ds_list_add(command_list, DESTROYICE, SHOW_HUD, SHOW_COLLISIONS, PLAYER_ROOM, CAMERA_ZOOM, HARDMODE, PLAYER_SET_STATE, PANIC, ALLTOPPINS, GIVEHEAT);
    ds_list_add(command_list, SETCOMBO, GIVEKEY, LOADTEST);
	
	// player input stuffs
    input_text = "";
    text_list = ds_list_create();
    search_commands = ds_list_create();
    ds_list_clear(search_commands);
    search_w = 0;
    keyboard_string = "";
    
	#region Command Functions
    function FindCommand(_command)
    {
        for (var i = 0; i < ds_list_size(command_list); i++)
        {
            var b = command_list[| i];
            
            if (b.command_id == _command)
                return b;
        }
        
        return undefined;
    }
    
    function DoCommand(_command_str)
    {
        var commands = string_split(_command_str, " ");
        
        if (array_length(commands) > 1)
        {
            var c = FindCommand(commands[1]);
            
            if (c != undefined)
            {
                TextList_Add(debug_type.command, _command_str);
                array_delete(commands, 0, 2);
                c.Invoke(commands);
                return true;
            }
            else
            {
                TextList_Add(debug_type.normal, _command_str);
                TextList_Add(debug_type.error, "Invalid command");
            }
        }
        else
        {
            TextList_Add(debug_type.normal, _command_str);
            TextList_Add(debug_type.error, "No text typed");
        }
        
        return false;
    }
    #endregion
	#region String to Value Functions
    function GetDouble(_str)
    {
        var n = string_digits(_str);
        
        if (n != undefined && n != "")
        {
            n = real(_str);
            return n;
        }
        
        return undefined;
    }
    
    function get_bool(_str)
    {
        if (_str == "true")
        {
            _str = true;
            return _str;
        }
        else if (_str == "false")
        {
            _str = false;
            return _str;
        }
        else if (is_real(real(string_digits(_str))))
        {
            _str = bool(real(string_digits(_str)));
            return _str;
        }
        
        return undefined;
    }
    
    function get_number_string(_str)
    {
        var n = _str;
        
        if (is_string(_str))
        {
            n = real(string_digits(_str));
            
            if (string_char_at(_str, 1) == "-")
                n = -real(string_digits(_str));
        }
        
        return n;
    }
	#endregion
}
