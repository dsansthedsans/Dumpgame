function chara_facing(_direction)
{
	global.chara_facing = argument0;
}
function chara_change(_run, _move, _interact, _cutscene, _open_menu, _pause_game, _camera_move)
{
	if (argument0 != -1)
		global.chara_run = argument0;
	if (argument1 != -1)
		global.chara_move = argument1;
	if (argument2 != -1)
		global.chara_interact = argument2;
	if (argument3 != -1)
		global.chara_cutscene = argument3;
	if (argument4 != -1)
		global.chara_open_menu = argument4;
	if (argument5 != -1)
		global.chara_pause_game = argument5;
	if (argument6 != -1)
		global.chara_camera_move = argument6;
	debug("--- chara_change (run: " + string(global.chara_run) + " | move: " + string(global.chara_move) + " | interact: " + string(global.chara_interact) + " | cutscene: " + string(global.chara_cutscene) + " | open_menu: " + string(global.chara_open_menu) + " | pause_game: " + string(global.chara_pause_game) + " | camera_move: " + string(global.chara_camera_move) + ")");
}
function chara_stop()
{
	if (instance_exists(obj_chara) == 1)
	{
		with (obj_chara)
		{
			image_speed = 0;
			image_index = 0;
			afktime = 0;
			moving = 0;
		}
	}
}
function chara_stats()
{
	var _oldlvl = global.chara_lvl;
	if (global.chara_exp < 10)
	{
	    global.chara_lvl = 1;
		global.chara_nextexp = 10;
	}
	if (global.chara_exp >= 10)
	{
	    global.chara_lvl = 2;
		global.chara_nextexp = 30;
	}
	if (global.chara_exp >= 30)
	{
	    global.chara_lvl = 3;
		global.chara_nextexp = 70;
	}
	if (global.chara_exp >= 70)
	{
	    global.chara_lvl = 4;
		global.chara_nextexp = 120;
	}
	if (global.chara_exp >= 120)
	{
	    global.chara_lvl = 5;
		global.chara_nextexp = 200;
	}
	if (global.chara_exp >= 200)
	{
	    global.chara_lvl = 6;
		global.chara_nextexp = 300;
	}
	if (global.chara_exp >= 300)
	{
	    global.chara_lvl = 7;
		global.chara_nextexp = 500;
	}
	if (global.chara_exp >= 500)
	{
	    global.chara_lvl = 8;
		global.chara_nextexp = 800;
	}
	if (global.chara_exp >= 800)
	{
	    global.chara_lvl = 9;
		global.chara_nextexp = 1200;
	}
	if (global.chara_exp >= 1200)
	{
	    global.chara_lvl = 10;
		global.chara_nextexp = 1700;
	}
	if (global.chara_exp >= 1700)
	{
	    global.chara_lvl = 11;
		global.chara_nextexp = 2500;
	}
	if (global.chara_exp >= 2500)
	{
	    global.chara_lvl = 12;
		global.chara_nextexp = 3500;
	}
	if (global.chara_exp >= 3500)
	{
	    global.chara_lvl = 13;
		global.chara_nextexp = 5000;
	}
	if (global.chara_exp >= 5000)
	{
	    global.chara_lvl = 14;
		global.chara_nextexp = 7000;
	}
	if (global.chara_exp >= 7000)
	{
	    global.chara_lvl = 15;
		global.chara_nextexp = 10000;
	}
	if (global.chara_exp >= 10000)
	{
	    global.chara_lvl = 16;
		global.chara_nextexp = 15000;
	}
	if (global.chara_exp >= 15000)
	{
	    global.chara_lvl = 17;
		global.chara_nextexp = 25000;
	}
	if (global.chara_exp >= 25000)
	{
		global.chara_lvl = 18;
		global.chara_nextexp = 50000;
	}
	if (global.chara_exp >= 50000)
	{
	    global.chara_lvl = 19;
		global.chara_nextexp = 99999;
	}
	if (global.chara_exp >= 99999)
	{
	    global.chara_lvl = 20;
	    global.chara_exp = 99999;
		global.chara_nextexp = 99999;
	}
	if (global.chara_lvl != _oldlvl)
	    audio_play(snd_jingleLevel, false, VOLUME_SOUND);
	global.chara_atk = (8 + (global.chara_lvl * 2));
	global.chara_def = (9 + ceil((global.chara_lvl / 4)));
	global.chara_maxhp = (16 + (4 * global.chara_lvl));
	if (global.chara_lvl == 20)
	{
		global.chara_atk = 109;
	    global.chara_def = 109;
	    global.chara_maxhp = 99;
	}
	if (string_upper(global.chara_name) == "FRISK")
		global.chara_maxhp = 99;
	if (global.item_choco_attackTurns > 0)
		global.chara_atk *= 2;
	var _weapon = global.chara_weapon;
	global.chara_wname = text_get("item_name_none");
	global.chara_wstrength = item_value(_weapon);
	if (_weapon != -1)
		global.chara_wname = item_name(_weapon, "");
	var _armor = global.chara_armor;
	global.chara_aname = text_get("item_name_none");
	global.chara_astrength = item_value(_armor);
	if (_armor != -1)
		global.chara_aname = item_name(_armor, "");
}
function chara_inwhat()
{
	global.ingame = 0;
	global.inmenu = 0;
	global.inintro = 0;
	global.inbattle = 0;
	global.ingameover = 0;
	if (array_get_index(global.room_order, room) > array_get_index(global.room_order, room_over) && array_get_index(global.room_order, room) < array_get_index(global.room_order, room_cat))
		global.ingame = 1;
	else if (room == room_menu)
		global.inmenu = 1;
	else if (room == room_story)
		global.inintro = 1;
	else if (room == room_battle)
		global.inbattle = 1;
	else if (room == room_over)
		global.ingameover = 1;
}
function chara_room()
{
	xx = -1;
	yy = -1;
	rm = -1;
	thisblock = 0;
	if (place_meeting(x, y, obj_room_next) == 1)
		thisblock = obj_room_next;
	if (place_meeting(x, y, obj_room_back) == 1)
		thisblock = obj_room_back;
	if (place_meeting(x, y, obj_room_other_A) == 1)
		thisblock = obj_room_other_A;
	if (place_meeting(x, y, obj_room_other_B) == 1)
		thisblock = obj_room_other_B;
	if (thisblock == obj_room_next)
	{
		rm = room_next(room);
		if (room == room_corridors_3_5)
		{
			xx = 460;
			yy = 310;
		}
		if (room == room_corridors_5)
			rm = room_corridors_6;
		if (room == room_corridors_7) || (room == room_corridors_11)
		{
			xx = 20;
			yy = 360;
		}
		if (room == room_corridors_9 && global.flag[31] == 1 && global.flag[48] == 1)
			global.flag[46] = 1;
		if (room == room_corridors_10)
		{
			xx = 20;
			yy = 140;
		}
        if (room == room_corridors_11)
            rm = room_corridors_13;
        if (room == room_corridors_11_trollStairs)
            global.flag[2] = false;
		if (room == room_corridors_14)
		{
			xx = 480;
			yy = 430;
		}
		if (room == room_corridors_17)
		{
			xx = 160;
			yy = 290;
		}
		if (room == room_corridors_18)
			rm = room_cat;
		if (room == room_cave_2)
		{
			xx = 160;
			yy = 470;
		}
	}
	if (thisblock == obj_room_back)
	{
		rm = room_previous(room);
		if (room == room_corridors_6)
			rm = room_corridors_5;
		if (room == room_corridors_1_5) || (room == room_corridors_2) || (room == room_corridors_3) || (room == room_corridors_3_5) || (room == room_corridors_4) || (room == room_corridors_5) || (room == room_corridors_6) || (room == room_corridors_9) || (room == room_corridors_10) || (room == room_corridors_11) || (room == room_corridors_14) || (room == room_corridors_17) || (room == room_corridors_18)
		{
			xx = 160;
			yy = 100;
			if (room == room_corridors_1_5) || (room == room_corridors_3_5) || (room == room_corridors_9) || (room == room_corridors_14) || (room == room_corridors_17) || (room == room_corridors_18)
				yy += 20;
			if (room == room_corridors_5)
			{
				xx = 700;
			}
			if (room == room_corridors_9 && global.flag[31] == 1 && global.flag[48] == 1)
				global.flag[46] = 1;
			if (room == room_corridors_18)
				xx = 480;
		}
		if (room == room_corridors_5_A) || (room == room_corridors_5_B) || (room == room_corridors_7) || (room == room_corridors_11)
		{
			if (room == room_corridors_5_A) || (room == room_corridors_5_B)
				rm = room_corridors_5;	
			xx = 300;
			if (room == room_corridors_5_A)
				xx = 20;
			yy = 140;
		}
		if (room == room_corridors_8)
		{
			xx = 820;
			yy = 140;
		}
        if (room == room_corridors_11_trollStairs)
            global.flag[2] = true;
		if (room == room_corridors_13)
		{
			xx = 980;
			yy = 140;
            rm = room_corridors_11;
		}
		if (room == unused_room_corridors_16_A) || (room == unused_room_corridors_16_B)
		{
			xx = 20;
			yy = 220;
			if (room == unused_room_corridors_16_B)
				xx = 340;
		}
		if (room == room_cave_2)
		{
			xx = 300;
			yy = 140;
		}
		if (room == room_cave_3)
		{
			xx = 180;
			yy = 40;
		}
	}
	if (thisblock == obj_room_other_A)
	{
		if (room == room_corridors_5)
			rm = room_corridors_5_A;
	}
	if (thisblock == obj_room_other_B)
	{
		if (room == room_corridors_5)
			rm = room_corridors_5_B;
	}
	
	room_go(rm, xx, yy);
}
function chara_world()
{
	var _world = WORLD_CORRIDORS;
    if (room == room_subcorridors_1)
        _world = WORLD_SUBCORRIDORS;
	if (array_get_index(global.room_order, room) >= array_get_index(global.room_order, room_cave_1) && array_get_index(global.room_order, room) <= array_get_index(global.room_order, room_cave_3))
		_world = WORLD_CAVERNS;
	return _world;
}
function chara_world_name(_world)
{
	switch (_world)
	{
		case WORLD_CORRIDORS:
		return text_get("world_corridors");
		break;
        case WORLD_SUBCORRIDORS:
		return text_get("world_subcorridors");
		break;
		case WORLD_CAVERNS:
		return text_get("world_cave");
		break;
	}
}
function chara_murder(_returnOnly = true)
{
	var _murder = 0;
	if (_murder == 0 && global.world_curpopulation[WORLD_CORRIDORS] <= (global.world_maxpopulation[WORLD_CORRIDORS] / 2))
		_murder = 1;
	if (_murder == 1 && global.world_curpopulation[WORLD_CORRIDORS] <= 0 && global.flag[22] == true)
	{
		_murder = 2;
		if (_returnOnly == false)
		{
			if (global.flag[40] == false && global.chara_move == true)
			{
				global.flag[40] = 0.5;
				audio_play(snd_jingleOminous, false, VOLUME_SOUND);
			}
			else if (global.flag[40] == 0.5 && audio_playing(snd_jingleOminous) == false)
                global.flag[40] = true;
		}
	}
	if (_murder == 2 && global.flag[39] == true)
	{
		_murder = 3;
		if (global.flag[38] == false)
			_murder = 1;
		if (_returnOnly == false)
		{
			if (global.flag[42] == false && global.chara_move == true)
			{
				if (audio_playing(snd_jingleOminous) == true)
					audio_stop(snd_jingleOminous);
				audio_play(((global.flag[38] == true) ? snd_jingleOminous : snd_jingleLuminous), false, VOLUME_SOUND);
				global.flag[42] = 0.5;
			}
			else if (global.flag[42] == 0.5 && audio_playing(snd_jingleOminous) == false && audio_playing(snd_jingleLuminous) == false)
				global.flag[42] = true;
		}
	}
	return _murder;
}
function chara_hp(_amt)
{
	global.chara_curhp += _amt;
	global.chara_curhp = clamp(global.chara_curhp, 0, global.chara_maxhp);
	audio_play(snd_jingleHeal, 0, VOLUME_SOUND);
    if (exists(obj_battle_controller) == true)
        obj_battle_controller.guicolmerge_chara = 1 * global.visualeff;
}
function chara_stepping()
{
	stepplay = 0;
	if (global.world_curpopulation[chara_world()] <= 0 && global.flag[40] != true) || (chara_murder() >= 2)
	|| (room == room_corridors_1_5)
	|| (room == room_corridors_2)
	|| (room == room_corridors_11 && global.flag[39] == true && global.flag[41] == false)
	|| (room == room_corridors_14 && global.flag[50] > 0 && global.flag[50] < 1 && chara_murder() < 1)
	|| (room == unused_room_corridors_16_B)
	|| (room == room_corridors_18)
	|| (array_get_index(global.room_order, room) >= array_get_index(global.room_order, room_cave_1))
	|| (object_index == obj_chara && inwater == 1)
    {
        if (room != room_corridors_11_trollStairs)
            stepplay = 1;
    }
}
function chara_sitting()
{
    return (chara_murder() < 1 && room != room_corridors_1_5 && room != room_corridors_11_trollStairs && room != room_corridors_11_trollElevator && chara_world() != WORLD_SUBCORRIDORS && room != room_corridors_18)
}
function chara_damage()
{
	if (other.can_damage == 1)
	{
		var _dmg = clamp((other.dmg - floor((global.chara_def + global.chara_astrength - 10) / 2)), 1, global.chara_maxhp);
		if (global.chara_armor == ITEM_BOWL && irandom_range(1, 7) == 7)
			_dmg = 0;
		if (_dmg > 0)
		{
			audio_play(snd_impactHurt, 0, VOLUME_SOUND);
			shakescreen(2, 2);
            if (exists(obj_chara) == true)
                obj_chara.hp_colmerge = 1;
            if (exists(obj_battle_controller) == true)
                obj_battle_controller.guicolmerge_chara = 1 * global.visualeff;
		}
		else
			audio_play(snd_impactPan, 0, VOLUME_SOUND);
		global.chara_curhp = clamp((global.chara_curhp - _dmg), 0, global.chara_maxhp);
        if (global.chara_curhp > 0)
		{
			image_speed = (0.4 * global.visualeff);
			image_index = 1;
			invtime = chara_invtime();
		}
		else
		{
			persistent = true;
			room_goto(room_over);
		}
	}
	if (other.destroy_on_impact == 1)
		destroy(other);
}
function chara_invtime()
{
	var _invtime = 60;
	if (global.chara_armor == ITEM_PACE)
		_invtime *= 1.5;
	return _invtime;
}