
event_inherited();

if (global.flag[2] == 1)
{
	chara = obj_chara;
	m6 = obj_party;
    maxx = 370;
    if (global.flag[76] == 0)
    {
        con = 1;
        chara_change(-1, false, false, true, false, false, true);
        chara_facing(LEFT);
    }
    if (global.flag[76] >= 1)
    {
        con = 6;
        altcon = 1;
    }
    if (global.flag[76] >= 2)
    {
        con = 13;
        obj_darkness_controller.rightHeight = obj_darkness_controller.rightHeightMax;
    }
    if (global.flag[76] >= 3)
    {
        con = 15;
    }
}
else
	instance_destroy();

