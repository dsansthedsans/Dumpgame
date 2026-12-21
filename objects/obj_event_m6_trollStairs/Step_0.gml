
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
	maxx = 360;
	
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
	writer("event_trollStairs_0", -1, -1);
	con = 5;
}
if (con == 5 && exists(thiswriter) == false)
{
    chara_change(-1, true, true, false, true, true, true);
    chara_facing(DOWN);
    con += 1;
}
if (con == 6 && chara.x <= 200)
{
    chara_change(-1, false, false, true, false, false, true);
    chara_stop();
    writer("event_trollStairs_1", -1, -1);
    con += 1;
}
if (con == 7 && exists(thiswriter) == false)
{
    chara_change(-1, true, true, false, true, true, true);
    con += 1;
}
if (con == 8 && chara.x <= 180)
{
    chara_change(-1, false, false, true, false, false, true);
    chara_stop();
    obj_darkness_controller.rightStage = 1;
    con += 1;
}
if (con == 9 && obj_darkness_controller.rightStage >= 3)
{
    alarm[2] = 60;
    con += 1;
}
if (con == 11)
{
    chara_change(-1, true, true, false, true, true, true);
    con += 1;
}
if (con == 12 && chara.x <= 60)
{
    chara_change(-1, false, false, true, false, false, true);
    chara_stop();
    writer("event_trollStairs_2", -1, -1);
    con += 1;
}
if (con == 13 && exists(thiswriter) == false)
{
    chara_change(-1, true, true, false, true, true, true);
    con += 1;
}







