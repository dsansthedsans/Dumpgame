time = 0;
timeMax = (60 * 30);
if (global.flag[79] == true)
    timeMax = round(timeMax / 2);
sine = 0;
sineFactor = 0;
sineFactor_time = 60;
volumeFactor = 0;
pitchFactor = 0;
if (global.flag[78] == 1)
{
    volumeFactor = 1;
    pitchFactor = 1;
}
floorY = [];
floorSpeedY = ((240 * 15) / timeMax);
floorDistanceY = round(320 * (0.25 + 0.125));
floorWidth = 100;
floorHeight = 20;
floorLength = ((240 / floorDistanceY) + 2);
for (var f = 0; f < floorLength; f++)
{
    floorY[f] = (-floorDistanceY + (floorDistanceY * f));
    floorY_orig[f] = floorY[f];
}