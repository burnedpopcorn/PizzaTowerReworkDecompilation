var _player1 = obj_player1.spotlight ? 246 : 245;
var _player2 = obj_player1.spotlight ? 245 : 246;
var _p1state = _player1.state;

if (_p1state == UnknownEnum.Value_84 || _p1state == UnknownEnum.Value_61)
    _p1state = _player1.tauntstoredstate;

var _p1spr = _player1.sprite_index;
var _p1movespeed = _player1.movespeed;

switch (_player1.character)
{
    case "P":
        var _validstate = _p1state == UnknownEnum.Value_103 || _p1state == UnknownEnum.Value_104 || _p1state == UnknownEnum.Value_121 || _p1state == UnknownEnum.Value_37 || _p1state == UnknownEnum.Value_105 || _p1state == UnknownEnum.Value_65 || _p1state == UnknownEnum.Value_42;
        spr_speedbarHUD = 1327;
        spr_speedbar_index = 0;
        
        if (_validstate)
        {
            if (_p1movespeed < 2.4)
            {
                spr_speedbar_index = 0;
            }
            else if (_p1movespeed >= 2.4 && _p1movespeed < 4.8)
            {
                spr_speedbar_index = 1;
            }
            else if (_p1movespeed >= 4.8 && _p1movespeed < 7.2)
            {
                spr_speedbar_index = 2;
            }
            else if (_p1movespeed >= 7.2 && _p1movespeed < 9.6)
            {
                spr_speedbar_index = 3;
            }
            else if (_p1movespeed >= 9.6 && _p1movespeed < 12)
            {
                spr_speedbar_index = 4;
            }
            else if (_p1movespeed >= 12)
            {
                spr_speedbarHUD = 1326;
                spr_speedbar_index = -1;
            }
        }
        
        break;
    
    case "N":
        var _p1pogospeed = _player1.pogospeed;
        spr_speedbarHUD = 1327;
        
        if (_p1pogospeed < 10)
        {
            spr_speedbar_index = 0;
        }
        else if (_p1pogospeed >= 10 && _p1pogospeed < 14)
        {
            spr_speedbar_index = 3;
        }
        else if (_p1pogospeed >= 14)
        {
            spr_speedbar_index = -1;
            spr_speedbarHUD = 1327;
        }
        
        break;
    
    case "V":
        spr_speedbarHUD = -4;
        break;
}

var _char = _player1.character;
ispeppino = _player1.ispeppino;

