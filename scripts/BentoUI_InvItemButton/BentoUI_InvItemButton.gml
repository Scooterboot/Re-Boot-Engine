function BentoUI_InvItemButton(_dir, _itemInd, _rawText = [], _creatorUI, _parent = other) : BentoUI_Button(undefined, 73, 9, _rawText, _creatorUI, _parent) constructor
{
	dir = _dir;
	itemIndex = _itemInd;
	
	func = function()
	{
		if(instance_exists(obj_Player) && obj_Player.hasItem[itemIndex])
		{
			obj_Player.item[itemIndex] = !obj_Player.item[itemIndex];
			audio_stop_sound(snd_MenuBoop);
			audio_play_sound(snd_MenuBoop,0,false);
			creatorUI.toggledItem = true;
		}
	}
	
	selectorAlpha = 0;
	sAlphaNum = 1;
	textAnim = 0;
	
	eventDraw = function()
	{
		var _bentoSide = (dir == -1) ? bentoRight : bentoLeft,
			_text = getText(0);
		
		var enabled = (instance_exists(obj_Player) && obj_Player.item[itemIndex]),
			_textCol = enabled ? c_white : c_gray,
			_textOutCol = enabled ? make_color_rgb(0,96,107) : make_color_rgb(53,101,107),
			_textOutAlph = enabled ? 0.375 : 0.125;
		
		var _sprt = sprt_UI_InvItem_Button;
		draw_sprite_ext(_sprt,!enabled, _bentoSide,bentoTop, bentoWidth/sprite_get_width(_sprt)*dir,1,0, c_white,1);
		draw_sprite_ext(sprt_UI_InvItem_Button_Dot,!enabled, bentoLeft+2,bentoTop+2, 1,1,0, c_white,1);
		if(BentoCursorGetHover())
		{
			creatorUI.selectedInvItemEle = self;
			
			selectorAlpha = clamp(selectorAlpha + 0.05*sAlphaNum,0,1);
			if(selectorAlpha <= 0)
			{
				sAlphaNum = 1;
			}
			if(selectorAlpha >= 1)
			{
				sAlphaNum = -1;
			}
			
			bm_set(bm_add);
			_sprt = sprt_UI_InvItem_Button_Selected;
			draw_sprite_ext(sprt_UI_InvItem_Button_Selected,!enabled, _bentoSide,bentoTop, bentoWidth/sprite_get_width(_sprt)*dir,1,0, c_white,selectorAlpha*1.25);
			bm_set_UIBlend1();
			draw_sprite_ext(sprt_UI_InvItem_Button_Selected_Dot,0, bentoLeft+2,bentoTop+2, 1,1,0, c_white,1);
			draw_sprite_ext(sprt_UI_InvItem_Button_Selected_Dot,1, bentoLeft+2,bentoTop+2, 1,1,0, c_white,(1-selectorAlpha)*1.25);
		}
		else
		{
			selectorAlpha = 0;
			sAlphaNum = 1;
		}
		
		textAnim = min(textAnim + 0.5, 16);
		var subTxt = string_copy(_text,1,scr_floor(textAnim));
		
		var _x = bentoLeft+9,
			_y = bentoTop+1;
		for(var i = 0, k = 8; i < k; i++)
		{
			var _outDir = i * (360/k),
				_outOffX = scr_ceil(lengthdir_x(1, _outDir)),
				_outOffY = scr_ceil(lengthdir_y(1, _outDir));
			ScribbleJrDrawNative(_x+_outOffX, _y+_outOffY, subTxt, _textOutCol, _textOutAlph,,,fnt_GUI_Small);
		}
		ScribbleJrDrawNative(_x, _y, subTxt, _textCol,,,,fnt_GUI_Small);
	}
}