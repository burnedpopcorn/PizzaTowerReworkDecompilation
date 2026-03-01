depth = -500;
DEBUG = 1;

if (parameter_count() > 2)
    DEBUG = 1;

if (!DEBUG)
{
    var n = parameter_count();
    
    for (var i = 0; i < n; i++)
    {
        if (parameter_string(i) == "-debug")
            DEBUG = 1;
    }
}

if (!DEBUG)
    instance_destroy();

if (DEBUG)
{
    active = 0;
    GIVEKEY = new DebugCommand("givekey", "", "", function()
    {
        global.key_inv = 1;
    });
    LOADTEST = new DebugCommand("loadtest", "", "", function()
    {
        with (obj_debugcontroller)
        {
            DoCommand("showcollisions 1");
            DoCommand("player_room rm_testing4 A");
        }
    });
    SETCOMBO = new DebugCommand("set_combo", "Set the combo", "<combo> <combotime:optional>", function(arg0, arg1)
    {
        if (arg0 == undefined)
            exit;
        
        if (arg1 == undefined)
            arg1 = 60;
        
        global.combo = arg0;
        global.combotime = arg1;
        
        with (obj_player)
            supercharge = 10;
    });
    GIVEHEAT = new DebugCommand("giveheat", "Gives heat", "", function()
    {
        global.style += 100;
    });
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
    PANIC = new DebugCommand("panic", "Toggles pizza time", "<minutes> <seconds>", function(arg0, arg1)
    {
        if (arg0 != undefined)
        {
            arg0 = get_number_string(arg0);
            global.minutes = arg0;
        }
        
        if (arg1 != undefined)
        {
            arg1 = get_number_string(arg1);
            global.seconds = clamp(arg1, 0, 60);
        }
        
        global.panic = !global.panic;
        
        if (global.panic)
            obj_camera.alarm[1] = 60;
    });
    SHOW_COLLISIONS = new DebugCommand("showcollisions", "Shows the collisions", "<bool>", function(arg0)
    {
        if (arg0 == undefined)
            exit;
        
        arg0 = get_bool(arg0);
        
        if (arg0 != undefined)
        {
            showcollisions = arg0;
            event_perform(ev_other, ev_room_start);
        }
    });
    SHOW_HUD = new DebugCommand("showhud", "Shows the HUD", "<bool>", function(arg0)
    {
        if (arg0 == undefined)
            exit;
        
        arg0 = get_bool(arg0);
        show_debug_message(!arg0);
        
        if (arg0 != undefined)
        {
            showhud = arg0;
            
            with (obj_tv)
            {
                visible = arg0;
                show_debug_message(visible);
            }
            
            with (obj_camera)
            {
                visible = arg0;
                show_debug_message(visible);
            }
            
            with (obj_roomname)
            {
                visible = arg0;
                show_debug_message(visible);
            }
            
            with (obj_pigtotal)
            {
                visible = arg0;
                show_debug_message(visible);
            }
        }
    });
    PLAYER_ROOM = new DebugCommand("player_room", "Go to given room", "<targetRoom> <targetDoor>", function(arg0, arg1)
    {
        if (arg0 == undefined)
            exit;
        
        if (arg1 == undefined)
            exit;
        
        arg0 = asset_get_index(arg0);
        
        if (arg0 == -1)
            exit;
        
        with (obj_player)
        {
            targetRoom = arg0;
            targetDoor = arg1;
        }
        
        instance_create(x, y, obj_fadeout);
    });
    CAMERA_ZOOM = new DebugCommand("camera_zoom", "Zoom", "<targetzoom> <spd>", function(arg0, arg1)
    {
        if (arg0 == undefined)
            exit;
        
        if (arg1 != undefined)
            arg1 = get_number_string(arg1);
        
        with (obj_camera)
        {
            targetzoom = arg0;
            targetzoom = clamp(targetzoom, 0, max_zoom);
            
            if (arg1 != undefined)
                zoomspd = abs(arg1);
        }
    });
    DESTROYICE = new DebugCommand("destroyice", "", "", function()
    {
        instance_destroy(obj_iceblock);
        instance_destroy(obj_iceblockslope);
    });
    HARDMODE = new DebugCommand("hardmode", "Toggles hardmode", "<bool>", function(arg0)
    {
        if (arg0 == undefined)
            exit;
        
        arg0 = get_bool(arg0);
        show_debug_message(!arg0);
        
        if (arg0 != undefined)
        {
            global.hardmode = arg0;
            
            with (obj_hardmode)
                event_perform(ev_other, ev_room_start);
        }
    });
    PLAYER_SET_STATE = new DebugCommand("player_set_state", "Changes the player state", "<states.state>", function(arg0)
    {
        if (arg0 == undefined)
            exit;
        
        arg0 = state_map[? arg0];
        
        if (!is_undefined(arg0))
        {
            with (obj_player)
            {
                if (object_index == obj_player1 || global.coop)
                {
                    state = arg0;
                    var _spr = sprite_index;
                    
                    switch (arg0)
                    {
                        case UnknownEnum.Value_0:
                            _spr = spr_idle;
                            break;
                        
                        case UnknownEnum.Value_24:
                            _spr = spr_cheesepep_idle;
                            break;
                        
                        case UnknownEnum.Value_47:
                            _spr = spr_knightpepidle;
                            break;
                        
                        case UnknownEnum.Value_10:
                            _spr = spr_firemouth;
                            break;
                        
                        case UnknownEnum.Value_191:
                            _spr = spr_player_ratmountidle;
                            break;
                    }
                    
                    sprite_index = _spr;
                    image_index = 0;
                }
            }
        }
    });
    active = 0;
    showcollisions = 1;
    showhud = 1;
    state_map = ds_map_create();
    state_map[? "states.normal"] = UnknownEnum.Value_0;
    state_map[? "states.cheesepep"] = UnknownEnum.Value_24;
    state_map[? "states.knightpep"] = UnknownEnum.Value_47;
    state_map[? "states.firemouth"] = UnknownEnum.Value_10;
    state_map[? "states.ratmount"] = UnknownEnum.Value_191;
    command_list = ds_list_create();
    ds_list_add(command_list, DESTROYICE, SHOW_HUD, SHOW_COLLISIONS, PLAYER_ROOM, CAMERA_ZOOM, HARDMODE, PLAYER_SET_STATE, PANIC, ALLTOPPINS, GIVEHEAT);
    ds_list_add(command_list, SETCOMBO, GIVEKEY, LOADTEST);
    input_text = "";
    text_list = ds_list_create();
    search_commands = ds_list_create();
    ds_list_clear(search_commands);
    search_w = 0;
    keyboard_string = "";
    
    function FindCommand(arg0)
    {
        for (var i = 0; i < ds_list_size(command_list); i++)
        {
            var b = command_list[| i];
            
            if (b.command_id == arg0)
                return b;
        }
        
        return undefined;
    }
    
    function DoCommand(arg0)
    {
        var commands = string_split(arg0, " ");
        
        if (array_length(commands) > 1)
        {
            var c = FindCommand(commands[1]);
            
            if (c != undefined)
            {
                TextList_Add(UnknownEnum.Value_1, arg0);
                array_delete(commands, 0, 2);
                c.Invoke(commands);
                return 1;
            }
            else
            {
                TextList_Add(UnknownEnum.Value_0, arg0);
                TextList_Add(UnknownEnum.Value_3, "Invalid command");
            }
        }
        else
        {
            TextList_Add(UnknownEnum.Value_0, arg0);
            TextList_Add(UnknownEnum.Value_3, "No text typed");
        }
        
        return 0;
    }
    
    function GetDouble(arg0)
    {
        var n = string_digits(arg0);
        
        if (n != undefined && n != "")
        {
            n = real(arg0);
            return n;
        }
        
        return undefined;
    }
    
    function get_bool(arg0)
    {
        if (arg0 == "true")
        {
            arg0 = 1;
            return arg0;
        }
        else if (arg0 == "false")
        {
            arg0 = 0;
            return arg0;
        }
        else if (is_real(real(string_digits(arg0))))
        {
            arg0 = bool(real(string_digits(arg0)));
            return arg0;
        }
        
        return undefined;
    }
    
    function get_number_string(arg0)
    {
        var n = arg0;
        
        if (is_string(arg0))
        {
            n = real(string_digits(arg0));
            
            if (string_char_at(arg0, 1) == "-")
                n = -real(string_digits(arg0));
        }
        
        return n;
    }
}
