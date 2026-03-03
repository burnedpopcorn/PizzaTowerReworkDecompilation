#region Player State Enum
enum states
{
	normal = 0,
	revolver = 1,
	dynamite = 2,
	boots = 3,
	grabbed = 4,
	tumble = 5,
	finishingblow = 6,
	ejected = 7,
	transitioncutscene = 8,
	fireass = 9,
	firemouth = 10,
	mort = 11,
	mortjump = 12,
	mortattack = 13,
	morthook = 14,
	hook = 15,
	ghost = 16,
	ghostpossess = 17,
	titlescreen = 18,
	hookshot = 19,
	tacklecharge = 20,
	cheeseball = 21,
	cheeseballclimbwall = 22,
	slap = 23,
	cheesepep = 24,
	cheesepepstick = 25,
	cheesepepjump = 26,
	cheesepepfling = 27,
	cheesepeplaunch = 28,
	cheesepepstickside = 29,
	cheesepepstickup = 30,
	rideweenie = 31,
	motorcycle = 32,
	boxxedpep = 33,
	boxxedpepspin = 34,
	boxxedpepjump = 35,
	pistolaim = 36,
	climbwall = 37,
	knightpepslopes = 38,
	portal = 39,
	secondjump = 40,
	chainsawbump = 41,
	handstandjump = 42,
	lungeattack = 43,
	lungegrab = 44,
	dashtumble = 45,
	gottreasure = 46,
	knightpep = 47,
	knightpepattack = 48,
	knightpepbump = 49,
	meteorpep = 50,
	bombpep = 51,
	bombgrab = 52,
	bombpepside = 53,
	bombpepup = 54,
	grabbing = 55,
	chainsawpogo = 56,
	shotgunjump = 57,
	pogo = 58,
	stunned = 59,
	highjump = 60,
	chainsaw = 61,
	facestomp = 62,
	mach4 = 63,
	timesup = 64,
	machroll = 65,
	shotgun = 66,
	shotguncrouch = 67,
	shotguncrouchjump = 68,
	shotgunshoot = 69,
	shotgundash = 70,
	shotgunfreefall = 71,
	pistol = 72,
	machfreefall = 73,
	throwing = 74,
	slam = 75,
	superslam = 76,
	skateboard = 77,
	grind = 78,
	grab = 79,
	punch = 80,
	backkick = 81,
	uppunch = 82,
	shoulder = 83,
	backbreaker = 84,
	graffiti = 85,
	bossdefeat = 86,
	pizzathrow = 87,
	bossintro = 88,
	gameover = 89,
	keyget = 90,
	tackle = 91,
	jump = 92,
	ladder = 93,
	slipnslide = 94,
	comingoutdoor = 95,
	smirk = 96,
	Sjump = 97,
	victory = 98,
	Sjumpprep = 99,
	crouch = 100,
	crouchjump = 101,
	crouchslide = 102,
	mach1 = 103,
	mach2 = 104,
	machslide = 105,
	bump = 106,
	hurt = 107,
	freefall = 108,
	hang = 109,
	turning = 110,
	freefallland = 111,
	door = 112,
	barrel = 113,
	barreljump = 114,
	barrelclimbwall = 115,
	barrelslide = 116,
	current = 117,
	boulder = 118,
	taxi = 119,
	runonball = 120,
	mach3 = 121,
	freefallprep = 122,
	Sjumpland = 123,
	faceplant = 124,
	rage = 125,
	idle = 126,
	bounce = 127,
	charge = 128,
	pizzagoblinthrow = 129,
	turn = 130,
	hitceiling = 131,
	hitwall = 132,
	unknown_1 = 133,
	walk = 134,
	fall = 135,
	land = 136,
	hit = 137,
	stun = 138,
	recovery = 139,
	stomped = 140,
	chase = 141,
	spawnenemy = 142,
	arena = 143,
	arenaintro = 144,
	arenaround = 145,
	actor = 146,
	Parry = 147,
	golf = 148,
	float = 149,
	tube = 150,
	unused_2 = 151,
	policetaxi = 152,
	shoulderbash = 153,
	pummel = 154,
	staggered = 155,
	thrown = 156,
	boss_supershoulderbash = 157,
	boss_superattackstart = 158,
	boss_superattackcharge = 159,
	boss_superattack = 160,
	boss_shoulderturn = 161,
	boss_fistmatch = 162,
	boss_fistmatchend = 163,
	boss_groundpunchstart = 164,
	slipbanan = 165,
	boss_millionpunch = 166,
	boss_skateboardturn = 167,
	boss_bombkick = 168,
	boss_bombpogo = 169,
	boss_jetpackstart = 170,
	boss_jetpack = 171,
	boss_jetpackcancel = 172,
	boss_jetpackspin = 173,
	boss_shield = 174,
	boss_helicopterhat = 175,
	boss_panicjump = 176,
	boss_smokebombstart = 177,
	boss_smokebombcrawl = 178,
	boss_springshoes = 179,
	boss_cardboard = 180,
	boss_cardboardend = 181,
	boss_mockery = 182,
	bombdelete = 183,
	rocket = 184,
	rocketslide = 185,
	gotoplayer = 186,
	trickjump = 187,
	totem = 188,
	underground = 189,
	ridecow = 190,
	ratmount = 191,
	ratmountjump = 192,
	ratmountattack = 193,
	ratmountspit = 194,
	ratmountclimbwall = 195,
	ratmounthurt = 196,
	ratmountgroundpound = 197,
	ratmountbounce = 198,
	unused_3 = 199,
	ratmountballoon = 200,
	ratmounttumble = 201,
	ratmountgrind = 202,
	ratmounttrickjump = 203,
	ratgrabbed = 204,
	blockstance = 205,
	balloon = 206,
	debugstate = 207,
	trashjumpprep = 208,
	trashjump = 209,
	trashroll = 210,
	stringfling = 211,
	stringjump = 212,
	noisejetpack = 213,
	spiderweb = 214,
	robotidle = 215,
	robotintro = 216,
	robotroaming = 217,
	robotchase = 218,
	flushidle = 219,
	flushtransition = 220,
	animatronic = 221,
	pizzaface_moustache = 222,
	pizzaface_mouth = 223,
	pizzaface_eyes = 224,
	pizzaface_nose = 225,
	pizzaface_ram = 226,
	pizzaface_phase2transition = 227,
	pizzahead_look = 228,
	pizzahead_fishing = 229,
	unused_4 = 230,
	pizzahead_bombrun = 231,
	pizzahead_npcthrow = 232,
	pizzahead_portraitthrow = 233,
	pizzahead_enguarde = 234,
	pizzahead_sexypicture = 235,
	pizzahead_pullinglevel = 236,
	pizzahead_eat = 237,
	pizzahead_surprisebox = 238,
	pizzahead_spinningrun = 239,
	pizzahead_spinningkick = 240,
	pizzahead_spinningpunch = 241,
	pizzahead_groundpunch = 242,
	pizzahead_bigkick = 243,
	pizzahead_slamhead = 244,
	pizzahead_slamhead2 = 245,
}
#endregion

