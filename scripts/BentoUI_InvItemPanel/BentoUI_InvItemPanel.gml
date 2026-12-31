function BentoUI_InvItemPanel(_dir, _iconSprt, _iconInd, _rawText = [], _creatorUI, _parent = other) : BentoUI_Element(76, 7, _rawText, _creatorUI, _parent) constructor
{
	BentoLayoutSetMaxSize(76, infinity);
	
	dir = _dir;
	if(dir == -1)
	{
		BentoLayoutSetPaddingExt(0,8,3,0);
	}
	else
	{
		BentoLayoutSetPaddingExt(3,8,0,0);
	}
	BentoLayoutSetGutter(0, 1);
	BentoLayoutList(BENTO_AXIS_Y, 0, 0);
	
	icon = _iconSprt;
	iconInd = _iconInd;
	
	eventDraw = function()
	{
		var _scrib = ScribbleJr(getText(0), (dir == -1) ? fa_right : fa_left, fa_top, fnt_GUI_Small);
		
		var _sprt = sprt_UI_InvItem_Header,
			_x = (dir == -1) ? bentoRight : bentoLeft;
		draw_sprite_ext(_sprt,0, _x,bentoTop, bentoWidth/sprite_get_width(_sprt)*dir,1,0, c_white,1);
		
		if(bentoHeight > 9)
		{
			_sprt = sprt_UI_InvItem_Header_ListSide;
			draw_sprite_ext(_sprt,0, _x,bentoTop+4, dir,(bentoHeight-4)/sprite_get_height(_sprt),0, c_white,1);
		}
		
		_sprt = sprt_UI_InvItem_Header_TextBG;
		_x = (dir == -1) ? bentoRight-2 : bentoLeft+2;
		draw_sprite_ext(_sprt,0, _x,bentoTop+1, (_scrib.GetWidth()+sprite_get_width(_sprt)*2)/sprite_get_width(_sprt)*dir,1,0, c_white,1);
		
		_x = (dir == -1) ? bentoRight-7 : bentoLeft+2;
		draw_sprite_ext(icon,iconInd, _x,bentoTop+1, 1,1,0, c_white,1);
		
		_x = (dir == -1) ? bentoRight-8 : bentoLeft+9;
		_scrib.Draw(_x, bentoTop, make_colour_rgb(8,20,17), 1);
	}
}