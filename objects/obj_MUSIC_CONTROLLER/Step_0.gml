
for (var i = 0; i < global.music_length; i++)
{
	music_paused[i] = false;
	music_old[i] = global.music[i];
	music_pitch_old[i] = global.music_pitch[i];
	music_audio_old[i] = music_audio[i];
	music_fadeouttime_old[i] = global.music_fadeouttime[i];
	music_volumetype_old[i] = global.music_volumetype[i];
}
// musica id 0-2 (overworld) 3 (batalha)

var _room_curr = array_get_index(global.room_order, room);
if (room == room_menu)
{
	for (var i = 0; i < global.music_length; i++)
		global.music[i] = -1;
	controller = obj_menu_controller;
	if (global.fastmenu == 0 && controller.started == 1) || (global.fastmenu == 1 && audio_playing(snd_voiceDump) == 0)
	{
		var _pitch = 1;
		if (exists(obj_menu_namer) == 1 && obj_menu_namer.typing == 1)
			_pitch = 2;
		var _fadeouttime = 0;
		if (global.menu_lvl == 5) || (global.menu_lvl == 7)
			_fadeouttime = 0.5;
		music_set(0, mus_menu, , , , _pitch, , _fadeouttime);
		// ovos
		if (audio_playing(snd_otherOVOS) == 1)
			music_paused[0] = 1;
	}
}
if (room == room_story)
{
	music_set(0, -1);
	if (exists(obj_writer_controller) == true)
		music_set(0, mus_eventStory,,,, /*0.875*/, false);
}
if (room != room_battle && exists(obj_battle_quicker) == false && room != room_over)
{
	// Corridors
	if (_room_curr >= array_get_index(global.room_order, room_corridors_1) && _room_curr <= array_get_index(global.room_order, room_corridors_18))
	{	
		music_set(0, -1);
		music_set(1, -1);
		music_set(2, -1);
		// Fallen Angel
		if (room == room_corridors_1 && global.flag[0] >= 0.5)
		{
			music_set(0, mus_eventChapter1, , ((global.flag[0] == false) ? 4 : 0.5), true, , , 4);
			if (chara_murder() < 2)
			{
				music_set(1, snd_ambienceBirds, , ((global.flag[0] == false) ? 4 : 0.5), true, , , 4);
				global.music_volumetype[1] = VOLUME_SOUND;
			}
			else
				global.music[0] = mus_eventChapter1_geno;
		}
		// First Corridor & MEE6's Room
		if (room == room_corridors_1_5 && global.flag[66] != 0.75) || (room == room_corridors_2 && (global.flag[1] == 0 || global.flag[1] == 1))
		{
			music_set(1, snd_ambienceWind, , 4, true, 0.5, , 2);
			global.music_volumetype[1] = VOLUME_SOUND;
		}
		else if (room == room_corridors_2 && global.flag[1] == 0.75)
			music_set(0, mus_eventMee6, , , , , , 3);
		// Entrance
		if (_room_curr >= array_get_index(global.room_order, room_corridors_3) && _room_curr <= array_get_index(global.room_order, room_corridors_18))
		{
			music_set(0, mus_worldCorridors, , , , (1 - (0.025 * (chara_murder() == 1))));
			if (chara_murder() >= 2)
				music_set(0, mus_worldCorridors_geno,,,, (1 + (0.025 * (chara_murder() == 3))))
			if (global.world_curpopulation[chara_world()] <= 0 && global.flag[40] != true)
			|| (global.flag[42] == 0.5)
			|| (global.musicOther_id != -1 && audio_playing(global.musicOther_id) == true && audio_sound_get_track_position(global.musicOther_id) < 10)
				music_paused[0] = true;
		}
		// Broken Clock
		if (room == room_corridors_11 && global.flag[39] != (0.75 + 0.125))
		{
			if (global.flag[37] == 0.25) || (global.flag[37] >= 0.75 && global.flag[39] == 0) || (global.flag[39] == 0.75) || (global.flag[39] == 1 && global.flag[41] == 0)
				music_set(0, -1);
			if (global.flag[37] == 0.5)
			{
				music_set(0, mus_eventBrock_mad, , , , , , 0);
				music_paused[0] = false;
			}
			else if (global.flag[39] == 0.5)
			{
				music_set(0, mus_eventBrock_sad);
				music_paused[0] = false;
			}
		}
        // TROLLFACE
        if (room == room_corridors_11_trollStairs)
        {
            music_set(0, ((chara_murder() < 2) ? mus_worldCorridors_echo : mus_worldCorridors_genoEcho), ((obj_chara.x - (room_width / 2)) / (room_width / 2)), , , (1 - (0.025 * (chara_murder() == 1)) + (0.025 * (chara_murder() == 3))),, 1);
            //music_set(1, snd_creepyDisturbing, ((room_width - obj_chara.x) / room_width), 2, true, 0.5, , 4);
			//global.music_volumetype[1] = VOLUME_SOUND;
            if (exists(obj_writer_controller) == true && obj_writer_controller.text == "event_troll_0")
            {
                music_set(0, mus_eventTroll);
                music_set(1, -1);
                music_set(2, -1);
            }
        }
        if (room == room_corridors_11_trollElevator)
        {
            music_set(0, -1);
            var _obj =  obj_event_corridors_trollElevator;
            if (_obj.altcon == 1)
            {
                music_set(1, snd_ambienceElevator, ((1 * (1 - (0.5 * _obj.volumeFactor))) * _obj.sineFactor), , , ((1.5 * (1 - (0.5 * _obj.pitchFactor))) * _obj.sineFactor));
                global.music_volumetype[1] = VOLUME_SOUND;
            }
        }
		// CAPTCHA 3
		if (room == room_corridors_14 && chara_murder() < 2)
		{
			if (global.flag[50] == 0.25) || (global.flag[50] == 0.75)
				music_set(0, -1);
			if (global.flag[50] == 0.5)
			{
				music_set(0, mus_hurryIntro_0, , , , , false);
				if (music_old[0] == mus_hurryIntro_0 && audio_playing(mus_hurryIntro_0) == false) || (music_old[0] == mus_hurryLoop_0) || (music_old[0] == mus_hurryLoop_1)
				{
					music_set(0, mus_hurryLoop_0, , , , , , 0);
					if (exists(obj_captcha3) == true && obj_captcha3.timer.seconds < obj_captcha3.timer.fog.secondsMin)
					{
						var _sec = obj_captcha3.timer.seconds;
						var _secMin = obj_captcha3.timer.fog.secondsMin;
						global.music_pitch[0] = music_pitch_old[0];
						global.music_pitch[0] = lerp(global.music_pitch[0], ((_sec > (_secMin / 2)) ? 1.05 : ((_sec > (_secMin / 4)) ? 1.1 : ((_sec > (_secMin / 8)) ? 1.15 : 1.2))), 0.025);
						music_set(1, snd_ambienceAlarm, , , 2, , , 0);
						if (music_old[1] == snd_ambienceAlarm)
							global.music_pitch[1] = music_pitch_old[1];
						global.music_pitch[1] = lerp(global.music_pitch[1], ((_sec > (_secMin / 2)) ? 1 : ((_sec > (_secMin / 4)) ? 1.1 : ((_sec > (_secMin / 8)) ? 1.2 : 1.3))), 0.025);
						global.music_volumetype[1] = VOLUME_SOUND;
					}
				}
			}
		}
		// Subway
		if (room == unused_room_corridors_16_B)
		{
			music_set(0, -1);
			music_fadeouttime_old[0] = 5;
			music_set(1, snd_ambienceWind, , 2.5, 1, 0.5, , 1);
			global.music_volumetype[1] = VOLUME_SOUND;
		}
		// Flitcher's first words
		if (room == room_corridors_17)
		{
			if (global.world_curpopulation[chara_world()] > 0) //(chara_murder() < 2)
			{
				music_set(1, snd_ambienceBirds);
				global.music_volumetype[1] = VOLUME_SOUND;
			}
			if (global.flag[44] == 0.5)
			{
				music_paused[0] = true;
				music_paused[1] = true;
				if (exists(obj_writer_controller) == false)
					global.flag[44] = 1;
			}
		}
		// Gabee's chase
		if (room == room_corridors_18 && exists(obj_event_gabee_chase) == true)
		{
			music_fadeouttime_old[0] = 5;
            music_fadeouttime_old[1] = 5;
            if (chara_murder() < 2) || (chara_murder() >= 2 && obj_event_gabee_chase.con >= 6)
            {
				music_set(0, -1);
                if (chara_murder() >= 2 && obj_event_gabee_chase.con >= 6)
                {
                    music_fadeouttime_old[0] = 0;
                    music_fadeouttime_old[1] = 0;
                }
			}
            if (obj_event_gabee_chase.con < 6)
			{
				music_set(1, snd_ambienceWind, , 2, true, 0.75, , 2);
				global.music_volumetype[1] = VOLUME_SOUND;
			}
			if (global.flag[60] == 1 && global.flag[61] == 0)
			{
				music_set(0, mus_hurryIntro_1, , , , , false);
				music_paused[0] = false;
				if (music_old[0] == mus_hurryIntro_1 && audio_playing(mus_hurryIntro_1) == false) || (music_old[0] == mus_hurryLoop_1)
				{
					if (audio_playing(snd_buildupComputer) == true)
						audio_stop(snd_buildupComputer);
					music_set(0, mus_hurryLoop_1,,,, (1 + (0.025 * (chara_murder() >= 3))));
					if (obj_event_gabee_chase.con >= 45)
					{
						global.music_pitch[0] = music_pitch_old[0];
						global.music_pitch[0] = lerp(global.music_pitch[0], 0, 0.025);
					}
				}
			}
		}
	}
	// Caverns
	if (_room_curr >= array_get_index(global.room_order, room_cave_1) && _room_curr <= array_get_index(global.room_order, room_cave_3))
	{
		music_set(0, -1);
		music_set(1, -1);
		music_set(2, -1);
		if (_room_curr >= array_get_index(global.room_order, room_cave_1) && global.flag[62] >= 0.5 && global.flag[71] != 0.5)
		{
			if (global.flag[62] == 0.5)
				music_set(0, mus_eventChapter2, , , , (0.5 + 0.25 - (0.025 * (chara_murder() >= 1))), false);
			music_set(1, snd_ambienceWind, , 2, true, 0.5, , 4);
            global.music_volumetype[1] = VOLUME_SOUND;
            music_set(2, snd_impactTitle, , 2, true, 0.35, , 4);
			global.music_volumetype[2] = VOLUME_SOUND;
		}
		if (room == room_cave_2)
		{
			if (global.flag[71] != 0.5)
				music_set(0, mus_worldCave_echo, ((room_height - obj_chara.y) / room_height),,, (1 - (0.025 * (chara_murder() >= 1))),, 1);
			music_set(2, -1);
		}
		if (room == room_cave_3)
		{
			music_set(0, mus_worldCave,,,, (1 - (0.025 * (chara_murder() >= 1))),, 2);
			music_set(2, snd_ambienceWater, , 2, true, , , 4);
			global.music_volumetype[2] = VOLUME_SOUND;
		}
	}
	if (room == room_cat)
	{
		music_set(0, -1);
		music_set(1, -1);
		music_set(2, -1);
		if (instance_exists(obj_event_cat) == true && obj_event_cat.cat_dancing == 1)
			music_set(0, mus_eventCat);
	}
	for (var i = 0; i < ((global.music_length - 2) * exists(obj_chara_pause)); i++)
	{
		global.music_fadeouttime[i] = 0;
		music_paused[i] = true;
	}
}
else if (room == room_battle) || (exists(obj_battle_quicker) == true)
{
	control = obj_battle_controller;
	for (var i = 0; i < (global.music_length - 2); i++)
	{
		music_paused[i] = true;
		if (global.music[i] == mus_worldCorridors && global.world_curpopulation[WORLD_CORRIDORS] <= 0 && global.flag[22] == false)
		{
			music_set(i, -1);
			music_fadeouttime_old[0] = 0;
		}
		if (global.music[i] == mus_worldCorridors_geno && ((exists(control) == false && global.battle_nextgroup == 0) || (exists(control) == true && control.battle_music == -1)))
			music_paused[i] = false;
	}
	if (exists(control) == true)
	{
		var _pitch = 1;
		if (chara_murder() >= 1)
		{
			_pitch -= 0.025;
			if (chara_murder() == 1)
				_pitch -= random(0.025);
		}
		var _fadeout = 0.5;
		switch (control.battle_music)
		{
			case mus_battleRhonhey:
			attack = obj_battle_attack;
			if (exists(attack) == true && attack.stage >= 2 && attack.ball.catch.index != undefined && attack.mee6.delay > 0)
				_pitch = clamp((music_pitch_old[3] + 0.0025), 1, 2);
			_fadeout = 0;
			break;
			case mus_battleBrock:
			_pitch = 1;
			_fadeout = 7.5;
			break;
		}
		music_set(3, control.battle_music, 1, 0, 0, _pitch, 1, _fadeout);
		//if (control.battle_group == 13)
		//	music_set(4, snd_ambienceWind, 0.5, , , 0.25);
	}
}
else if (room == room_over)
{
	for (var i = 0; i < global.music_length; i++)
	{
		if (music_old[i] > -1 && music_audio[i] > -1)
			music_fadeouttime_old[i] = 0;
	}
	music_set(0, -1);
	music_set(1, -1);
	music_set(2, -1);
	music_set(3, -1);
	if (exists(obj_over_controller) == 1 && obj_over_controller.con == 9)
		music_set(0, mus_over, , 0, , , , 1);
}

