depth = 1;
global.afterimage_list = ds_list_create();

enum afterimagetype 
{
	normal = 0,
	mach3effect = 1,
	heatattack = 2,
	firemouth = 3,
	blur = 4,
	last = 5,
}

alpha = array_create(afterimagetype.last, 1);
alpha[afterimagetype.heatattack] = 0.5;
shd_alpha = shader_get_uniform(shd_firemouth_afterimage, "newAlpha");
