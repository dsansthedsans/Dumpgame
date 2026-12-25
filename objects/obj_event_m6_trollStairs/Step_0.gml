
if (con == 1 && exists(m6) == 1)
{
    chara.x += 20;
	chara.y -= 5;
	chara.hspeed = -0.75;
	chara.image_speed = 0.2;
	chara.image_index = 1;
    m6.x += 20;
	m6.y += 10;
	m6.hspeed = -0.75;
	m6.image_speed = 0.2;
	m6.image_index = 1;
	party_change(0, -1, -1);
	party_facing(0, LEFT);
	
	con = 2;
}
if (con == 2)
{
	m6.depth = -m6.bbox_bottom;
	if (chara.x <= maxx && m6.x <= maxx)
	{
		chara.x = maxx;
		chara.hspeed = 0;
		chara_stop();
		m6.x = maxx;
		m6.hspeed = 0;
		party_stop(0);
		alarm[2] = 30;
		con = 3;
	}
}
if (con == 4)
{
	global.flag[76] = 1;
    writer("event_trollStairs_0", -1, -1);
	con = 5;
}
if (con == 5 && exists(thiswriter) == false)
{
    chara_change(-1, true, true, false, true, true, true);
    chara_facing(DOWN);
    con += 1;
    altcon = 2;
}
if (con == 6 && chara.x <= 190)
{
    global.flag[76] = 2;
    if (global.flag[75] == 1)
        global.flag[75] = 0.5;
    chara_change(-1, false, false, true, false, false, true);
    chara_stop();
    writer("event_trollStairs_1", -1, -1);
    audio_play(snd_stepKnight, false, VOLUME_SOUND, 4);
    audio_play(snd_impact, false, VOLUME_SOUND, 1);
    shakescreen(2, 2);
    con += 1;
}
if (con == 7 && exists(thiswriter) == false)
{
    alarm[2] = 45;
    con += 1;
}
if (con == 9 && exists(thiswriter) == false)//chara.x <= 180)
{
    chara_change(-1, false, false, true, false, false, true);
    chara_stop();
    obj_darkness_controller.rightStage = 1;
    con += 1;
}
if (con == 10 && obj_darkness_controller.rightStage >= 3)
{
    alarm[2] = 30;
    con += 1;
}
if (con == 12)
{
    chara_change(-1, true, true, false, true, true, true);
    con += 1;
}
if (con == 13 && chara.x <= 60)
{
    global.flag[76] = 3;
    chara_change(-1, false, false, true, false, false, true);
    chara_stop();
    writer("event_trollStairs_2", -1, -1);
    con += 1;
}
if (con == 14 && exists(thiswriter) == false)
{
    chara_change(-1, true, true, false, true, true, true);
    con += 1;
}
if (altcon == 1 && exists(m6) == true && m6.x <= maxx)
{
    m6.x = maxx;
    party_change(0, -1, -1);
    party_facing(0, LEFT);
    party_stop(0);
    altcon = 2;
}
if (altcon == 2)
{
    party_facing(0, LEFT);
    if (chara.x >= (m6.x - 10) && chara.x <= (m6.x + 10))
    {
        party_facing(0, UP);
        if (chara.y >= m6.y)
            party_facing(0, DOWN);
    }
    if (chara.x > (m6.x + 10))
        party_facing(0, RIGHT);
}







