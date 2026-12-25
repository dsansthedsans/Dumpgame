
var _bonusx = 0;
var _bonusy = 0;
event_user(0);

// draw format-based stuff
if (msg_format[page] == "textbox" || msg_format[page] == "textbox_bottom" || msg_format[page] == "textbox_top")
{
	_bonusx = camera_get_view_x(view_camera[0]);
	_bonusy = camera_get_view_y(view_camera[0]);
	
	// draw textbox
	if (msg_type[page] != "event_story" && msg_type[page] != "notawake")
	{
		textbox_x = 16;
		textbox_y = 160;
		if (msg_format[page] == "textbox_top")
			textbox_y = 5;
		textbox_width = 289;
		textbox_height = 76;
		if (msg_type[page] == "savepoint") // save point
		{
			textbox_x = 53;
			textbox_y = 58;
			textbox_width = 213;
			textbox_height = 88;
		}
		draw_sprite_stretched_ext(spr_writer_textbox, 0, (_bonusx + textbox_x), (_bonusy + textbox_y), textbox_width, textbox_height, textbox_color, alpha);
	}
	
	// draw face
	if (msg_face[page] > -1)
	{
		face_index += 0.1 * msg_faceTalk[page] * global.visualeff * (inpause == false);
		draw_sprite_ext(msg_face[page], face_index, (_bonusx + 27), (_bonusy + textbox_y + 14), 1, 1, 0, c_white, alpha);
	}
	
	// desenhar informações do jogador no ponto de save
	if (msg_type[page] == "savepoint")
	{
		draw_set_alpha(1);
		var _color = c_white;
		var _name_colors = global.c_mention;
		if (filesaved == 1)
		{
			_color = global.c_yellow;
			_name_colors = [global.c_yellow, global.c_yellow];
		}
		draw_set_color(_color);
		
		savefile_read(global.savefile_selected);
		var _name = "@[-----]";
		var _lvl = "X"
		var _world = "[---------]"
		var _room = "[-------]";
		if (thisfile != -1)
		{
			_name = $"@{savefile_name}";
			_lvl = savefile_lvl;
			_world = chara_world_name(savefile_world);
			_room = room_name(savefile_room);
		}
		var _xx = textbox_x;
		var _yy = textbox_y;
		var _ww = textbox_width;
		var _hh = textbox_height;
		var _hspace = 20;
		var _vspace = 15;
		var _uppery = (_bonusy + _yy + _vspace);
		var _bottomy = (_uppery + 20);
		var _savedy = (_bonusy + _yy + _hh - _vspace)
		var _leftx = (_bonusx + _xx + _hspace);
		var _middlex = (_bonusx + _xx + (_ww / 2));
		var _rightx = (_bonusx + _xx + _ww - _hspace);
		draw_set_font(fnt_main_spaced);
		draw_set_valign(fa_top);
		draw_set_halign(fa_left);
		draw_text_color(_leftx, _uppery, _name, _name_colors[1], _name_colors[1], _name_colors[0], _name_colors[0], 1);
		draw_set_halign(fa_right);
		draw_text(_rightx, _uppery, $"[LVL {_lvl}]");
		draw_set_font(fnt_main);
		draw_set_valign(fa_top);
		draw_set_halign(fa_left);
		draw_text_width(_leftx + 1, _bottomy, string(_world) + " - " + string(_room), (_ww - (_hspace * 2) - 3), [_color, _color], 1);
		draw_set_font(fnt_main_spaced);
		draw_set_valign(fa_bottom);
		draw_set_halign(fa_center);
		if (filesaved == 1)
			draw_text(_middlex + 3, _savedy, text_get("savepoint_all_2"));
	}
}
if (msg_format[page] == "battlebox")
{
	// draw face
	if (msg_face[page] > -1)
	{
		face_index += 0.1;
		draw_sprite_ext(msg_face[page], face_index, ((controller.box_x - (controller.box_w / 2) - controller.box_borderw) + 16), (text_y + 2), 2, 2, 0, c_white, alpha);
	}	
}
if (msg_format[page] == "bubble")
{
    draw_sprite_ext(bubble_spr, 0, bubble_x, bubble_y, 1, 1, 0, c_white, alpha);
}
if (msg_format[page] == "textbox" || msg_format[page] == "textbox_bottom" || msg_format[page] == "textbox_top" || msg_format[page] == "bubble")
{
	if (msg_talker[page] > -1)
	{
		if (writing == 1 && inpause == false)
			msg_talker[page].image_speed = 0.2 * global.visualeff;
		else
		{
			msg_talker[page].image_speed = 0;
			msg_talker[page].image_index = 0;
		}
		talkerpage = page;
	}
	else if (talkerpage != -1)
	{
		msg_talker[talkerpage].image_speed = 0;
		msg_talker[talkerpage].image_index = 0;
	}
}

