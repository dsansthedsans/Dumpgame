
if (active == 1)
{
	// create body
	if (body == -1)
	{
		body = instance_create_layer((x + body_xdif), (y + body_ydif), "Instances", obj_enemy_body);
		body.type = controller.enemy_type[myself];
		body.enemy = id;
		body.myself = myself;
		body.depth = depth;
		image_alpha = 0;
	}

	// hurt animation
	if (hurt == 1 && hurt_time < 60)
	{	
		body.sprite_index = spr_enemy_armsguy_hurt;
		startattack = 0;
		if (hurt_time == 0)
		{
			controller.enemy_curhp[myself] -= obj_battle_fighttarget.dmg;
			create(-20, -20, obj_battle_dmgwriter);
			battle_enemy_hurtAmt();
		}
		if (hurt_time == 20)
			audio_play(hurtsound, 0, VOLUME_SOUND);
	
		x = normal_x;
		y = normal_y;
		x += choose(-hurt_amt, hurt_amt);
		y += choose(-hurt_amt, hurt_amt);
		body.x = (x + body_xdif);
		body.y = (y + body_ydif);
		if (hurt_amt > 0)
			hurt_amt -= (0.075 * 2);
		else
			hurt_amt = 0;
	
		hurt_time += 1;
	}
	else if (hurt_time >= 60)
	{
		if (controller.enemy_curhp[myself] <= 0)
		{
			image_alpha = 0;
			sprite_index = spr_enemy_armsguy_hurt;
			global.chara_kills += 1;
			global.world_curpopulation[chara_world()] -= 1;
			controller.battle_expreward += controller.enemy_reward_exp[myself];
			controller.battle_mnyreward += controller.enemy_reward_mny[myself];
			controller.enemy_type[myself] = 0;
			battle_enemy_allAngry();
			if (global.visualeff == true)
			{
				create(x, y, obj_battle_vapor);
				create(-20, -20, obj_battle_enemyHeartbreak);
			}
			destroy(body);
		}
		else
		{
			body.sprite_index = spr_enemy_armsguy;
			createbubble = 1;
		}
		
		event_user(0);
	}

	// spare animation
	if (spared == 1)
	{
		image_alpha = 0.5;
		sprite_index = spr_enemy_armsguy_hurt;
		destroy(body);
		battle_sparecloud(id);
		if (audio_playing(snd_launchSparkles) == false)
			audio_play(snd_launchSparkles, 0, VOLUME_SOUND);
		controller.battle_mnyreward += controller.enemy_reward_mny[myself];
		controller.enemy_type[myself] = 0;
		spared = 0;
	}

	// lower defense
	if (controller.enemy_spare[myself] >= 100)
		controller.enemy_def[myself] = 0;
	else
    {
		controller.enemy_def[myself] = orig_def;
        if (tookslime == true)
            controller.enemy_def[myself] = round(controller.enemy_def[myself] * 1.25);
    }

	if (controller.enemy_type[myself] != 0)
	{
		// act used
		if (controller.battle_usedact == 1 && usedact == 0 && controller.enemy_target == myself)
		{
            global.writer_enemy = id;
			writer("battle_act_armsguy" + string(controller.level_heard), -1, -1);
			usedact = 1;
		
			if (controller.level_heard == 1)
			{
				create(-20, -20, obj_battle_dmgwriter, {sparedmg : -100});
                controller.enemy_spare[myself] = 0;
                controller.enemy_statArrow[myself, 1] = 1;
                controller.enemy_statArrow[myself, 2] = 1;
				audio_play(snd_jingleFail, false, VOLUME_SOUND);
				punched = 0;
				tookslime = 1;
			}
			else if (controller.level_heard == 2 && noreturn == false)
			{
                create(-20, -20, obj_battle_dmgwriter, {sparedmg : 100});
				controller.enemy_spare[myself] = 100;
                controller.enemy_statArrow[myself, 1] = -1;
                controller.enemy_statArrow[myself, 2] = -1;
				audio_play(snd_jingleSucess, false, VOLUME_SOUND);
				punched = 1;
				punchtime = 60;
				audio_play(snd_impactPunchWeak, false, VOLUME_SOUND);
				tookslime = 0;
			}
		}
		else if (usedact == 1 && exists(thiswriter) == 0 && controller.enemy_target == myself)
		{
			usedact = 2;
			createbubble = 1;
		}

		// nothing
		if (controller.battle_lvl == 10 && controller.enemy_target != myself && createbubble == 0)
			createbubble = 1;

		// create bubble
		if (controller.createbubble == 1 && createbubble == 1)
		{
			var _text = "battle_bubble_armsguy0";
			if (controller.battle_usedact == 1 && controller.enemy_target == myself)
			{
				if (controller.level_heard == 1)
					_text = "battle_bubble_armsguy2";
				else if (controller.level_heard == 2 && noreturn == false)
					_text = "battle_bubble_armsguy3";
			}
			if (_text = "battle_bubble_armsguy0")
			{
				if (punched == 1)
					_text = "battle_bubble_armsguy1";
				else if (tookslime == 1)
					_text = "battle_bubble_armsguy4";
			}
			
			writer(_text, bubble_x, bubble_y);
			createbubble = 2;
			returnmain = 0;
		}
		else if (createbubble == 2 && exists(thiswriter) == 0)
		{
			//if (tookslime == 1)
			//	body.sprite_index = spr_enemy_armsguy;
			//tookslime = 0;
			
			createbubble = 0;
			startattack = 1;
		}

		// start attack
		if (startattack == 1 && controller.battle_lvl == 13)
		{
			startattack = 0;
			returnmain = 1;
			usedact = 0;
		}
		
		if (hurt == 0)
		{
			body.sprite_index = spr_enemy_armsguy;
			if (tookslime == 1)
				body.sprite_index = spr_enemy_armsguy_angry;
			else if (punched == 1)
			{
				body.sprite_index = spr_enemy_armsguy_happy;
				if (punchtime > 0)
				{
					x = normal_x;
					y = normal_y;
					x += choose(-hurt_amt/2, hurt_amt/2);
					y += choose(-hurt_amt/2, hurt_amt/2);
					body.x = (x + body_xdif);
					body.y = (y + body_ydif);
					if (hurt_amt > 0)
						hurt_amt -= (0.075 * 2);
					else
						hurt_amt = 0;
					punchtime -= 1;
					if (punchtime == 0)
						event_user(0);
				}
			}
		}
	}
}