if (instance_number(object_index) > 1)
{
    instance_destroy();
    exit;
}

verticalbuffer = 0;
webID = noone;
float = 0;
boxxedpepjump = 6;
boxxedpepjumpmax = 10;
icemovespeed = 0;

// save previous values
prevmove = 0;
prevhsp = 0;
prevstate = states.normal;
prevxscale = 1;
move = 0;
prevmovespeed = 0;
previcemovespeed = 0;

icedir = 1;
icemomentum = 0;
savedicedir = 1;
ispeppino = 1;
isgustavo = 0;

// important
jumped = 1;
grav = 0.5;
hsp = 0;
vsp = 0;
vsp_carry = 0;
hsp_carry = 0;
sticking = 0;
platformid = noone;
xscale = 1;
yscale = 1;
facehurt = 0;
steppy = 0;
depth = -7;
movespeed = 19;
jumpstop = 0;

ramp = 0;
ramp_points = 0;
bombup_dir = 1;
knightmomentum = 0;
grabbingenemy = 0;
blur_effect = 0;

// firemouth stuff
firemouth_dir = 1;
firemouth_max = 10;
firemouth_buffer = firemouth_max;
firemouth_afterimage = 0;

// objects and object buffers
cow_buffer = 0;
balloonbuffer = 0;
shoot_buffer = 0;
shoot_max = 20;
dynamite_inst = noone;
golfid = noone;
bombgrabID = noone;

