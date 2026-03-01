switch (image_index)
{
    case 0:
        contentEditor = 370;
        break;
    
    case 1:
        contentEditor = 242;
        break;
    
    case 2:
        contentEditor = 380;
        break;
    
    case 3:
        contentEditor = 376;
        break;
    
    case 4:
        contentEditor = 379;
        break;
    
    case 5:
        contentEditor = 400;
        break;
    
    case 6:
        contentEditor = 402;
        break;
}

with (instance_create_layer(x, y, "Level_structure", obj_baddiespawner))
    content = other.contentEditor;
