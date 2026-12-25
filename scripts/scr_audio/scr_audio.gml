
function audio_gain(_audio, _volume, _time, _fadein, _volume_type) // OH MYU GOD I HATE THIS 
{
	var _asset = _audio;
	if (audio_sound_get_asset(_asset) != undefined)
		_asset = audio_sound_get_asset(_asset);
	_volume *= 2;
	if (_volume_type == VOLUME_SOUND)
	{
		if (_asset == snd_voiceDump)
			_volume *= 0.75;
		if (_asset == snd_option_movehold)
			_volume *= 0.5;
		if (_asset == snd_option_return)
			_volume *= 0.75;
		if (_asset == snd_ambienceBirds)
			_volume *= 0.5;
		if (_asset == snd_ambienceWind)
			_volume *= 0.75 + 0.125;
		if (_asset == snd_ambienceWater)
			_volume *= 1.25;
		if (_asset == snd_otherBird)
			_volume /= 2;
		if (_asset == snd_step_0) || (_asset == snd_step_1)
			_volume *= (0.5 + 0.125);
		if (_asset == snd_impactGrab)
			_volume *= 0.5;
		if (_asset == snd_impact)
			_volume *= 0.75;
		if (_asset == snd_writerMee6) || (_asset == snd_writerMee6_tense) || (_asset == snd_writerMee6_angry)
		{
			_volume *= 0.35;
            if (_asset == snd_writerMee6_angry)
                _volume *= 0.75;
            //if (_asset == snd_writerMee6_tense)
                //_volume *= 1.25;
			//if (object_index == obj_writer_controller)
            //{
                //if (text == "event_trollStairs_1")
                    //_volume /= 2;
                //if (text == "event_trollStairs_2")
                    //_volume /= 4;
            //}
		}
		if (_asset == snd_stingSurprise)
			_volume *= 0.5 + (0.25 / 2);
		if (_asset == snd_impactPulse1)
			_volume *= 0.75 - 0.125;
		if (_asset == snd_impactPulse2)
			_volume *= 0.75;
		if (_asset == snd_explosionRealistic)
			_volume = 0.75;
		if (_asset == snd_ambienceWind)
			_volume *= 0.5;
		if (_asset == snd_impactSwing)
			_volume *= 1;
		if (_asset == snd_writerBrock)
			_volume *= 0.5;
		if (_asset == snd_launchShock)
			_volume *= 0.5;
		if (_asset == snd_launch) || (_asset == snd_launch_reverse)
			_volume *= 0.75;
		if (_asset == snd_explosionLightning)
			_volume *= 0.375;
		if (_asset == snd_writerGabee) || (_asset == snd_writerDsans)
			_volume /= 5;
		if (_asset == snd_impactSplat) || (_asset == snd_impactSplat_reversed)
			_volume *= 0.5;
		if (_asset == snd_impactBluh)
		{
			_volume *= 0.5;
		}
		if (_asset == snd_impactBump)
			_volume *= 0.75;
		if (_asset == snd_otherTrombone)
			_volume *= 1.5;
		if (_asset == snd_crowdApplause) || (_asset == snd_crowdCheer)
			_volume *= 0.5;
		if (_asset == snd_ambienceAlarm)
			_volume *= 1.5;
		if (_asset == snd_jingleOminous)
			_volume *= (0.5 - 0.125);
		if (_asset == snd_jingleFail)
			_volume *= 0.5;
		if (_asset == snd_battle_danger)
			_volume *= 0.75;
		if (_asset == snd_jingleSave)
			_volume *= 0.75;
		if (_asset == snd_jingleHeal)
			_volume *= 1 - 0.125;
		if (_asset == snd_jingleVictory)
			_volume *= 0.75;
		if (_asset == snd_creepyPedronstro)
			_volume *= 0.5;
		if (_asset == snd_creepy879)
			_volume *= 0.5;
		if (_asset == snd_shriekYowl)
			_volume *= 0.75;
		if (_asset == snd_appearSword) || (_asset == snd_buildupRotate)
			_volume *= 0.75;
		if (_asset == snd_buildupComputer)
			_volume *= 0.75;
		if (_asset == snd_bellFlower)
			_volume *= 1.5;
		if (_asset == snd_jingleSpell)
			_volume *= 0.5;
		if (_asset == snd_option_keyreset)
			_volume *= 0.5;
		if (_asset == snd_otherDraw) || (_asset == snd_shriekCatLong)
			_volume *= 0.25;
		if (_asset == snd_shriekCat)
			_volume *= 0.5;
		if (_asset == snd_impactBubble)
			_volume *= 0.5;
		if (_asset == snd_jingleHypnosis)
			_volume *= 0.5;
		if (_asset == snd_creepyReulaspiravech)
			_volume *= 1.25;
		if (_asset == snd_jingleLevel)
			_volume *= 0.75;
		if (_asset == snd_writerArmsguy)
			_volume *= 1;
		if (_asset == snd_stingFear)
			_volume *= 0.5;
		if (_asset == snd_stepKnight)
			_volume *= (0.25 * (0.75 - 0.125));
		if (_asset == snd_impactTitle)
			_volume *= 0.75;
		if (_asset == snd_buildupCymbal)
			_volume *= (0.75 + 0.125);
		if (_asset == snd_stingBoost)
			_volume *= 0.75;
		if (_asset == snd_writerTroll_0) || (_asset == snd_writerTroll_1)
			_volume *= 0.5;
		if (_asset == snd_jingleParty)
			_volume *= 0.25;
		if (_asset == snd_writerTrashguy)
			_volume *= 0.875;
		if (_asset == snd_jingleFuture_0) || (_asset == snd_jingleFuture_1) || (_asset == snd_jingleFuture_2)
			_volume *= 0.5;
		if (_asset == snd_writer_0)
			_volume *= 0.875;
        if (_asset == snd_impactShutHeavy)
            _volume *= 0.75;
        if (_asset == snd_ambienceElevator)
            _volume *= 0.75;
	}
	if (_volume_type == VOLUME_MUSIC)
	{
		_volume *= 0.5;
		
		if (_asset == mus_eventChapter1)
			_volume *= 1.25;
		if (_asset == mus_eventChapter1_geno)
			_volume *= 0.875;
		if (_asset == mus_battleRhonhey)
			_volume *= 0.875;
		if (_asset == mus_eventMee6)
			_volume *= 2.5;
		if (_asset == mus_worldCorridors)
			_volume *= 1 - 0.125;
		if (_asset == mus_battleDummy)
			_volume *= 1.25;
		if (_asset == mus_eventChapter2)
			_volume *= 4;
        if (_asset == mus_worldCave_echo)
            _volume *= 0.5;
		if (_asset == mus_worldCave)
			_volume *= 1.125;
		if (_asset == mus_hurryIntro_0)
			_volume *= 2;
		if (_asset == mus_hurryLoop_0) || (_asset == mus_hurryLoop_1)
			_volume *= (1.5 - 0.125);
		if (_asset == mus_worldCorridors_geno)
			_volume *= 1.125;
		if (_asset == mus_battleTroll)
			_volume *= 1.25;
		if (_asset == mus_eventBrock_mad)
			_volume *= 1.25;
		if (_asset == mus_battleBrock)
			_volume *= 1.25;
		if (_asset == mus_eventBrock_sad)
			_volume *= 1;
        if (_asset == mus_eventTroll)
            _volume *= 0.875;
	}
	_volume *= (global.volume[_volume_type] * global.volume[VOLUME_MASTER]);
	if (_fadein == 1)
		audio_sound_gain(_audio, 0, 0);
	audio_sound_gain(_audio, _volume, (_time * 1000));
}
function audio_pitch(_audio, _pitch)
{
	var _asset = _audio;
	if (audio_sound_get_asset(_asset) != undefined)
		_asset = audio_sound_get_asset(_asset);
	switch (_asset)
	{
		case snd_otherBird:
		_pitch *= irandom_range(1.25, 1.35);
		break;
		case snd_step_0:
		case snd_step_1:
		case snd_stepWater:
		case snd_stepKnight:
		_pitch += (0.05 * choose(-1, 1));
        if (_asset == snd_stepWater)
            _pitch -= 0.25;
		break;
		case snd_explosionRealistic:
		case snd_explosionLightning:
		case snd_explosionEcho:
		case snd_appearLightning:
		_pitch += (random(0.25) * choose(-1, 1));
		break;
		case snd_writerTroll_0:
		case snd_writerTroll_1:
		//if (object_index == obj_writer_controller && string_starts_with(text, "event_troll_") == true && real(string_char_at(text, string_length(text))) < 4)
			//_pitch *= 1.25;
		break;
	}
	audio_sound_pitch(_audio, _pitch);
}
function audio_play(_audio, _loop = false, _volume_type = VOLUME_MASTER, _gain = 1, _gain_time = 0, _gain_fadein = 0, _pitch = 1)
{
	thisaudio = audio_play_sound(_audio, 80, _loop);
	audio_gain(thisaudio, _gain, _gain_time, _gain_fadein, _volume_type);
	audio_pitch(thisaudio, _pitch);
	if (_audio == snd_impactSplat_reversed)
		audio_sound_set_track_position(thisaudio, 0.2);
	return thisaudio;
}
function audio_stop(_audio)
{	
	audio_stop_sound(argument0);
}
function audio_pause(_audio)
{
	audio_pause_sound(argument0);	
}
function audio_resume(_audio)
{
	audio_resume_sound(argument0);	
}

function audio_playing(_audio)
{
	return audio_is_playing(argument0)	
}
function audio_paused(_audio)
{
	return audio_is_paused(argument0);	
}

function music_set(_pos, _music, _gain_volume = 1, _gain_time = 0, _gain_fadein = 0, _pitch = 1, _loop = 1, _fade_out_time = 1)
{
	var i = _pos;
	global.music[i] = _music;
	global.music_gain_volume[i] = _gain_volume;
	global.music_gain_time[i] = _gain_time;
	global.music_gain_fadein[i] = _gain_fadein;
	global.music_pitch[i] = _pitch;
	global.music_loop[i] = _loop;
	global.music_fadeouttime[i] = _fade_out_time
	global.music_volumetype[i] = VOLUME_MUSIC;
	global.music_offset[i] = 0;
}