barrelslope = 0;
barrel_maxmovespeed = 16;
barrel_maxfootspeed = 12;
barrel_rollspeed_threshold = 12;
barrel_accel = 0.15;
barrel_deccel = 0.5;
barrel_slopeaccel = 0.25;
barrel_slopedeccel = 0.5;
barrelroll_slopeaccel = 0.5;
barrelroll_slopedeccel = 0.35;

hurt_buffer = -1;
hurt_max = 120;

invhurt_buffer = 0;
invhurt_max = 30;

ratmount_movespeed = 6;
ratmount_fallingspeed = 0;
ratgrabbedID = noone;

cheesepep_buffer = 0;
cheesepep_max = 10;

pepperman_accel = 0.25;
pepperman_deccel = 0.5;
pepperman_accel_air = 0.15;
pepperman_deccel_air = 0.25;
pepperman_maxhsp_normal = 6;
pepperman_jumpspeed = 11;
pepperman_grabID = noone;

shoulderbash_mspeed_start = 12;
shoulderbash_mspeed_loop = 10;
shoulderbash_jumpspeed = 11;

visible = true;
state = states.titlescreen;

// player animations
jumpAnim = 1;
landAnim = 0;
machslideAnim = 0;
moveAnim = 1;
stopAnim = 1;
crouchslideAnim = 1;
crouchAnim = 1;
machhitAnim = 0;
stompAnim = 0;

inv_frames = 0;
hurted = 0;
autodash = 0;
mach2 = 0;

stop_buffer = 8;
slope_buffer = 8;
stop_max = 16;

// player parrying
parry = 0;
parry_inst = noone;
taunt_to_parry_max = 10;
parry_count = 0;
parry_max = 8;

is_firing = 0;

// input buffers
input_buffer_jump = 8;
input_buffer_secondjump = 8;
input_buffer_highjump = 8;
input_buffer_walljump = 0;
input_attack_buffer = 0;
input_finisher_buffer = 0;
input_up_buffer = 0;
input_down_buffer = 0;

hit_connected = 0;

// for doors and warps
player_x = x;
player_y = y;
targetRoom = sewer_5;
targetDoor = "A";

flash = 0;
key_particles = 0;
barrel = 0;
bounce = 0;
a = 0;
idle = 0;
attacking = 0;
slamming = 0;
superslam = 0;
grounded = 1;
grinding = 0;
machpunchAnim = 0;
punch = 0;
machfreefall = 0;
shoot = 0;
instakillmove = 0;
stunmove = 0;
windingAnim = 0;
facestompAnim = 0;
ladderbuffer = 0;
toomuchalarm1 = 0;
toomuchalarm2 = 0;
idleanim = 0;
momemtum = 0;
cutscene = 0;
grabbing = 0;
dir = xscale;
shotgunAnim = 0;

goingdownslope = 0;
goingupslope = 0;

fallinganimation = 0;
bombpeptimer = 100;
suplexmove = 0;
suplexhavetomash = 0;
anger = 0;
angry = 0;
baddiegrabbedID = obj_hardmode;
spr_palette = spr_peppalette;
character = "P";
scr_characterspr();
paletteselect = 1;
colorchange = 0;

// treasure room
treasure_x = 0;
treasure_y = 0;
treasure_room = sewer_5;

wallspeed = 0;

// save previous values for after taunting
tauntstoredstate = states.normal;
tauntstoredmovespeed = 6;
tauntstoredsprite = spr_player_idle;
taunttimer = 20;
tauntstoredvsp = 0;
tauntstoredisgustavo = 0;

tube_id = -1;

// values for returning to hub
backtohubstartx = x;
backtohubstarty = y;
backtohubroom = sewer_5;

slapcharge = 0;
slaphand = 1;
slapbuffer = 8;
slapflash = 0;

