
depth = -90;
image_alpha = 0;
chara = obj_chara;
m6 = obj_party;
type = 0;
if (room == room_corridors_1_5)
{
	type = 1;
	val = 255; // this is used yes ignore error
	m6_val = 255;
}
else if (room == room_corridors_11_trollStairs)
{
	depth = -room_height;
	type = 1.5;
	leftX = 400;
	leftY = 40;
	leftHeight = 99;
}
else if (room == unused_room_corridors_16_B)
{
	type = 2;
	chara_curcolor = 255;
	chara_colorvalue = 120;
	m6_curcolor = 255;
	m6_colorvalue = 120;
}
else if (room == room_cave_1)
{
	depth = 0;
	type = 3;
	imperfection = 8;
	leftX = (60 - imperfection);
	rightX = (280 + imperfection);
	topY = (100 - imperfection);
	bottomY = (180 + imperfection);
}
else if (room == room_cave_2)
{
	depth = -room_height;
	type = 4;
	rightX = 0;
	rightY = 300;
	rightHeight = 99;
}
else if (room == room_cave_3)
{
	type = 5;
	depth = -room_height;
}