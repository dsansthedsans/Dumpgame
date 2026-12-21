/// @descr get type
can_damage = true;
outside_box = false; // if 0, image_scale won't matter
destroy_on_impact = true;
assist_can_destroy = true;
image_xscale = 2;
image_yscale = 2;
image_alpha = 1;
image_speed = 0;
image_index = 0;
active = 1;
stage = 0;
delay = 0;
siner = 0;
dmg = 3;
// TESTGUY
if (type == -1)
{
	sprite_index = spr_battle_blt_test;
	image_alpha = 0;
	outside_box = true;
	audio_play(snd_appearSpear, false, VOLUME_SOUND);
}
// Dummy
if (type == 1.0)
{
	sprite_index = spr_battle_blt_gear;
    if (irandom_range(1, 100) <= 25)
    {
        sprite_index = spr_battle_blt_gearBig;
        if (irandom_range(1, 100) <= 25)
            sprite_index = spr_battle_blt_gearBigger;
    }
	direction = point_direction(x, y, controller.heart.x, controller.heart.y);
}
if (type == 1.1)
{
    side = 0;
    if (x > controller.box_x)
        side = 1;
    sprite_index = spr_battle_blt_gearBig;
    if (irandom_range(1, 100) <= 25)
        sprite_index = spr_battle_blt_gearBigger;
    direction = point_direction(x, y, irandom_range(controller.box_x - (controller.box_w / 2) + (controller.box_borderw * 2), controller.box_x + (controller.box_w / 2) - (controller.box_borderw * 2)), controller.box_y + (controller.box_h / 2));
    //direction = point_direction(x, y, (controller.box_x + ((controller.box_w / 2) * ((side == 0) ? -1 : 1))), controller.box_y);
}
if (type == 1.2)
    sprite_index = spr_battle_blt_gear;
