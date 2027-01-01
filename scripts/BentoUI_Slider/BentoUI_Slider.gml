function BentoUI_Slider(_reference, _valueMin, _valueMax, _valueStep = 1, _handleWidthMin = 1, _clickToSet = true, _useFocus = true, _clickFunc = undefined, _width, _height, _rawText = [], _creatorUI, _parent = other) : BentoUI_Element(_width, _height, _rawText, _creatorUI, _parent) constructor
{
	var _cfunc = _clickFunc ?? function(_oldValue, _newValue) {};
	clickFunc = method(self, _cfunc);
	
	BentoSetButton(BENTO_BUTTON_ALWAYS);
	BentoFocusSetEnclose(BENTO_ENCLOSE_NAVIGATION);
	BentoSetHoldBlocksDragScroll(true);
	
	reference = _reference;
	valueMin = _valueMin;
	valueMax = _valueMax;
	valueStep = _valueStep;
	handleWidthMin = _handleWidthMin;
	clickToSet = _clickToSet;
	useFocus = _useFocus;
	if(!useFocus)
	{
		BentoSetNavigationEnable(false, true);
	}
	
	handleHover = false;
	handleHold  = false;
	ignoreAnim = false;
	
	onSelect = function()
	{
		audio_stop_sound(snd_MenuTick);
		audio_play_sound(snd_MenuTick,0,false);
	}
	
	stepFunc = function(_oldValue, _newValue)
	{
		BentoRefSet(reference, _newValue);
		
		audio_stop_sound(snd_MenuTick_Small);
		audio_play_sound(snd_MenuTick_Small,0,false);
	}
	
	eventStep = function()
	{
		var canClick = (!BentoAnimGetPlaying() || ignoreAnim);
		
		var _value = BentoRefGet(reference);
		
		var _stepCount   = ceil((valueMax - valueMin) / valueStep);
		var _handleStep  = min(_stepCount, floor((_value - valueMin) / valueStep));
		var _handleWidth = max(handleWidthMin, bentoWidth / _stepCount);
		var _stepWidth   = (bentoWidth - _handleWidth) / _stepCount;
		var _handleLeft  = bentoLeft + _stepWidth*_handleStep;
		var _handleRight = _handleLeft + _handleWidth;
		
		if(BentoUsingPointer(creatorUI.environment))
		{
			if(BentoGetFocused()) { BentoFocusClose(); }
			
			handleHover = (BentoCursorGetHover() && (BentoCursorGetX() > _handleLeft) && (BentoCursorGetX() < _handleRight));
			
			var _set = false;
			
			if(handleHover)
			{
				if(BentoPrimaryGetPress() && canClick)
				{
					handleHold = true;
				}
			}
			else if(clickToSet && BentoPrimaryGetClick() && canClick)
			{
				_set = true;
			}
			
			if(handleHold && BentoPrimaryGetHold() && canClick)
			{
				_set = true;
			}
			
			if(_set)
			{
				handleHover = true;
				_handleStep = scr_round((BentoCursorGetX() - _handleWidth/2 - bentoLeft) / _stepWidth);
			}
			
			if(!BentoPrimaryGetHold() || !canClick)
			{
				handleHold = false;
			}
		}
		else if(BentoUsingNavigation(creatorUI.environment))
		{
			handleHover = (BentoCursorGetHover() && (!useFocus || BentoGetFocused()) && canClick);
			handleHold = false;
			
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
			
			if(handleHover)
			{
				if(BentoCursorGetHover() && BentoCursorGetDX(0.3) != 0)
				{
					_handleStep += sign(BentoCursorGetDX());
				}
			}
		}
		
		if(BentoCursorGetEnterByPlayer())
		{
			onSelect();
		}
		
		var _newValue = clamp(valueStep*_handleStep + valueMin, valueMin, valueMax);
		if(_newValue != _value)
		{
			stepFunc(_value, _newValue);
			clickFunc(_value, _newValue);
		}
	}
	
	getText = function(n)
	{
		return string(n);
	}
	
	sprtOuter = sprt_UI_SliderOuter;
	sprtInd = 1;
	sprtAlpha = 0.75;
	sprtSelectInd = 0;
	sprtSelectAlpha = 0.85;
	sprtInner = sprt_UI_SliderInner;
	innerShrinkX = 0;
	innerShrinkY = 1;
	arrowSpace = 9;
	
	eventDraw = function()
	{
		var _x = bentoLeft,
			_y = bentoTop,
			_alph = image_alpha,
			_hover = BentoCursorGetHover();
		
		if(sprite_exists(sprtOuter))
		{
			var _ind = sprtInd,
				_alph2 = sprtAlpha * _alph;
			if(_hover)
			{
				_ind = sprtSelectInd;
				_alph2 = sprtSelectAlpha * _alph;
			}
			
			var _ww = max(bentoWidth, sprite_get_width(sprtOuter)),
				_hh = max(bentoHeight, sprite_get_height(sprtOuter)),
				_xx = _x+bentoWidth/2-_ww/2,
				_yy = _y+bentoHeight/2-_hh/2;
			draw_sprite_stretched_ext(sprtOuter,_ind, _xx,_yy, _ww,_hh, c_white,_alph2);
		}
		
		var _value = BentoRefGet(reference);
		var _stepCount = ceil((valueMax - valueMin) / valueStep);
		var _handleStep = min(_stepCount, floor((_value - valueMin) / valueStep));
		//var _handleWidth = max(handleWidthMin, bentoWidth / _stepCount);
		//var _handleLeft  = bentoLeft + innerShrinkX + _handleStep*((bentoWidth - _handleWidth - 2*innerShrinkX) / _stepCount);
		var _handleWidth = _handleStep * max(handleWidthMin, bentoWidth / _stepCount) - innerShrinkX*2;
		var _handleLeft = bentoLeft + innerShrinkX;
		
		if(sprite_exists(sprtInner))
		{
			var _alph2 = sprtAlpha * _alph;
			if(_hover)
			{
				_alph2 = sprtSelectAlpha * _alph;
			}
			
			var _hh = max(bentoHeight, sprite_get_height(sprtInner)),
				_yy = _y+bentoHeight/2-_hh/2;
			draw_sprite_stretched_ext(sprtInner,0, _handleLeft,_yy+innerShrinkY, _handleWidth,_hh-innerShrinkY*2, c_white,_alph2);
		}
		
		drawText(_value, textColor);
		
		if(_hover && (!useFocus || (useFocus && BentoGetFocused()) || BentoUsingPointer(creatorUI.environment)))
		{
			var _cy = floor(_y + bentoHeight/2);
			draw_sprite_ext(sprt_UI_Arrow, 0, bentoLeft + arrowSpace, _cy, -1,1,0,c_white,_alph);
			draw_sprite_ext(sprt_UI_Arrow, 0, bentoRight - arrowSpace, _cy, 1,1,0,c_white,_alph);
		}
	}
}