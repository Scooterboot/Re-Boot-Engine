function BentoUI_Stepper(_reference, _valueMin, _valueMax, _valueStep = 1, _loop = true, _useFocus = true, _clickFunc = undefined, _width, _height, _rawText = [], _creatorUI, _parent = other) : BentoUI_Element(_width, _height, _rawText, _creatorUI, _parent) constructor
{
	var _cfunc = _clickFunc ?? function(_dir) {};
	clickFunc = method(self, _cfunc);
	
	BentoSetButton(BENTO_BUTTON_ALWAYS);
	
	reference = _reference;
	valueMin = _valueMin;
	valueMax = _valueMax;
	valueStep = _valueStep;
	loop = _loop;
	useFocus = _useFocus;
	if(!useFocus)
	{
		BentoSetNavigationEnable(false, true);
	}
	
	ignoreAnim = false;
	
	onSelect = function()
	{
		audio_stop_sound(snd_MenuTick);
		audio_play_sound(snd_MenuTick,0,false);
	}
	
	stepFunc = function(_dir)
	{
		var _value = BentoRefGet(reference, valueMin);
		if(!is_numeric(_value))
		{
			_value = valueMin;
		}
		
		if(loop)
		{
			_value = scr_wrap(_value + _dir*valueStep, valueMin, valueMax+1);
		}
		else
		{
			_value = clamp(_value + _dir*valueStep, valueMin, valueMax);
		}
		
		BentoRefSet(reference, _value);
		
		audio_stop_sound(snd_MenuTick);
		audio_play_sound(snd_MenuTick,0,false);
	}
	
	eventStep = function()
	{
		var _dir = 0,
			canClick = (!BentoAnimGetPlaying() || ignoreAnim);
		
		if(BentoUsingPointer(creatorUI.environment))
		{
			if(BentoGetFocused()) { BentoFocusClose(); }
			if(BentoPrimaryGetClick() && canClick)
			{
				_dir = sign(BentoCursorGetX() - 0.5*(bentoLeft + bentoRight));
				if (_dir == 0)
				{
					_dir = 1;
				}
			}
		}
		else if(BentoUsingNavigation(creatorUI.environment))
		{
			if(useFocus)
			{
				if(BentoPrimaryGetClick() && canClick)
				{
					BentoFocusToggle(BENTO_FOCUS_POINTER_CANCEL_ALWAYS);
					onSelect();
				}
				
				if(BentoGetFocused() && BentoHotkeyGetPress(BENTO_HOTKEY_CANCEL) && !BentoHotkeyGetHold(BENTO_HOTKEY_CANCEL))
				{
					BentoFocusClose();
					onSelect();
				}
			}
			
			if(!useFocus || BentoGetFocused())
			{
				if(BentoCursorGetHover() && canClick)
				{
					_dir = sign(BentoCursorGetDX());
				}
			}
		}
		
		if(BentoCursorGetEnterByPlayer())
		{
			onSelect();
		}
		
		if(_dir != 0)
		{
			stepFunc(_dir);
			clickFunc(_dir);
		}
	}
	
	sprt = sprt_UI_Button;
	sprtInd = 1;
	sprtAlpha = 0.75;
	sprtSelectInd = 0;
	sprtSelectAlpha = 0.85;
	arrowSpace = 2;
	
	eventDraw = function()
	{
		var _x = bentoLeft,
			_y = bentoTop,
			_alph = image_alpha,
			_hover = BentoCursorGetHover();
		
		if(sprite_exists(sprt))
		{
			var _ind = sprtInd,
				_alph2 = sprtAlpha * _alph;
			if(_hover)
			{
				_ind = sprtSelectInd;
				_alph2 = sprtSelectAlpha * _alph;
			}
			
			var _ww = max(bentoWidth, sprite_get_width(sprt)),
				_hh = max(bentoHeight, sprite_get_height(sprt)),
				_xx = _x+bentoWidth/2-_ww/2,
				_yy = _y+bentoHeight/2-_hh/2;
			draw_sprite_stretched_ext(sprt,_ind, _xx,_yy, _ww,_hh, c_white,_alph2);
		}
		
		var _value = BentoRefGet(reference, valueMin);
		var _text = drawText(_value, textColor);
		
		if(_hover && (!useFocus || (useFocus && BentoGetFocused()) || BentoUsingPointer(creatorUI.environment)))
		{
			var _cx = floor(_x + bentoWidth/2),
				_cy = floor(_y + bentoHeight/2);
			var _textW = 0;
			if(textScribbleType == UI_TextScribType.None)
			{
				_textW = string_width(_text);
			}
			else if(textScribbleType == UI_TextScribType.ScribJr)
			{
				_textW = _text.GetWidth();
			}
			else if(textScribbleType == UI_TextScribType.ScribDeluxe)
			{
				_textW = _text.get_width();
			}
			draw_sprite_ext(sprt_UI_Arrow, 0, _cx - scr_round(_textW/2) - arrowSpace, _cy, -1,1,0,c_white,_alph);
			draw_sprite_ext(sprt_UI_Arrow, 0, _cx + scr_round(_textW/2) + arrowSpace, _cy, 1,1,0,c_white,_alph);
		}
	}
}