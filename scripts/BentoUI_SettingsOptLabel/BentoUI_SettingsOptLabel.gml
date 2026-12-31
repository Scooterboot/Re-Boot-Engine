function BentoUI_SettingsOptLabel(_width, _height = 9, _rawText = [], _creatorUI, _parent = other) : BentoUI_Element(_width, _height, _rawText, _creatorUI, _parent) constructor
{
	textFont = fnt_Menu;
	
	eventDraw = function()
	{
		var _x = bentoLeft,
			_y = bentoTop,
			_w = bentoWidth,
			_h = bentoHeight,
			_cx = _x + floor(_w/2),
			_cy = _y + floor(_h/2);
		
		var _text = getText(0);
		draw_set_font(textFont);
		var _textW = string_width(_text);
		
		var _midSprt = sprt_UI_TextLabel_Middle,
			_midW = sprite_get_width(_midSprt),
			_totalW = _textW + _midW;
		
		draw_sprite_ext(_midSprt, 0, _cx, _y+_h, _totalW/_midW, 1, 0, c_white, image_alpha);
		
		var _sideSprt = sprt_UI_TextLabel_Side,
			_sideW = sprite_get_width(_sideSprt),
			_sideScale = ((_w-_totalW)/2)/_sideW;
		
		draw_sprite_ext(_sideSprt, 0, _x, _y+_h, _sideScale, 1, 0, c_white, image_alpha);
		draw_sprite_ext(_sideSprt, 0, _x+_w, _y+_h, -_sideScale, 1, 0, c_white, image_alpha);
		
		draw_set_alpha(image_alpha);
		draw_set_colour(make_colour_rgb(8,20,17));
		draw_set_align(fa_center, fa_middle);
		
		draw_text(_cx,_cy,_text);
		
		draw_set_alpha(1);
		draw_set_colour(c_white);
	}
}