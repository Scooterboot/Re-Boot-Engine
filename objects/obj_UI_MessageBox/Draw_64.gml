
if(messageAlpha > 0)
{
	var ww = global.resWidth,
		hh = global.resHeight;
	
	surface_set_target(obj_Display.surfUI);
	bm_set_UIBlend1();
	
	switch (messageType)
	{
		case Message.Item:
		{
			if(!surface_exists(surf))
			{
				surf = surface_create(ww,hh);
			}
			if(surface_exists(surf))
			{
				if(surface_get_width(surf) != ww)
				{
					surface_resize(surf,ww,hh);
				}
				
				surface_set_target(surf);
				draw_clear_alpha(c_black,0);
				
				var _headScrib = scribble(header)
					.starting_format(font_get_name(fnt_Menu),c_yellow)
					.align(fa_center,fa_top);
				
				var _descScrib = scribble(description)
					.starting_format(font_get_name(fnt_GUI_Small),c_white)
					.align(fa_center,fa_top);
				
				var str2W = _descScrib.get_width(),
					boxW = sprite_get_width(sprt_UI_MessageBox),
					str2H = _descScrib.get_height(),
					boxH = sprite_get_height(sprt_UI_MessageBox),
					boxH2 = 34;
				
				var fWidth = max(boxW,str2W+56),
					scaleW = fWidth/boxW,
					offX = sprite_get_xoffset(sprt_UI_MessageBox) * scaleW,
					fHeight = lerp(boxH2,max(boxH,str2H+20),messageAlpha),
					fHeight2 = max(boxH,str2H+20)/2,
					scaleH = fHeight/boxH,
					offY = sprite_get_yoffset(sprt_UI_MessageBox) * scaleH;
				
				draw_sprite_stretched_ext(sprt_UI_MessageBox, 0, (ww/2)-offX, (hh/2)-offY, fWidth, fHeight, c_white, 1);
				
				var _btnScrib = scribble(button)
					.starting_format(font_get_name(fnt_GUI_Small),c_white)
					.align(fa_left,fa_bottom)
					.blend(c_white, buttonAlpha),
					_btnSW = _btnScrib.get_width(),
					_btnSH = _btnScrib.get_height();
				
				var _btnBG = sprt_UI_MessageBox_ButtonPrompt,
					_xscale = (_btnSW+37) / sprite_get_width(_btnBG),
					_yscale = (_btnSH+2) / sprite_get_height(_btnBG);
				
				draw_sprite_ext(_btnBG, 0, (ww/2), (hh/2)+(fHeight/2) + 4, _xscale, _yscale, 0, c_white, 1);
				_btnScrib.draw((ww/2)-(_btnSW/2), (hh/2)+(fHeight/2) + 3);
				
				draw_scribble_shadow(_headScrib, (ww/2), (hh/2)-fHeight2+4,c_yellow);
				draw_scribble_shadow(_descScrib, (ww/2), (hh/2)+fHeight2-4-str2H);
				
				surface_reset_target();
				
				draw_surface_ext(surf,0,0,1,1,0,c_white,messageAlpha);
			}
			
			break;
		}
		case Message.Expansion:
		{
			var _headScrib = scribble(header)
				.starting_format(font_get_name(fnt_GUI),c_white)
				.align(fa_center,fa_top);
			
			var _descScrib = scribble(description)
				.starting_format(font_get_name(fnt_GUI_Small),c_white)
				.align(fa_center,fa_top);
			
			var orderYDiff = 20*order;
			draw_scribble_shadow(_headScrib, (ww/2), (hh/3)+orderYDiff-_headScrib.get_height(),,messageAlpha,,messageAlpha);
			draw_scribble_shadow(_descScrib, (ww/2), (hh/3)+orderYDiff,,messageAlpha,,messageAlpha);
			
			break;
		}
		case Message.Simple:
		{
			var _scrib = scribble(header)
				.starting_format(font_get_name(fnt_GUI),c_white)
				.align(fa_center,fa_middle);
			
			var orderYDiff = 16*order;
			draw_scribble_shadow(_scrib, (ww/2), (hh/4)+orderYDiff,,messageAlpha,,messageAlpha);
			break;
		}
	}
	
	bm_reset();
	surface_reset_target();
}
