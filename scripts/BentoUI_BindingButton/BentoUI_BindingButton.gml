function BentoUI_BindingButton(_verb, _alt, _forGamepad, _width, _height, _rawText = [], _creatorUI, _parent = other) : BentoUI_Button(undefined, _width, _height, _rawText, _creatorUI, _parent) constructor
{
	inputVerb = _verb;
	inputAlt = _alt;
	forGamepad = _forGamepad;
	
	imgIndex = 0;
	
	eventDraw = function()
	{
		var _x = bentoLeft,
			_y = bentoTop,
			_alph = image_alpha;
		
		if(sprite_exists(sprt))
		{
			var _ind = sprtInd,
				_alph2 = sprtAlpha * _alph;
			if(BentoCursorGetHover())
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
		
		var _binding = InputBindingGet(forGamepad, inputVerb, inputAlt),
			_icon = InputIconGetDirect(_binding, forGamepad, global.gamepadType);
		if(is_struct(_icon))
		{
			var _ind = _icon.imageIndex;
			if(is_undefined(_ind))
			{
				//var _imgSpd = __scribble_image_speed_get(_icon.spriteIndex) * SCRIBBLE_DEFAULT_SPRITE_SPEED;
				//imgIndex = scr_wrap(imgIndex + _imgSpd, 0, sprite_get_number(_icon.spriteIndex));
				//_ind = imgIndex;
				_ind = 0;
			}
			
			draw_sprite_ext(_icon.spriteIndex,_ind, floor(_x+bentoWidth/2),floor(_y+bentoHeight/2) - 1, 1,1,0,c_white,_alph);
		}
	}
}