freefallsmash = 0;
costumercutscenetimer = 0;
heavy = 0;

// values from last room
lastroom_x = 0;
lastroom_y = 0;
lastroom = sewer_5;

// hallway warp shit
hallway = 0;
savedhallway = 0;
hallwaydirection = 0;
savedhallwaydirection = 0;
vhallwaydirection = 0;
savedvhallwaydirection = 0;
verticalhallway = 0;
savedverticalhallway = 0;
vertical_x = x;
verticalhall_vsp = 0;

box = 0;

roomstartx = 0;
roomstarty = 0;

swingdingbuffer = 0;
swingdingdash = 0;
lastmove = 0;
backupweapon = 0;
stickpressed = 0;
spotlight = 1;

// player effects
macheffect = 0;
chargeeffectid = obj_null;
dashcloudid = obj_null;
crazyruneffectid = obj_null;
fightball = 0;
superslameffectid = obj_null;
speedlineseffectid = obj_null;
angryeffectid = obj_null;

thrown = 0;

// player sounds
mach1snd = -1;
mach2snd = -1;
mach3snd = -1;
knightslide = -1;
bombpep1snd = -1;
mach4snd = -1;
tumble2snd = -1;
tumble1snd = -1;
tumble3snd = -1;
superjumpholdsnd = -1;
superjumpprepsnd = -1;
suplexdashsnd = -1;

pogospeed = 2;
pogocharge = 100;
pogochargeactive = 0;

wallclingcooldown = 10;
bombcharge = 0;
flashflicker = 0;
flashflickertime = 0;
kickbomb = 0;
doublejump = 0;
pogospeedprev = 0;
fightballadvantage = 0;
coopdelay = 0;

// supercharge stuff
supercharged = 0;
superchargedeffectid = obj_null;

// shield powerup
pizzashield = 0;
pizzashieldid = obj_null;

pizzapepper = 0;
#region Transfos
transformation[0] = states.bombpep;
transformation[1] = states.knightpep;
transformation[2] = states.knightpepslopes;
transformation[3] = states.boxxedpep;
transformation[4] = states.cheeseball;
transformation[5] = states.cheesepep;
transformation[6] = states.cheesepepstick;
transformation[7] = states.cheesepepstickup;
transformation[8] = states.cheesepepstickside;
transformation[9] = states.firemouth;
transformation[10] = states.fireass;
transformation[11] = states.stunned;
transformation[12] = states.rideweenie;
transformation[13] = states.gameover;
transformation[14] = states.door;
transformation[15] = states.ghost;
transformation[16] = states.ghostpossess;
transformation[17] = states.mort;
transformation[18] = states.tube;
transformation[19] = states.actor;
transformation[20] = states.rocket;
transformation[21] = states.gotoplayer;
transformation[22] = states.bombgrab;
transformation[23] = states.bombpepside;
transformation[24] = states.bombpepup;
transformation[25] = states.barrelslide;
transformation[26] = states.barreljump;
transformation[27] = states.barrel;
transformation[28] = states.cheeseballclimbwall;
transformation[29] = states.motorcycle;
#endregion
c = 0;
stallblock = 0;
breakdance = 50;
skateboarding = 0;

// values for when hit
hitX = x;
hitY = y;
hithsp = 0;
hitvsp = 0;
hitstunned = 0;
hitxscale = 1;
stunned = 0;
hitLag = 25;

supercharge = 0;
mort = 0;
sjumpvsp = -12;
freefallvsp = 15;
hitlist = ds_list_create();
animlist = ds_list_create();

// lunge attack
lungeattackID = noone;
lunge_hits = 0;
lunge_hit_buffer = 0;
lunge_buffer = 0;

finisher = 0;
finisher_buffer = 0;
finisher_hits = 0;

uplaunch = 0;
downlaunch = 0;
dash_doubletap = 0;
finishingblow = 0;

launch = 0;
launched = 1;
launch_buffer = 0;

jetpackfuel = 0;
jetpackmax = 200;

walljumpbuffer = 0;
farmerpos = 0;
clowntimer = 0;