// draw text
shaking = 0;
floating = -1;
myfloat += 0.175;
for (var c = 1; c < (text_length + 1); c++)
{
	var _candraw = 1;
	var _jumpedline = 0;
	letter_xspace = orig_letter_xspace;
	
	// auto new line
	if (string_char_at(msg[page], (c - 1)) == " ")
	{
		// get word
		var _char = c;
		var _xspace = 0;
		
		var _wordended = 0;
		var _breakline = 1
		
		while (_wordended == 0)
		{
			// cancel auto line
			if (string_char_at(msg[page], _char) == "\\")
			{
				_wordended = 1;
				_breakline = 0;
				_xspace = 0;
				break;
			}

			// normal use
			if (string_char_at(msg[page], _char) != " " && string_char_at(msg[page], _char) != "&" && string_char_at(msg[page], _char) != "" && string_char_at(msg[page], _char) != "^" && string_char_at(msg[page], _char) != "+")
			{
				if !(((string_char_at(msg[page], _char) == ";") || (string_char_at(msg[page], _char) == ":")) && string_char_at(msg[page], (_char + 1)) != "\\")
					_xspace += letter_xspace;
				else
					_char += 1;
				_char += 1;
				continue;
			}
			else
			{
				_wordended = 1;	
				break;
			}
		}
		
		// next line
		if ((text_x + _xspace) >= text_xend && _breakline == 1)
		{
			if (string_char_at(msg[page], (c + 1)) != "*" && msg_format[page] != "bubble" && msg_type[page] != "event_story")
				text_x = (orig_text_x + (letter_xspace * 2));
			else 
				text_x = orig_text_x;
			text_y += letter_yspace;
			_jumpedline = 1;
		}
	}
	
	// manual new line
	if (string_char_at(msg[page], c) == "&" && string_char_at(msg[page], (c + 1)) != "\\")
	{
		if (string_char_at(msg[page], (c + 1)) != "*" && msg_format[page] != "bubble" && string_char_at(msg[page], (c + 1)) != "!" && msg_type[page] != "event_story")
			text_x = (orig_text_x + (letter_xspace * 2));
		else
			text_x = orig_text_x;
		text_y += letter_yspace;
		_jumpedline = 1;
		_candraw = 0;
	}
	if (string_char_at(msg[page], c) == "!" && string_char_at(msg[page], (c - 1)) == "&")
		_candraw = 0;	
	
	// apply custom color
	for (var z = 0; z < 2; z++)
	{
		var _key = ":";
		if (z == 1)
			_key = ";";
		
		if (string_char_at(msg[page], c) == _key && string_char_at(msg[page], (c + 1)) != "\\")
		{
			var _cancheck = 1;
			if (string_char_at(msg[page], c + 1) == "Y" && _cancheck == 1) 
			{
				text_color[0] = global.c_yellow;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "R" && _cancheck == 1) 
			{
				text_color[0] = global.c_red;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "B" && _cancheck == 1)
			{
				text_color[0] = global.c_blue;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "C" && _cancheck == 1) // violet ("Central City")
			{
				text_color[0] = merge_color(merge_color(c_purple, c_blue, 0.5), c_white, 0.35);
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "F" && _cancheck == 1) // pink ("SPEED")
			{
				text_color[0] = global.c_pink;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "P" && _cancheck == 1) // purple ("INVINCIBILITY FRAMES")
			{
				text_color[0] = merge_color(merge_color(c_purple, c_blue, 0.375), c_white, 0.25);
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "G" && _cancheck == 1) // gray ("Corridors")
			{
				text_color[0] = global.c_gray;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "D" && _cancheck == 1) 
			{
				text_color[0] = orig_text_color;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "E" && _cancheck == 1) // green ("trashiest")
			{
				text_color[0] = c_green;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "O" && _cancheck == 1) // orange ("new member")
			{
				text_color[0] = global.c_orange;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "@" && _cancheck == 1) // mention
			{
				text_color[0] = global.c_mention[0];
				text_color[1] = global.c_mention[1];
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "V" && _cancheck == 1) // mention 2 ("ACTIVITIES")
			{
				text_color[0] = global.c_mention[0];
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "U" && _cancheck == 1) // dumpcolor (positive status)
			{
				text_color[0] = global.c_dump;
				_cancheck = 0;
			}
			if (string_char_at(msg[page], c + 1) == "6" && _cancheck == 1) // m6
			{
				text_color[0] = global.c_m6;
				_cancheck = 0;
			}
			if (_cancheck == 0)
			{
				if (_key == ";")
					text_color[1] = text_color[0];
				_candraw = 0;
			}
		}
	}
	if (string_char_at(msg[page], (c - 1)) == ":") || (string_char_at(msg[page], (c - 1)) == ";") // remove custom color characters
		_candraw = 0;
	
	// start effects
	if (string_char_at(msg[page], c) == "+")
	{
		var _type = real(string_char_at(msg[page], (c + 2)));
		var _cancheck = 1;

		if (string_char_at(msg[page], (c + 1)) == "D" && _cancheck == 1) // reset
		{
			shaking = 0;
			floating = -1;
			_cancheck = 0;
		}
		if (string_char_at(msg[page], (c + 1)) == "S" && _cancheck == 1) // shake
		{
			shaking = _type;
			_cancheck = 0;
		}
		if (string_char_at(msg[page], (c + 1)) == "F" && _cancheck == 1) // float
		{
			floating = _type;
			_cancheck = 0;
		}
		if (string_char_at(msg[page], (c + 1)) == "I" && _cancheck == 1) // impact
		{
			impacting = _type;
			_cancheck = 0;
		}
		
		if (_cancheck == 0)
			_candraw = 0;
	}
	if (string_char_at(msg[page], (c - 1)) == "+" && string_char_at(msg[page], c) != "\\") || (string_char_at(msg[page], (c - 2)) == "+" && string_char_at(msg[page], (c - 1)) != "\\")
		_candraw = 0;
	
	// face change
	if (string_char_at(msg[page], c) == "~")
	{
		if (string_char_at(msg[page], (c + 1)) == "0")
		{
			msg_face[page] = spr_dialogface_m6_thinking;
			_candraw = false;
		}
		if (string_char_at(msg[page], (c + 1)) == "1")
		{
			msg_face[page] = spr_dialogface_m6_sassy;
			_candraw = false;
		}
		if (string_char_at(msg[page], (c + 1)) == "2")
		{
			msg_face[page] = spr_dialogface_m6_angry;
			_candraw = false;
		}
		if (string_char_at(msg[page], (c + 1)) == "3")
		{
			msg_face[page] = spr_dialogface_m6_neutral;
			_candraw = false;
		}
        if (string_char_at(msg[page], (c + 1)) == "4")
        {
            msg_sound[page] = snd_writerMee6_tense;
            msg_face[page] = spr_dialogface_m6_scared;
            _candraw = false;
        }
	}
	if (string_char_at(msg[page], (c - 1)) == "~" && string_char_at(msg[page], c) != "\\")
		_candraw = false;
	
	// remove characters
	if (string_char_at(msg[page], c) == "^")
	{
		if (string_char_at(msg[page], c + 1) == "1") || (string_char_at(msg[page], c + 1) == "2") || (string_char_at(msg[page], c + 1) == "3") || (string_char_at(msg[page], c + 1) == "4") || (string_char_at(msg[page], c + 1) == "5")
			_candraw = 0;
	}	
	if (string_char_at(msg[page], (c - 1)) == "^")
		_candraw = 0;
	if (string_char_at(msg[page], c) == "\\")
		_candraw = 0;
	
	// auto page skipper
	if (string_char_at(msg[page], c) == "(" && string_char_at(msg[page], (c + 1)) == ")")
	{
		text_color[0] = c_black;
		text_color[1] = c_black;
		event_user(1);
	}
	
	// custom hspace
	if (msg_font[page] == global.fnt_comic)
	{
		var _cur = string_char_at(msg[page], c);
		var _next = string_char_at(msg[page], (c + 1));
		if (_cur == "p")
			letter_xspace += 2;
		if (_next == "i") || (_cur == "i")
			letter_xspace -= 2;
	}
    if (msg_font[page] == global.fnt_impact)
    {
        var _cur = string_char_at(msg[page], c);
        var _next = string_char_at(msg[page], (c + 1));
        if (string_upper(_cur) == "E")
            letter_xspace -= 2;
        if (_next == "f")
            letter_xspace += 2;
        if (_cur == "f")
            letter_xspace -= 1;
        if (_cur == "F")
            letter_xspace -= 2;
        if (string_upper(_cur) == "I")
            letter_xspace -= 4;
        if (_next == "j")
            letter_xspace -= 2;
        if (string_upper(_cur) == "J")
            letter_xspace -= 2;
        if (_cur == "l")
            letter_xspace -= 4;
        if (_cur == "L")
            letter_xspace -= 2;
        if (string_upper(_cur) == "M")
            letter_xspace += 4;
        if (_cur == "N")
            letter_xspace += 1;
        if (_next == "T")
            letter_xspace += 0;
        if (_cur == "t")
            letter_xspace -= 2;
        if (string_upper(_cur) == "W")
            letter_xspace += 4;
    }
	
	// execute effects
	var _floatx = 0;
	var _floaty = 0;
	if (shaking > 0 && shake_change == 1 && global.visualeff == true)
	{
		if (shaking == 1) || (shaking == 2) || (shaking == 4)
		{
			var _amt = 0.5;
			if (shaking == 2)
				_amt = 0.75;
			if (shaking == 4)
				_amt = 1;
			shake_x[c] = choose(_amt, 0);
			shake_y[c] = choose(_amt, 0);
		}
		else if (shaking == 3) || (shaking == 6)
		{
			shake_x[c] = 0;
			shake_y[c] = 0;
			var _range = 200;
			if (shaking == 6)
				_range *= 3;
			if (irandom_range(1, _range) == 1)
			{
				var _amt = 1;
                if (room != room_battle)
                    _amt /= 2;
				shake_x[c] = choose(-_amt, _amt);
				shake_y[c] = choose(-_amt, _amt);
			}
		}
	}
	if (floating >= 0 && global.visualeff == true)
	{ 
		var _floatx = (sin((c * 0.5) - myfloat) * (0.75 + (0.25 * floating)))//max(global.inmenu, global.inintro, global.inbattle, global.ingameover))));
		var _floaty = (cos((c * 0.5) - myfloat) * (0.75 + (0.25 * floating)))//max(global.inmenu, global.inintro, global.inbattle, global.ingameover))));
	}
	if (impacting > 0 && impact_change == true && impact_time[c] > 0)
	{
		var _amt = 0.75;
		impact_x[c] = choose(_amt, 0);
		impact_y[c] = choose(_amt, 0);
		impact_time[c] -= 1;
	}
	//draw
	if (_candraw == 1)
	{
		draw_set_valign(fa_top);
		draw_set_halign(fa_left);
		draw_set_font(msg_font[page]);
		draw_set_alpha(alpha);
		var _text_x = (_bonusx + round(text_x) + shake_x[c] + _floatx + impact_x[c]);
		var _text_y = (_bonusy + round(text_y) + shake_y[c] + _floaty + impact_y[c]);
		//draw_text_color(_text_x, _text_y, string_char_at(msg[page], c), text_color[1], text_color[1], text_color[0], text_color[0], alpha);
        var _text_scale = 1;
        if (room == room_battle && msg_font[page] == global.fnt_impact)
            _text_scale = 1.5;
        draw_text_transformed_color(_text_x, _text_y, string_char_at(msg[page], c), _text_scale, _text_scale, 0, text_color[1], text_color[1], text_color[0], text_color[0], alpha);
		text_x += letter_xspace;
	}
}

