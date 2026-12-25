if (con == 0 && key("enter_press") == true)
{
    con += 1;
    alarm[2] = 30;
    audio_play(snd_doorAutoClose, false, VOLUME_SOUND);
}
if (con == 2)
{
    con += 1;
    alarm[2] = 60;
    audio_play(snd_impactShutHeavy, false, VOLUME_SOUND);
    shakescreen(2, 2);
}
if (con == 4)
{
    chara_change(-1, -1, -1, -1, -1, -1, false);
    con += 1; 
    altcon = 1;
    pitchFactor = global.flag[78];
}
if (altcon == 1)
{
    sine += 1;
    if (time < (timeMax - sineFactor_time))
    {
        if (sineFactor < 1)
            sineFactor += (1 / sineFactor_time);
        else
            sineFactor = 1;
    }
    else
    {
        if (sineFactor > 0)
            sineFactor -= (1 / sineFactor_time);
        else
            sineFactor = 0;
    }
    game.cam_x = (fn_dcos(sine, 0) * 2 * sineFactor);
    game.cam_y = (fn_dsin(sine, 0) * 2 * sineFactor);
    volumeFactor += ((1 * ((global.flag[78] == 0) ? 1 : -1)) / timeMax);
    pitchFactor += ((1 * ((global.flag[78] == 0) ? 1 : -1)) / timeMax);
    time += 1;
    if (time >= timeMax)
    {
        con += 1;
        altcon = 0;
    }
}
if (con == 6)
{
    chara_change(-1, -1, -1, -1, -1, -1, true);
    con += 1;
    alarm[2] = 60;
}
if (con == 8)
{
    con += 1;
    alarm[2] = 30;
    audio_play(snd_doorAutoOpen, false, VOLUME_SOUND);
}
if (con == 10)
{
    global.flag[78] = !global.flag[78];
    global.flag[79] = true;
    con = 0;
    event_user(0);
    audio_play(snd_impactShutHeavy, false, VOLUME_SOUND);
    shakescreen(2, 2);
}