if (_char == "P" && ispeppino)
{
    spr_player = 1356;
    
    switch (_p1spr)
    {
        case 510:
            spr_player = 1351;
            break;
        
        case 511:
            spr_player = 1356;
            break;
        
        case 495:
            spr_player = 1336;
            break;
        
        case 494:
            spr_player = 1336;
            break;
        
        case 487:
            spr_player = 1330;
            break;
        
        case 490:
        case 488:
        case 489:
        case 776:
            spr_player = 1338;
            break;
        
        case 722:
            spr_player = 1334;
            break;
        
        case 667:
        case 807:
            spr_player = 1350;
            break;
        
        case 810:
        case 626:
            spr_player = 1340;
            break;
        
        case 625:
            spr_player = 1342;
            break;
        
        case 778:
            spr_player = 1339;
            break;
    }
    
    if (spr_player == 1356 && instance_exists(obj_itspizzatime))
        spr_player = 1338;
    
    if (spr_player == 1356 && global.combo >= 20)
        spr_player = 1347;
    
    if (spr_player == 1356)
    {
        switch (_p1state)
        {
            case UnknownEnum.Value_47:
                if (sprite_index != _player1.spr_knightpepstart)
                    spr_player = 1336;
                
                break;
            
            case UnknownEnum.Value_38:
                spr_player = 1336;
                break;
            
            case UnknownEnum.Value_123:
                spr_player = 1343;
                break;
            
            case UnknownEnum.Value_111:
                if (shake_mag > 0)
                    spr_player = 1343;
                
                break;
            
            case UnknownEnum.Value_90:
            case UnknownEnum.Value_96:
            case UnknownEnum.Value_46:
                spr_player = 1334;
                break;
            
            case UnknownEnum.Value_103:
            case UnknownEnum.Value_61:
            case UnknownEnum.Value_122:
            case UnknownEnum.Value_108:
            case UnknownEnum.Value_91:
            case UnknownEnum.Value_97:
            case UnknownEnum.Value_75:
            case UnknownEnum.Value_99:
            case UnknownEnum.Value_79:
            case UnknownEnum.Value_80:
            case UnknownEnum.Value_84:
            case UnknownEnum.Value_81:
            case UnknownEnum.Value_82:
            case UnknownEnum.Value_83:
                spr_player = 1344;
                break;
            
            case UnknownEnum.Value_104:
            case UnknownEnum.Value_37:
            case UnknownEnum.Value_42:
            case UnknownEnum.Value_76:
                spr_player = 1340;
                break;
            
            case UnknownEnum.Value_121:
                spr_player = 1342;
                
                if (_p1spr == 761)
                    spr_player = 1345;
                
                break;
            
            case UnknownEnum.Value_107:
            case UnknownEnum.Value_64:
            case UnknownEnum.Value_51:
                spr_player = 1339;
                break;
            
            case UnknownEnum.Value_88:
                if (_p1spr == 694 || _p1spr == 746)
                    spr_player = 1339;
                else if (_p1spr == 602)
                    spr_player = 1334;
                
                break;
        }
        
        if (spr_player == 1356)
        {
            if (global.stylethreshold == 2)
                spr_player = 1329;
            else if (_p1spr == 571 || _p1spr == 570)
                spr_player = 1333;
            else if (global.stylethreshold >= 3)
                spr_player = 1349;
            else if (_p1spr == 529)
                spr_player = 1347;
        }
    }
}
else if (_char == "N" || (_char == "P" && !ispeppino))
{
    spr_player = 1241;
    
    switch (_p1spr)
    {
        case _player1.spr_knightpepthunder:
            spr_player = 1250;
            break;
        
        case _player1.spr_knightpepstart:
            spr_player = 1252;
            break;
        
        case _player1.spr_bombpepend:
            spr_player = 1253;
            break;
        
        case _player1.spr_bombpepintro:
        case _player1.spr_bombpeprunabouttoexplode:
        case _player1.spr_bombpeprun:
        case _player1.spr_fireass:
            spr_player = 1254;
            break;
        
        case 722:
            spr_player = 1240;
            break;
        
        case 667:
        case 807:
            spr_player = 1350;
            break;
        
        case _player1.spr_dive:
        case _player1.spr_machslideboost:
            spr_player = 1243;
            break;
        
        case _player1.spr_mach3boost:
            spr_player = 1245;
            break;
        
        case _player1.spr_fireassend:
            spr_player = 1238;
            break;
    }
    
    if (spr_player == 1241 && instance_exists(obj_itspizzatime))
        spr_player = 1254;
    
    if (spr_player == 1241 && global.combo >= 20)
        spr_player = 1255;
    
    if (spr_player == 1241)
    {
        switch (_p1state)
        {
            case UnknownEnum.Value_47:
                if (sprite_index != _player1.spr_knightpepstart)
                    spr_player = 1252;
                
                break;
            
            case UnknownEnum.Value_38:
                spr_player = 1252;
                break;
            
            case UnknownEnum.Value_123:
                spr_player = 1246;
                break;
            
            case UnknownEnum.Value_111:
                if (shake_mag > 0)
                    spr_player = 1246;
                
                break;
            
            case UnknownEnum.Value_90:
            case UnknownEnum.Value_96:
            case UnknownEnum.Value_46:
                spr_player = 1240;
                break;
            
            case UnknownEnum.Value_103:
            case UnknownEnum.Value_61:
            case UnknownEnum.Value_122:
            case UnknownEnum.Value_108:
            case UnknownEnum.Value_91:
            case UnknownEnum.Value_97:
            case UnknownEnum.Value_75:
            case UnknownEnum.Value_99:
            case UnknownEnum.Value_79:
            case UnknownEnum.Value_80:
            case UnknownEnum.Value_84:
            case UnknownEnum.Value_81:
            case UnknownEnum.Value_82:
            case UnknownEnum.Value_83:
                spr_player = 1242;
                break;
            
            case UnknownEnum.Value_58:
            case UnknownEnum.Value_104:
            case UnknownEnum.Value_37:
            case UnknownEnum.Value_42:
            case UnknownEnum.Value_76:
                spr_player = 1243;
                break;
            
            case UnknownEnum.Value_121:
                spr_player = 1245;
                
                if (_p1spr == _player1.spr_crazyrun)
                    spr_player = 1247;
                
                break;
            
            case UnknownEnum.Value_107:
            case UnknownEnum.Value_64:
            case UnknownEnum.Value_51:
                spr_player = 1238;
                break;
            
            case UnknownEnum.Value_88:
                if (_p1spr == 694 || _p1spr == 746)
                    spr_player = 1238;
                else if (_p1spr == 602)
                    spr_player = 1240;
                
                break;
        }
        
        if (spr_player == 1241)
        {
            if (_player1.angry)
                spr_player = 1248;
            else if (_p1spr == _player1.spr_hurtidle || _p1spr == _player1.spr_hurtwalk)
                spr_player = 1237;
            else if (global.panic || global.miniboss)
                spr_player = 1254;
            else if (_p1spr == 529)
                spr_player = 1255;
        }
    }
}
else if (_char == "V")
{
    spr_speedbarHUD = -4;
    spr_player = 2352;
    
    if ((healthshaketime > 0 && playerhealthup) || _p1spr == 2262 || _p1state == UnknownEnum.Value_90 || _p1state == UnknownEnum.Value_46)
        spr_player = 2356;
    else if (_p1state == UnknownEnum.Value_3)
        spr_player = 2357;
    else if ((healthshaketime > 0 && playerhealthup) && _p1state == UnknownEnum.Value_107)
        spr_player = 2358;
    else if (global.panic)
        spr_player = 2360;
    else if (_player1.angry)
        spr_player = 2355;
}