// draw question
if (question[page] != "%%%" && writing == 0)
{
	// reset options positions and get option length
	var _length = 0;
	for (var i = 0; i < 5; i++)
	{
		question_optx[i] = 0;
		question_opty[i] = 0;
		if (question_option[i] != "%%%")
			_length += 1;
	}
	var _scale = (1 + global.inbattle);
	
	// get info	
	var _old_question_pos = question_pos;
	
	if (_length == 3) || (_length == 4)
	{
		// positions
		question_optx[0] = 160;
		question_optx[1] = (160 - 30);
		question_optx[2] = (160 + 30);
		for (var i = 0; i < 3; i++)
			question_opty[i] = (orig_text_y + (letter_yspace * 1.6) + (12 * _scale));
		
		// movement
		if ((question_pos == 0 || question_pos == 2) && press_l) 
		{
			question_pos = 1;
			press_l = 0;
		}	
		if ((question_pos == 0 || question_pos == 1) && press_r)
		{
			question_pos = 2;
			press_r = 0;
		}
		
		// position and movement (for length 4)
		if (_length == 4)
		{
			question_optx[3] = 160;	
			question_opty[3] = ((orig_text_y + (letter_yspace * 1.6) + 12) - letter_yspace);
			
			if ((question_pos == 0 || question_pos == 1 || question_pos == 2) && press_u) 
			{
				question_pos = 3;
				press_u = 0;
			}
			if (question_pos == 3 && press_d == 1)
			{
				question_pos = 1;
				press_d = 0;
			}
		}	
		
		// save custom position
		if (msg_type[page] == "savepoint")
		{
			for (var i = 0; i < 3; i++)
				question_opty[i] = 127;
		}
	}
	if (_length == 5)
	{
		// positions
		question_optx[0] = 160;
		question_optx[1] = (160 - 30);
		question_optx[2] = (160 + 30);
		question_optx[3] = (160 - 30);
		question_optx[4] = (160 + 30);
		question_opty[0] = (orig_text_y + (letter_yspace * 1.6) + 12);
		question_opty[1] = (orig_text_y + (letter_yspace * 1.6) + 12);
		question_opty[2] = (orig_text_y + (letter_yspace * 1.6) + 12);
		question_opty[3] = ((orig_text_y + (letter_yspace * 1.6) + 12) - letter_yspace);
		question_opty[4] = ((orig_text_y + (letter_yspace * 1.6) + 12) - letter_yspace);
		
		// movement
		if ((question_pos == 0 || question_pos == 2) && press_l == 1)
		{
			question_pos = 1;
			press_l = 0;
		}
		if ((question_pos == 0 || question_pos == 1) && press_r == 1)
		{
			question_pos = 2;
			press_r = 0;
		}
		if (question_pos == 1 && press_u == 1)
		{
			question_pos = 3;
			press_u = 0;
		}
		if (question_pos == 2 && press_u == 1)
		{
			question_pos = 4;
			press_u = 0;
		}
		if (question_pos == 3 && press_d == 1)
		{
			question_pos = 1;
			press_d = 0;
		}
		if (question_pos == 4 && press_d == 1)
		{
			question_pos = 2;
			press_d = 0;
		}
		if (question_pos == 3 && press_r == 1)
		{
			question_pos = 4;
			press_r = 0;
		}
		if (question_pos == 4 && press_l == 1)
		{
			question_pos = 3;
			press_l = 0;
		}
	}
	
	if (question_pos != _old_question_pos)
		audio_play(snd_option_move, 0, VOLUME_SOUND);
		
	// change info
	i = 0;
	while (i < 5)
	{
		question_optx[i] += _bonusx;
		question_opty[i] += _bonusy;
		question_optx[i] *= _scale;
		if (question[page] == "" && msg_type[page] != "savepoint")
			question_opty[i] = (orig_text_y + (letter_yspace * 1.5));
		if (string_letters(question[page]) == "" && room != room_battle && msg_type[page] != "savepoint")
			question_opty[i] -= round(12.5);
		question_optx[i] = round(question_optx[i]);
		question_opty[i] = round(question_opty[i]);
		i += 1;
	}
	
	// draw options
	for (var i = 0; i < _length; i++)
	{
		if (i == 1) || (i == 3 && _length == 5)
		{
			draw_set_valign(fa_middle);
			draw_set_halign(fa_right);
		}
		if (i == 2) || (i == 4) 
		{
			draw_set_valign(fa_middle);
			draw_set_halign(fa_left);
		}
		if (i == 3 && _length == 4) 
		{
			draw_set_valign(fa_middle);
			draw_set_halign(fa_center);
		}
		
		var _font = fnt_main_spaced;
		if (global.inbattle == 1)
			_font = fnt_main_big;
		var _color = c_white;
		if (i == question_pos)
			_color = global.c_yellow;
		draw_set_font(_font);
		draw_text_color(question_optx[i], question_opty[i], question_option[i], _color, _color, _color, _color, alpha); 
	}

	// draw heart
	var _xalign = (10 * _scale);
	if (question_pos == 0)
		var _xx = question_optx[question_pos];
	if (question_pos == 1) || (question_pos == 3 && _length == 5)
	{
		var _xx = (question_optx[question_pos] - string_width(question_option[question_pos]) - _xalign);
		if (_length == 3 && _scale == 2)
			_xx = (question_optx[question_pos] + _xalign);
	}
	if (question_pos == 3 && _length == 4)
		var _xx = (question_optx[question_pos] - (string_width(question_option[question_pos]) / 2) - _xalign);
	if (question_pos == 2) || (question_pos == 4)
		var _xx = (question_optx[question_pos] - _xalign);
	var _yy = ceil(question_opty[question_pos]);
	if (room != room_battle)
	   draw_sprite_ext(spr_battle_heart, 0, _xx, _yy, (_scale / 2), (_scale / 2), 0, global.c_dump, alpha);
	else if (exists(obj_battle_heart) == true)
    {
        obj_battle_heart.x = _xx;
        obj_battle_heart.y = _yy;
    }
    
	// select
	if (question_pos != 0 && press_enter == 1)
	{
		question_result[page] = question_pos;
		if (msg_type[page] != "savepoint")
			audio_play(snd_option_select, 0, VOLUME_SOUND);
		else
		{
			if (question_result[page] == 1)
			{
				savefile_write();
				audio_play(snd_jingleSave, 0, VOLUME_SOUND);
			}
			else if (question_result[page] == 2)
				audio_play(snd_option_return, 0, VOLUME_SOUND);
		}
		event_user(1);
	}
}

shake_change = !shake_change;
impact_change = !impact_change;
draw_set_alpha(1);

if (global.indebug == 1 && global.debug_hud == true)
{
	draw_set_color(c_red);
	draw_line(text_xend, 0, text_xend, 640);
}