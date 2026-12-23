depth = -(room_height * 2);
//image_blend = merge_color(#663B42, c_white, 0.75);
speedy = 0.25;
if (room == room_corridors_11_trollStairs) || (chara_world() == WORLD_SUBCORRIDORS)
    speedy /= 2;
image_alpha = 0.25;
if (room == room_cave_1)
	image_alpha += 0.125;