for (var i = 0; i < global.music_length; i++)
{
	if (audio_playing(music_audio[i]) == true)
	{
		// pausar música
		if (music_paused[i] == 1 && audio_paused(music_audio[i]) == 0)
		{
			audio_pause(music_audio[i]);
			debug($"--- Paused music \"{audio_get_name(audio_sound_get_asset(music_audio[i]))}\"");
		}
		// despausar música
		if (music_paused[i] == 0 && audio_paused(music_audio[i]) == 1)
		{
			audio_resume(music_audio[i]);
			debug($"--- Resumed music \"{audio_get_name(audio_sound_get_asset(music_audio[i]))}\"");
		}
	}
	// parar música
	if (((global.music[i] <= -1) || (global.music[i] != music_old[i] && music_old[i] > -1)) && music_audio[i] > -1)
	{
		if (audio_playing(music_audio_old[i]) == true && audio_is_paused(music_audio_old[i]) == false)
		{
			if (music_fadeouttime_old[i] > 0)
			{
				debug($"--- Stopping old music \"{audio_get_name(audio_sound_get_asset(music_audio_old[i]))}\"");
				audio_gain(music_audio_old[i], 0, music_fadeouttime_old[i], 0, music_volumetype_old[i]);
				var z = 0;
				while (music_fadingaudio[z] != -1 && z < global.music_length)
					z += 1;
				music_fadingaudio[z] = music_audio_old[i];
				music_fading[i] = 1;
			}
			else
			{
				debug($"--- Stopped old music \"{audio_get_name(audio_sound_get_asset(music_audio_old[i]))}\"");
				audio_stop(music_audio_old[i]);
			}
		}
		music_playing[i] = 0;
		music_audio[i] = -1;
	}
	// tocar música
	if (global.music[i] > -1 && music_playing[i] == 0)
	{
		audio_play(global.music[i], global.music_loop[i], global.music_volumetype[i], global.music_gain_volume[i], global.music_gain_time[i], global.music_gain_fadein[i], global.music_pitch[i]);
		audio_sound_set_track_position(thisaudio, global.music_offset[i]);
		music_audio[i] = thisaudio;
		music_playing[i] = 1;
		music_timeplaying[i] = 0;
		debug($"--- Playing new music \"{audio_get_name(global.music[i])}\"");
	}
	else if (music_playing[i] == true && audio_playing(music_audio[i]) == true) // definir volume e pitch
	{
		if (music_timeplaying[i] >= (global.music_gain_time[i] * 60))
			audio_gain(music_audio[i], global.music_gain_volume[i], 0, 0, global.music_volumetype[i]);
		audio_pitch(music_audio[i], global.music_pitch[i]);
		music_timeplaying[i] += 1;
	}
}
for (var i = 0; i < (global.music_length * 2); i++)
{
	if (music_fadingaudio[i] != -1 && audio_playing(music_fadingaudio[i]) == true && audio_sound_get_gain(music_fadingaudio[i]) == 0)
	{
		debug($"--- Stopped old music \"{audio_get_name(audio_sound_get_asset(music_fadingaudio[i]))}\"");
		audio_stop(music_fadingaudio[i]);
		music_fadingaudio[i] = -1;
	}
	else if (music_fadingaudio[i] != -1 && audio_playing(music_fadingaudio[i]) == false)
		music_fadingaudio[i] = -1;
}