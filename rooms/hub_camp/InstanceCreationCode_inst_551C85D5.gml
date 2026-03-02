if (global.forestcutscene == noone)
    global.forestcutscene = quick_ini_read_real(get_savefile_ini(), "cutscene", "forest", 0);

if (!global.forestcutscene)
    instance_destroy();
