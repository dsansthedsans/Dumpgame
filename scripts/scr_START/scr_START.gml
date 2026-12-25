function START_GAME()
{	
	global.c_dump = #32FF62;
	global.c_dumpDark = #12664E;
    global.c_dumpalt = #27CC84;
	global.c_red = merge_color(c_red, c_white, 0.125); // "ATTACK"; negative status
	global.c_blue = merge_color(c_blue, c_white, 0.25); // "DEFENSE"
    global.c_yellow = #FFF34B; // "HP"; "MERCY"; "Admin Realm"; "[Check]"; "[Battle Together]"; "Cheap Candy"
    global.c_orange = #F29948; // "new member"
	global.c_orangeDark = #D86440;
	global.c_gray = #748CAB; // unavailable option; "Corridors"
    global.c_pink = c_fuchsia;
	global.c_mention[0] = #5865F2;
	global.c_mention[1] = #A8BAFE;
    global.c_m6 = #4986B7;
    global.c_m6Dark = #32507F;
    global.c_m6Darker = merge_color(global.c_m6Dark, c_black, 0.35);
	randomize();
	display_set_gui_maximise(2, 2);
	load_time = 1;
	global.game_version = "v0.6.0";
	global.game_directory = $"{working_directory}{global.game_version}\\";
	if (directory_exists(global.game_directory) == false)
		directory_create(global.game_directory);
	global.game_startroom[0] = room_menu;
	global.game_startroom[1] = room_corridors_1 //room_intro;
	global.ACHIEVEMENT_ENABLED = false;
	global.CHARAFRISK_ENABLED = false;
    global.CHARAGENOSLIME_ENABLED = true;
	textdata();
	start_maininfo();
	start_music();
	start_writer();
	start_settings();
	start_achievements();
	global.fnt_mars = font_add_sprite_ext(spr_fnt_mars, "ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789.!:$/%#", false, 0);
	global.fnt_dmg = font_add_sprite_ext(spr_fnt_dmg, "BCEIKLMOQRSU 0123456789%+-", 1, 0);
	global.fnt_dotum = font_add_sprite_ext(spr_fnt_dotum, "aáâãbcçdeéêfghiíjklmnoóôpqrstuúvwxyzAÁÂÃBCÇDEÉÊFGHIÍJKLMNOÓÔPQRSTUÚVWXYZ0123456789!?.,'\":()[]&$#*- @", 0, 0);
	global.fnt_comic = font_add_sprite_ext(spr_fnt_comic, "wZ]`aM.z<*L-STs:\";ç5!9yVhpD0K&Wxm[X7cfl>(éFH49ãIájB8´}6v1oR|NCk^gO{wG2n#E%q=íu?t@~UAYQ/_de3,Jb'\\)r+Pi$ê óô", 0, 1);
	global.fnt_impact = font_add_sprite_ext(spr_fnt_impact, "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz *.,\"?!'", true, 0);
    global.indebug = 0;
	global.inrecording = false;
	global.debug_hud = false;
	global.room_order = [room_start, room_menu, room_story, room_battle, room_over, room_corridors_1, room_corridors_1_5, room_corridors_2, room_corridors_3, room_corridors_3_5, room_corridors_4, room_corridors_5, room_corridors_5_A, room_corridors_5_B, room_corridors_6, room_corridors_7, room_corridors_8, room_corridors_9, room_corridors_10, room_corridors_11, room_corridors_11_trollStairs, room_corridors_11_trollElevator, room_subcorridors_1, room_corridors_13, room_corridors_14, room_corridors_17, room_corridors_18, room_cave_1, room_cave_2, room_cave_3, room_cat];
	for (var i = 0; i < 10; i++)
		global.notification[i] = 0;
}
function start_maininfo()
{
	start_chara();
	start_party();
	start_item();
	start_flags();
	global.flagtemp_bossSkip = false;
	start_worlds();
	global.savefile_selected = -1;
	/*for (var s = 0; s < 3; s++)
	{
		if (file_exists($"{global.game_directory}savefile{s}.txt") == false && global.game_version == "v0.5.1")
		{
			var _otherdirectory = $"{working_directory}v0.5.0\\";
			if (directory_exists(_otherdirectory) == true)
			{
				var _file_name = $"{_otherdirectory}savefile{s}.txt";
				if (file_exists(_file_name) == true)
					file_copy(_file_name, $"{global.game_directory}savefile{s}.txt");
			}
		}
	}*/
}
function start_chara()
{
	// informações que tem que salvar
	global.chara_name = "";
	global.chara_money = 0;
	global.chara_lvl = 1;
	global.chara_exp = 0;
	global.chara_spares = 0;
	global.chara_kills = 0;
	global.chara_heals = 0;
	global.chara_deaths = 0;
	global.chara_weapon = ITEM_STICK;
	global.chara_armor = ITEM_BANDAGE;
	global.chara_room = 0;
	global.chara_stopwatch = { time : [0, 0, 0, 0] }
	// informações que não tem que salvar
	global.chara_maxhp = 20;
	global.chara_curhp = 20;
	global.chara_nextexp = 0;
	global.chara_atk = 0;
	global.chara_def = 0;
	global.chara_wname = "";
	global.chara_aname = "";
	global.chara_wstrength = 0;
	global.chara_astrength = 0;
	// informações de suporte
	#macro LEFT 0
	#macro RIGHT 1
	#macro UP 2
	#macro DOWN 3
	#macro SIT 4
	#macro FALLEN 5
	global.chara_facing = DOWN;
	global.chara_runtime = 0;
	global.chara_run = 1;
	global.chara_move = 1;
	global.chara_interact = 1;
	global.chara_cutscene = 0;
	global.chara_open_menu = 1;
	global.chara_pause_game = 1;
	global.chara_camera_move = 1;
	global.chara_steps = 0;
	global.chara_encounter = 0;
	global.battle_nextgroup = 0;
	global.chara_lastx = 0;
	global.chara_lasty = 0;
	global.chara_lastroom = 0;
}
function start_item()
{
	#macro ITEM_STICK 0
	#macro ITEM_BANDAGE 1
	#macro ITEM_BRICK 2
	#macro ITEM_CANDY 3
	#macro ITEM_BOWL 4
	#macro ITEM_TRIDENT 5
	#macro ITEM_CHOCO 6
	#macro ITEM_PACE 7
	#macro ITEM_BRICK2 8
	#macro ITEM_TYPE_CONSUMABLE 1
	#macro ITEM_TYPE_WEAPON 2
	#macro ITEM_TYPE_ARMOR 3
	#macro ITEM_TYPE_NONE 4
	global.item_length = 6;
	global.item_last = (global.item_length - 1);
	for (var i = 0; i < global.item_length; i++)
		global.item[i] = -1;
	global.item_choco_attackTurns = 0;
	global.itemDropped_lengthMax = 99;
	for (var i = 0; i < global.itemDropped_lengthMax; i++)
		global.itemDropped[i] = {};
}
function start_flags()
{
	global.flag[0] = 0; // finished getting up event
	global.flag[1] = 0; // finished first MEE6's event
	global.flag[2] = 0; // has MEE6 as side character
	global.flag[3] = 0; // 1 == said yes to mee6; 2 == said no to mee6
	global.flag[4] = 0; // finished MEE6's pre-dummy event
	global.flag[5] = 0; // KILLED DUMMY !!!!!!!!!!!!!
	global.flag[6] = 0; // started Dummy's battle
	global.flag[7] = 0; // finished MEE6's post-dummy event
	global.flag[8] = 0; // finished MEE6's pre-CAPTCHA.1 event
	global.flag[9] = ""; // CAPTCHA.1 - puzzle 1 - word
	global.flag[10] = -1; // CAPTCHA.1 - puzzle 1 - way
	global.flag[11] = 0; // completed CAPTCHA.1 - puzzle 1
	global.flag[12] = ""; // CAPTCHA.1 - puzzle 2 - word
	global.flag[13] = -1; // CAPTCHA.1 - puzzle 2 - way
	global.flag[14] = 0; // completed CAPTCHA.1 - puzzle 2
	global.flag[15] = 0; // completed CAPTCHA.1
	global.flag[16] = 0; // finished MEE6's post-CAPTCHA.1 event
	global.flag[17] = 0; //
    global.flag[18] = 0; // entered in a encounter battle
	global.flag[19] = 3; // amount of candy in the candy bowl (room_corridors_6)
	global.flag[20] = 0; // took the candy bowl
	global.flag[21] = 0; // interacted with candy bowl
	global.flag[22] = 0; // got Corridors' "but nobody came"
	global.flag[23] = 0; // ROOM CORRIDORS 17 ARMSGUY FISHING IDIOT
	global.flag[24] = 0; // talked with Armsguy in room_corridors_8
	global.flag[25] = 60; // CAPTCHA STAGE 2: first moveable x position
	global.flag[26] = 720; // CAPTCHA STAGE 2: first moveable y position
	global.flag[27] = 140; // CAPTCHA STAGE 2: second moveable x position
	global.flag[28] = 540; // CAPTCHA STAGE 2: second moveable y position
	global.flag[29] = 140; // CAPTCHA STAGE 2: third moveable x position
	global.flag[30] = 360; // CAPTCHA STAGE 2: third moveable y position
	global.flag[31] = 0; // completed first puzzle in CAPTCHA.2
	global.flag[32] = 0; // completed second puzzle in CAPTCHA.2
	global.flag[33] = 0; // completed third puzzle in CAPTCHA.2
	global.flag[34] = 0; // completed CAPTCHA.2
	global.flag[35] = 0; // finished MEE6's pre-CAPTCHA.2 event
	global.flag[36] = 0; // took chocolate from CAPTCHA's STAGE 2 reward
	global.flag[37] = 0; // started Broken Clock's event
	global.flag[38] = 0; // killed Broken Clock
	global.flag[39] = 0; // finished Broken Clock's event
	global.flag[40] = 0; // got Corridors' "but nobody came" (PLAYED OMINOUS JINGLE SOUND)
	global.flag[41] = 0; // left room_corridors_12 after Broken Clock's battle
	global.flag[42] = 0; // finished Broken Clock's event (PLAYED OMINOUS/LUMINOUS JINGLE SOUND)
	global.flag[43] = 0; // ARMSGUY lifting unused_room_corridors_17
	global.flag[44] = 0; // FLITCHER unused_room_corridors_17 WEIRD VERY WEIRD
	global.flag[45] = 0; // talked to armsguy before CAPTCHA 2
	global.flag[46] = 0; // left room_corridors_9 after talking to trashguy
	global.flag[47] = 0; // got reward from armsguy
	global.flag[48] = 0; // talked to trashguy
	global.flag[49] = 0; // talked to armsguy post-bc
	global.flag[50] = 0; // finished CAPTCHA 3 / CAPTCHA 3 PUZZLE 3
	global.flag[51] = 0; // FINISHED PUZZLE 1 CAPTCHA 3
	global.flag[52] = 0; // finished pre-CAPTCHA.3 event
	global.flag[53] = 0; // finished post-CAPTCHA.3 event
	global.flag[54] = 0; // FINISHED PUZZLE 2 CAPTCHA 3
	global.flag[55] = ""; // CAPTCHA.3 - puzzle 1 word
	global.flag[56] = -1; // CAPTCHA.3 - puzzle 1 way
	global.flag[57] = 0; // talked to the first exit armsguy
	global.flag[58] = 0; // talked to the fishing trashguy
	global.flag[59] = 0; // gabee's chase: saw first part of dialog
	global.flag[60] = 0; // started gabee's chase
	global.flag[61] = 0; // finished gabee's chase
	global.flag[62] = 0; // CHAPTER 2 CUTSCENE AAAAAAAAAA
	global.flag[63] = 0; // left room_cave_2
	global.flag[64] = 0; // tutorial - interagir
	global.flag[65] = 0; // tutorial - correr
	global.flag[66] = 0; // RHONHEY BATTLE MEE6 EVENT #0
	global.flag[67] = 0; // rules book smiley face amount
	global.flag[68] = 0; // TALKED ARMSGUY CAVE 3
	global.flag[69] = 0; // RHONHEY BATTLE MEE6 EVENT #1
	global.flag[70] = false; // talked to ROOM BORDER
	global.flag[71] = 0; // TALKED TO cellphone developer
	global.flag[72] = false; // MEE6 SHOULD STAY NEUTRAL because PLAYER SPARED BROKEN CLOCK or because PLAYER HAS BEEN AN IDIOT WITH MEE6 DURING EVENT DIALOG (e.g. Broken Clock's battle event, reCAPTCHA: Stage 3's event, Gabee's chase event)
	global.flag[73] = false; // failed CAPTCHA 3
	global.flag[74] = false; // MEE6 talked to player about taking Candy Bowl
    global.flag[75] = 0; // Carlinhos (genocide) is SMILING FRIENDS
    global.flag[76] = 0; // EVENT TROLLSTAIRS
    global.flag[77] = false; // TROLLSTAIRS SAW TROLLSMILE
    global.flag[78] = 0; // event trollelevator which floor plauyer is on (0 = corridors, 1 = subcorrirors)
    global.flag[79] = false; // event trollelevator ALREADY USED IT ONCE
	for (var i = 80; i <= 99; i++)
		global.flag[i] = undefined;
}
function start_music()
{
	global.music_length = 5;
	for (var i = 0; i < global.music_length; i++)
	{
		global.music[i] = -1;
		global.music_gain_volume[i] = 0;
		global.music_gain_time[i] = 0;
		global.music_gain_fadein[i] = 0;
		global.music_pitch[i] = 1;
		global.music_loop[i] = 1;
		global.music_fadeouttime[i] = 0.5;
		global.music_volumetype[i] = VOLUME_MUSIC;
		global.music_offset[i] = 0;
	}
	global.musicOther_id = -1;
}
function start_party()
{
	for (var i = 0; i < 3; i++)
	{
		global.party[i] = -1;
		global.party_facing[i] = -1;
	}	
}
function start_writer()
{
	global.writer = -1;
	global.writer_old = -1;
	global.writer_text = "";
	global.writer_enemy = -1;
	global.writer_infoArray = [];
}
function start_worlds()
{
	#macro WORLD_CORRIDORS 0
	global.world_curpopulation[WORLD_CORRIDORS] = 16;
	global.world_maxpopulation[WORLD_CORRIDORS] = 16;
	global.world_sparedpopulation[WORLD_CORRIDORS] = 0;
    #macro WORLD_SUBCORRIDORS 1
    global.world_curpopulation[WORLD_SUBCORRIDORS] = 0;
    global.world_maxpopulation[WORLD_SUBCORRIDORS] = 0;
    global.world_maxpopulation[WORLD_SUBCORRIDORS] = 0;
	#macro WORLD_CAVERNS 2
	global.world_curpopulation[WORLD_CAVERNS] = 8;
	global.world_maxpopulation[WORLD_CAVERNS] = 8;
	global.world_sparedpopulation[WORLD_CAVERNS] = 0;
}
function start_controls()
{
	global.keybind[00] = vk_left; // move left
	global.keybind[01] = vk_right; // move right
	global.keybind[02] = vk_up; // move up
	global.keybind[03] = vk_down; // move down
	global.keybind[04] = ord("Z"); // select
	global.keybind[05] = vk_enter; // select (alt)
	global.keybind[06] = ord("X"); // unselect
	global.keybind[07] = vk_shift;	// unselect (alt)
	global.keybind[08] = ord("X"); // run
	global.keybind[09] = vk_shift; // run (alt)
	global.keybind[10] = ord("C"); // in-game menu
	global.keybind[11] = vk_control; // in-game menu (alt)
	global.keybind[12] = vk_escape; // pause game
	global.keybind[13] = vk_f4; // fullscreen
}
function start_settings()
{
	global.lang = "enUS"; // enUS, ptBR
	global.fullscreen = 0;
	global.visualeff = 1;
	global.vsync = false;
	global.autorun = 0;
	global.showfps = 0;
	global.showsw = 0;
	global.hidenotif = 0;
	global.drpenabled = 1;
	global.fastmenu = 0;
	global.langChosen = false;
	#macro VOLUME_MASTER 0
	#macro VOLUME_MUSIC 1
	#macro VOLUME_SOUND 2
	global.volume[VOLUME_MASTER] = 0.5;
	global.volume[VOLUME_MUSIC] = 1;
	global.volume[VOLUME_SOUND] = 1;
	start_controls();
	if (file_exists($"{global.game_directory}settings.txt") == false && global.game_version == "v0.5.1")
	{
		var _otherdirectory = $"{working_directory}v0.5.0\\";
		if (directory_exists(_otherdirectory) == true)
		{
			var _file_name = $"{_otherdirectory}settings.txt";
			if (file_exists(_file_name) == true)
				file_copy(_file_name, $"{global.game_directory}settings.txt");
		}
	}
	if (file_exists($"{global.game_directory}settings.txt") == 0)
		settings_write();
	else
		settings_read();
    window_center();
    window_enable_borderless_fullscreen(true);
    display_reset(0, global.vsync);
}
function start_achievements()
{
	#macro ACHIEVEMENT_M6TOY		0
	#macro ACHIEVEMENT_SBHELMET		1
	#macro ACHIEVEMENT_MONSTNINJA	2
	#macro ACHIEVEMENT_MONSTGENO1	3
	#macro ACHIEVEMENT_BROCKWIN		4
	#macro ACHIEVEMENT_PUZZLEMASTER 5
	#macro ACHIEVEMENT_MONSTGENO2	6
	#macro ACHIEVEMENT_NOTREALONE	7
	#macro ACHIEVEMENT_REALONE		8
	#macro ACHIEVEMENT_RESTART		9
	global.achievement_total = 0;
	for (var i = 0; i < 99; i++)
	{
		var z = text_get("unused_achievement_name_" + string(i));
		if (z != undefined && z != "Salenis")
		{
			global.achievement[i] = 0;
			global.achievement_name[i] = z;
			global.achievement_desc[i] = text_get("unused_achievement_desc_" + string(i));
		}
		else
		{
			global.achievement_total = i;
			break;
		}	
	}
	if (global.ACHIEVEMENT_ENABLED == true)
	{
		if (file_exists($"{global.game_directory}achievements.txt") == 0)
			achievements_write();
		else
			achievements_read();
	}
}
function CHANGE_GAME()
{
	var _change = true;
	if (_change == true)
	{
		global.indebug = true;
		global.inrecording = false;
		global.chara_name = "CrazyCat";
		if (global.inrecording == true)
			global.chara_name = "Carlinhos";
		load_time = 1;
		var _rm = room_corridors_11_trollStairs;
		if (_rm != -1)
		{
			global.savefile_selected = 0;
			window_set_caption("Dumpgame");
			global.game_startroom[0] = _rm;
			var _lvl = 0;
			if (_rm == room_corridors_1) || (_rm == room_corridors_1_5) || (_rm == room_corridors_2)
				_lvl = 1;
			if (_rm == room_corridors_3) || (_rm == room_corridors_3_5)
				_lvl = 2;
			if (_rm == room_corridors_4) || (_rm == room_corridors_5)
				_lvl = 3;
			if (_rm == room_corridors_6)
				_lvl = 3.5;
			if (_rm == room_corridors_7) || (_rm == room_corridors_8) || (_rm == room_corridors_9)
				_lvl = 4;
			if (_rm == room_corridors_10)
				_lvl = 4.5;
			if (_rm == room_corridors_11)
				_lvl = 5;
			if (_rm == room_corridors_14) || (_rm == room_corridors_13)
				_lvl = 6;
			if (_rm == room_corridors_17) || (_rm == room_corridors_18) || (_rm == room_corridors_11_trollStairs)
				_lvl = 8;
            if (_rm == room_corridors_11_trollElevator)
                _lvl = 8.5;
			if (_rm == room_cave_1)
				_lvl = 9;
			if (_rm == room_cave_2) || (_rm == room_cave_3)
				_lvl = 10;
			if (_lvl >= 1)
			{
				global.flag[0] = true; // finished getting up event
				if (_rm >= room_corridors_2)
				{
					global.flag[64] = 1;
					global.flag[65] = 1;
					global.flag[66] = 2;
					global.flag[69] = 1;
				}
			}
			if (_lvl >= 2)
			{
				global.flag[1] = 1; // finished first MEE6's event
				global.flag[2] = 1; // has MEE6 as side character
				global.flag[3] = 1;
				var _idiot = false;
				if (_idiot == true)
				{
					global.flag[3] = 2;
					global.flag[72] = true;
				}
			}
			if (_lvl >= 3)
			{
				global.flag[4] = 1; // finished MEE6's pre-dummy event
				global.flag[6] = 1; // started Dummy's battle
				global.flag[7] = 1; // finished MEE6's post-dummy event
				global.achievement[ACHIEVEMENT_M6TOY] = 1;
				var _tookcandy = false;
				if (_tookcandy == true)
				{
					global.flag[19] = 0;
					global.flag[20] = true;
				}
			}
			if (_lvl >= 3.5)
			{
				global.flag[18] = 1; // entered in a encounter battle
				global.flag[8] = 1; // finished MEE6's pre-CAPTCHA.1 event
				global.flag[11] = 1; // completed CAPTCHA.1 - puzzle 1
				global.flag[14] = 1; // completed CAPTCHA.1 - puzzle 2
				global.flag[15] = 1; // completed CAPTCHA.1
				global.flag[16] = 1; // finished MEE6's post-CAPTCHA.1 event
			}
			if (_lvl >= 4)
			{
				global.flag[19] = 0; // amount of candy in the candy bowl (room_corridors_6)
				global.flag[20] = 1; // took the candy bowl
				global.flag[21] = 1; // interacted with candy bowl
				global.item[0] = ITEM_CANDY;
				global.item[1] = ITEM_CANDY;
				global.item[2] = ITEM_CANDY;
				global.item[3] = ITEM_BANDAGE;
				global.chara_armor = ITEM_BOWL;
				global.achievement[ACHIEVEMENT_SBHELMET] = 1;
			}
			if (_lvl >= 4.5)
			{
				global.flag[24] = 1; // talked with Armsguy in room_corridors_8
				global.flag[31] = 1; // completed first puzzle in CAPTCHA.2
				global.flag[32] = 1; // completed second puzzle in CAPTCHA.2
				global.flag[33] = 1; // completed third puzzle in CAPTCHA.2
				global.flag[34] = 1; // completed CAPTCHA.2
				global.flag[35] = 1; // finished MEE6's pre-CAPTCHA.2 event
				global.flag[45] = 1; // talked to armsguy before CAPTCHA 2
				global.flag[47] = 1; // got reward from armsguy
				global.flag[48] = 1; // talked to trashguy
				global.item[4] = ITEM_STICK;
				global.chara_weapon = ITEM_TRIDENT;
				global.achievement[ACHIEVEMENT_MONSTNINJA] = 1;
			}
			if (_lvl >= 5)
			{
				global.flag[36] = 1; // took chocolate from CAPTCHA's STAGE 2 reward	
				global.item[5] = ITEM_CHOCO;
			}	
			if (_lvl >= 6)
			{
				global.flag[37] = 1; // started Broken Clock's event
				global.flag[38] = false;
				if (global.flag[38] == false)
					global.flag[72] = true;
				global.flag[39] = 1; // finished Broken Clock's event
				global.flag[41] = 1; // left room_corridors_12 after Broken Clock's battle
				global.item[3] = ITEM_BOWL;
				global.chara_armor = ITEM_PACE;
				global.achievement[ACHIEVEMENT_BROCKWIN] = 1;
				global.flag[73] = true;
				var _skipuzzles = false;
				if (_skipuzzles == true)
				{
					global.flag[51] = true;
					global.flag[54] = true;
				}
			}
			if (_lvl >= 7)
			{
				global.flag[50] = 1; //
				global.flag[52] = 1; // finished pre-CAPTCHA.3 event
				global.flag[53] = 1; // finished post-CAPTCHA.3 event
				global.flag[54] = 1;
			
				global.achievement[ACHIEVEMENT_PUZZLEMASTER] = 1;
			}
			if (_lvl >= 8)
			{
				var _skipchase = 0;
				if (_skipchase == 1)
				{	
					global.flag[59] = 1; // gabee's chase: saw first part of dialog
					var _onlyfirst = 1;
					if (_onlyfirst == 0)
					{
						global.flag[2] = 0;
						global.flag[60] = 1; // started gabee's chase
						global.indebug = 1;
					}
				}
			}
            if (_lvl == 8.5)
            {
                global.flag[2] = false;
                global.flag[76] = 3;
            }
			if (_lvl >= 9)
			{
				global.flag[2] = 0;
				global.flag[59] = 1;
				global.flag[60] = 1;
				global.flag[61] = 1;
				global.flag[62] = 1;
			}
			if (_lvl >= 10)
			{
				global.flag[62] = 1;
				if (_rm == room_cave_2)
					global.flag[70] = true;
			}
		}
		chara_stats();
		global.chara_curhp = global.chara_maxhp;
	}	
}