if (type >= 1.0 && type < 2)
{
    image_alpha = 0;
    dmg = 1;
    outside_box = 1;
    target_xscale = ((global.visualeff == true) ? 1 : 2);
	target_yscale = ((global.visualeff == true) ? 3 : 2);
	scale_x_vel = 0;
	scale_y_vel = 0;
	spring_force = 0.15;
	damping = 0.85;
	angmult = (choose(-1, 1) * global.visualeff);
	speedadd = random_range(0.01, 0.03);
    if (type == 1.1) || (type == 1.2)
        speedadd *= 0.75;
	audio_play(snd_impactBubble, false, VOLUME_SOUND,,,, (1.25 + random_range(-0.1, 0.1) - (0.5 * (type == 1.1))));
}
// Armsguy
if (type == 2.0)
{
	depth += 2;
	gravity_direction = 270;
	sprite_index = spr_battle_blt_drop;
	image_xscale = 1;
	image_yscale = 1;
	image_alpha = 0.5;
	gravity = 0.035;
	if (x < 320)
		hspeed = random_range(0, 1);
	else 
		hspeed = random_range(0, -1);
	var _toheart = choose(0, 1);
	if (_toheart == 1)
		direction = point_direction(x, y, obj_battle_heart.x, obj_battle_heart.y);
}
if (type == 2.1)
{
	sprite_index = spr_battle_blt_slime;
	image_xscale = 1;
	image_yscale = 1;
	gravity_direction = 270;
	gravity = 0.05;
	targetx = obj_battle_heart.x;
	basegrav = gravity;
    xscl = image_xscale;
    yscl = image_yscale;
}
if (type == 2.2)
{
	depth += 1;
	image_alpha = 0;
	sprite_index = spr_singlepixel;
	image_yscale = -2;
	outside_box = true;
	can_damage = false;
	destroy_on_impact = false;
	assist_can_destroy = false;
	touching = undefined;
	touching_length = 0;
	touched = ds_list_create();
	for (var i = 0; i < instance_number(obj_battle_blt); i++)
	{
		var _blt = instance_find(obj_battle_blt, i);
		if (_blt.type == 2.2 && _blt != id)
		{
			destroy(id);
			break;
		}
	}
	liquidindex = 0;
}
// Trashguy
if (type == 3.0)
{
	hspeed = random_range(-0.5, 0.5);
	if (myself == 0 && controller.enemy_obj[1] != -1)
		hspeed = random_range(0.5, 1.75);
	//if (myself == 1 && controller.enemy_obj[2] == -1)
	//	hspeed = random_range(-1.5, -0.5);
	//if (myself == 0 && controller.enemy_obj[2] != -1)
		//	hspeed = random_range(1, 2);
	//if (myself == 2 && controller.enemy_obj[1] != -1)
	//	hspeed = random_range(-1, -2);
		
	vspeed = random_range(-3, -4);
	gravity = 0.075;
	gravity_direction = 270;
	
	image_angle = random(360);
	image_index = irandom(4);
	image_alpha = 0;
	image_xscale = 0;
	image_yscale = 0;
	sprite_index = spr_battle_blt_trash;
	
	scale_amt = 0.25;
	alpha_amt = 0.10;
	angle_amt = irandom_range(-1, 1);
	
	outside_box = 1;
}
if (type == 3.1)
{
	x = (controller.box_x - (controller.box_w / 2) - controller.box_borderw);
	y = controller.box_y;
	//depth = controller.battle_depth[1];
	image_alpha = 0.25;
	image_xscale = 2;
	if (myside == 1)
		image_xscale = -2;
	image_yscale = 2;
	sprite_index = spr_battle_blt_trashguytop;
	
	mystage = 0;
	mydelay = 0;
	mytimer = 0;
	myspeed = 5;
	targetx = (controller.box_x - (controller.box_w / 2) - 30);
	can_damage = 0;
	outside_box = 1;
	destroy_on_impact = 0;
	assist_can_destroy = false;
    gravity_direction = 0;
	if (myside == 1)
	{
		x = (controller.box_x + (controller.box_w / 2) + controller.box_borderw);
		targetx = (controller.box_x + (controller.box_w / 2) + 30);
		myspeed = -5;
        gravity_direction = 180;
	}	
}
// Flitcher
if (type >= 4.0 && type <= 4.2)
{	
	sprite_index = choose(spr_battle_blt_eye1, spr_battle_blt_eye1, spr_battle_blt_eye2);
	image_xscale = 1;
	image_yscale = 1;
	siner = 0;
	mult = 1;
	if (type == 4) || (type == 4.1)
	{
		if (type == 4)
			vspeed = 1.5;
		else
			hspeed = -1.5;
	}
	if (sprite_index == spr_battle_blt_eye2)
	{
		mult = 0.5;
		if (type == 4)
			vspeed = 0.75;
		else if (type == 4.1)
			hspeed = -0.75;
	}
	if (type == 4.2)
		dmg += 1;
}
// Eyecrush (UNUSED)
if (type == 5.0)
{
	image_xscale = 1;
	image_yscale = 1;
	image_speed = 1;
	
	var _spd = 1;
	sprite_index = unused_spr_battle_blt_tinycrush_h;
	hspeed = _spd;
	if (side == RIGHT)
		hspeed = -_spd;
	if (side == UP) || (side == DOWN)
	{
		sprite_index = unused_spr_battle_blt_tinycrush_v;
		vspeed = _spd;
		hspeed = 0;
		if (side == DOWN)
			vspeed = -_spd;
	}
}
if (type == 5.1)
{
	sprite_index = unused_spr_battle_blt_eye;
	if (x < controller.box_x)
		image_xscale *= -1;
	image_alpha = 0;
	outside_box = 1;
	delay = irandom_range(15, 80);
}
if (type == 5.15)
{
	sprite_index = unused_spr_battle_blt_eyelaser;
	image_angle = point_direction(x, y, obj_battle_heart.x, obj_battle_heart.y);
	image_speed = 1;
	direction = image_angle;
	depth -= 1;
	speed = 4;
	outside_box = 1;
}
// Broken Clock
if (type == 6.0)
{
	speed = 1;
    image_speed = 1;
	direction = point_direction(x, y, obj_battle_heart.x, obj_battle_heart.y);
	image_angle = (direction + 90);
	image_xscale = 1;
	image_yscale = 1;
	sprite_index = spr_battle_blt_shock;
	dmg += 1;
	outside_box = 1;
	audio_play(snd_launchShock, 0, VOLUME_SOUND);
}
if (type == 6.1)
{
	dmg += 1;
	can_damage = 0;
	outside_box = 1;
	depth = controller.battle_depth[2];
	image_alpha = 0;
	image_index = irandom(2);
	image_angle = irandom(360);
	sprite_index = spr_battle_blt_brick;
	vspeed = -choose(3, 5);
	gravity = 0.1;
	if (controller.enemy_obj[myself].negotiate >= 2)
	{
		vspeed *= 0.875;
		gravity *= 0.75;
	}
	//if (controller.enemy_obj[myself].insultTurns > 0)
	//{
	//	vspeed *= 0.875;
	//	gravity *= 0.75;
	//}
	if (x < controller.box_x)
		hspeed = irandom_range(0, 1);
	else
		hspeed = irandom_range(0, -1);
	playsnd = 1;
	angleamt = choose(1, -1);
	audio_play(snd_launch, 0, VOLUME_SOUND);
	pospos = 0;
	for (var i = 0; i < 1000; i++)
	{
		xpos[i] = 0;
		ypos[i] = 0;
		depthpos[i] = 0;
		anglepos[i] = 0;
		alphapos[i] = 0;
	}
	xpos[0] = x;
	ypos[0] = y;
	depthpos[0] = depth;
	anglepos[0] = image_angle;
	alphapos[0] = image_alpha;
	reverse = 0;
	reverse_delay = 45;
	if (controller.battle_round > 1)
		reverse_delay = 30;
}
if (type == 6.15)
{
    depth += 1;
	sprite_index = spr_battle_blt_brock_video;
	image_alpha = 0.5;
    image_blend = global.c_gray;
	can_damage = 0;
	outside_box = 1;
	destroy_on_impact = 0;
	assist_can_destroy = false;
	
	LASTINDEXaaa = 0;
}
if (type == 6.3)
{	
	sprite_index = spr_enemy_brock_body;
	image_alpha = 0;
	image_blend = global.c_red;
	dmg += 2;
	outside_box = 1;
	destroy_on_impact = 0;
	assist_can_destroy = false;
	
	bx = controller.box_x;
	by = controller.box_y;
	bw = controller.box_w;
	bh = controller.box_h;
	
	sw = sprite_width;
	sh = sprite_height;
	
	xx[0] = round(bx - (bw / 2) + (sw / 2)); // left
	xx[1] = round(bx + (bw / 2) - (sw / 2) + 1); // right
	
	yy[0] = round(by - (bh / 2) + (sh / 2)); // top
	yy[1] = round(by + (bh / 2) - (sh / 2) + 1); // bottom
	
	xpos = irandom(1);
	ypos = 0;
	dir = 0;
	stage = 1;
	touchytouchy = false;
	
	x = xx[xpos];
	y = yy[ypos];
	nextx = x;
	nexty = y;
	nextangle = image_angle;
}
if (type == 6.20)
{
	sprite_index = spr_battle_blt_clockcenter;
	image_xscale = 1;
	image_yscale = 1;
	destroy_on_impact = 0;
	assist_can_destroy = false;
	outside_box = 1;
	dmg += 2;
}
if (type >= 6.21 && type <= 6.23)
{
	sprite_index = spr_battle_blt_clockline;
	image_xscale = 1.2;
	image_yscale = 12;
	if (type == 6.22) || (type == 6.23)
	{
		image_xscale = 1.4;
		image_yscale = 6;
		if (type == 6.23)
			image_yscale = 5;
	}
	destroy_on_impact = 0;
	outside_box = 1;
	dmg += 1;
}
if (type == 6.24)
{
	sprite_index = spr_battle_blt_lightningpixel;
	image_yscale = 200;
	image_xscale = 1;
	image_angle = (point_direction(x, y, targetx, targety) + 90);
	image_blend = c_white;
	if (global.visualeff == true)
		image_speed = 1;
	alarm[1] = 7;
	fadeout = 0;
	dmg += 2;
	outside_box = 1;
	destroy_on_impact = 0;
	audio_play(snd_explosionLightning, 0, VOLUME_SOUND, , , , 0.75);
	shakescreen(4, 4);
}
if (type >= 6 && type < 7)
	dmg -= clamp(controller.enemy_obj[myself].negotiate, 0, 1);
// Rhonhey (MEE6's Encounter)
if (type == 13)
{
	sprite_index = spr_battle_blt_rhonhey_ball;
	image_xscale = 1;
	image_yscale = image_xscale;
	image_alpha = 0;
	dmg -= 1;
	outside_box = true;
	destroy_on_impact = false;
}
// Toilet
if (type == 2000)
{
	delay = 60;
	outside_box = 1;
	destroy_on_impact = 0;
	
	sprite_index = unused_spr_battle_blt_mysteriousball;
	image_xscale = 1;
	image_yscale = 1;
	image_alpha = 0;
	image_index = irandom(1);
	
	targetx = choose((room_width / 4) - irandom(60), (room_width / 1.5) + irandom(60));
	targety = irandom_range(80, ((room_height / 2) - 40));
	movetopoint(targetx, targety, 60, id);
	//direction = point_direction(x, y, targetx, targety);
	//speed = 2;
}











