if (altcon == 1)
{
    for (var f = 0; f < floorLength; f++)
    {
        for (var i = 0; i < 2; i++)
            draw_sprite_stretched_ext(spr_singlepixel, 0, (-20 + ((320 - floorWidth + 40) * i)), floorY[f], floorWidth, floorHeight, merge_color(global.c_gray, c_gray, (global.flag[78] + ((time / timeMax) * ((global.flag[78] == 0) ? 1 : -1)))), (0.25 * sineFactor));
        floorY[f] += ((floorSpeedY * 1) * ((global.flag[78] == 0) ? -1 : 1));
        if (abs(floorY[f] - floorY_orig[f]) >= floorDistanceY)
            floorY[f] = floorY_orig[f];
    }
}
draw_sprite_ext(spr_overworld_corridors_trollElevator, 0, 120, 60, 1, 1, 0, c_white, (!global.flag[78] + ((time / timeMax) * ((global.flag[78] == 0) ? -1 : 1))));
draw_sprite_ext(spr_overworld_corridors_trollElevator, 1, 120, 60, 1, 1, 0, c_white, (global.flag[78] + ((time / timeMax) * ((global.flag[78] == 0) ? 1 : -1))));