knightmiddairstop = 0;
knightmove = -1;

#region Set Globals
if (!variable_global_exists("saveroom"))
{
    global.saveroom = ds_list_create();
    global.playerhealth = 100;
    global.instancelist = ds_list_create();
    global.followerlist = ds_list_create();
    global.maxrailspeed = 2;
    global.railspeed = global.maxrailspeed;
    global.levelreset = 0;
    global.temperature = 0;
    global.temperature_spd = 0.01;
    global.temp_thresholdnumber = 5;
    global.use_temperature = 0;
    global.timedgatetimer = 0;
    global.timedgatetime = 0;
    global.key_inv = 0;
    global.shroomfollow = 0;
    global.cheesefollow = 0;
    global.tomatofollow = 0;
    global.sausagefollow = 0;
    global.pineapplefollow = 0;
    global.pepanimatronic = 0;
    global.keyget = 0;
    global.collect = 0;
    global.collectN = 0;
    global.treasure = 0;
    global.combo = 0;
    global.combotime = 0;
    global.heattime = 0;
    global.pizzacoin = 0;
    global.toppintotal = 1;
    global.hit = 0;
    global.baddieroom = ds_list_create();
    global.hp = 2;
    global.gotshotgun = 0;
    global.showgnomelist = 1;
    global.panic = 0;
    global.snickchallenge = 0;
    global.golfhit = 0;
    ini_open("saveData.ini");
    global.option_fullscreen = ini_read_real("Option", "fullscreen", 1);
    global.option_resolution = ini_read_real("Option", "resolution", 1);
    global.option_master_volume = ini_read_real("Option", "master_volume", 1);
    global.option_music_volume = ini_read_real("Option", "music_volume", 1);
    global.option_sfx_volume = ini_read_real("Option", "sfx_volume", 1);
    global.option_vibration = ini_read_real("Option", "vibration", 1);
    ini_close();
    
    if (global.option_fullscreen == 0)
        window_set_fullscreen(false);
    
    if (global.option_fullscreen == 1)
        window_set_fullscreen(true);
    
    var _os_r = global.option_resolution;
    var resolutionX = (_os_r == 0) ? 480 : ((_os_r == 1) ? 960 : 1920);
    var resolutionY = (_os_r == 0) ? 270 : ((_os_r == 1) ? 540 : 1080);
    window_set_size(resolutionX, resolutionY);
    set_master_gain(global.option_master_volume);
    global.style = -1;
    global.secretfound = 0;
    global.shotgunammo = 0;
    global.monsterspeed = 0;
    global.monsterlives = 3;
    global.giantkey = 0;
    global.coop = 0;
    global.baddiespeed = 1;
    global.baddiepowerup = 0;
    global.baddierage = 0;
    global.style = 0;
    global.stylethreshold = 0;
    global.pizzadelivery = 0;
    global.failcutscene = 0;
    global.pizzasdelivered = 0;
    global.spaceblockswitch = 1;
    global.gerome = 0;
    global.bullet = 0;
    global.fuel = 3;
    global.bigfont = font_add_sprite_ext(spr_font, "ABCDEFGHIJKLMNOPQRSTUVWXYZ!.1234567890:", 1, 0);
    global.collectfont = font_add_sprite_ext(spr_font_collect, "0123456789", 1, 0);
    global.combofont = font_add_sprite_ext(spr_font_combo, "0123456789/", 1, 0);
    global.smallfont = font_add_sprite_ext(spr_smallerfont, "ABCDEFGHIJKLMNOPQRSTUVWXYZ!.:?1234567890", 1, 0);
    global.ammorefill = 0;
    global.ammoalt = 1;
    global.mort = 0;
    global.stylelock = 0;
    global.attackstyle = 0;
    global.pummeltest = 1;
    global.horse = 0;
    global.checkpoint_room = noone;
    global.checkpoint_door = "A";
    global.kungfu = 0;
    global.graffiticount = 0;
    global.graffitimax = 10;
    global.noisejetpack = 0;
    global.hasfarmer = array_create(3, 0);
    global.savedattackstyle = noone;
}
#endregion
angle = 0;
