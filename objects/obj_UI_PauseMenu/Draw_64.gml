
var flag = false;
with(obj_UI_SettingsMenu_Parent)
{
	if(screenFade >= 1)
	{
		flag = true;
	}
}
if(screenFade > 0 && instance_exists(obj_Player) && (!instance_exists(obj_UI_SettingsMenu_Parent) || !flag))
{
	var ww = global.resWidth,
		hh = global.resHeight;
	var _p = obj_Player;
	
	if(!surface_exists(pauseSurf))
	{
		pauseSurf = surface_create(ww, hh);
	}
	if(surface_exists(pauseSurf))
	{
		if(surface_get_width(pauseSurf) != ww)
		{
			surface_resize(pauseSurf, ww, hh);
		}
	
		surface_set_target(pauseSurf);
		draw_clear_alpha(c_black,0);
		
		bm_set_UIBlend1();
		
		draw_sprite_ext(sprt_UI_PauseHelm_Top,0, ww/2,0, 1,1,0, c_white,1);
		draw_sprite_ext(sprt_UI_PauseHelm_Bottom,0, ww/2,hh, 1,1,0, c_white,1);
		
		BentoDrawClear(,0.5);
		
		#region Map Screen
		if(currentScreen == PauseScreen.Map)
		{
			var msSizeW = global.mapSquareSizeW,
				msSizeH = global.mapSquareSizeH;
			
			var mx = scr_round(ww/2 - mapX),
				my = scr_round(hh/2 - mapY);
			
			var bgx = -msSizeW + scr_wrap(mx,0,msSizeW),
				bgy = -msSizeH + scr_wrap(my,0,msSizeH);
			draw_sprite_stretched_ext(sprt_HUD_MapBase,0,bgx,bgy,ww+(msSizeW*2),hh+(msSizeH*2),c_white,0.5);
			
			if(global.rmMapArea != noone)
			{
				obj_Map.DrawMap(global.rmMapArea, 0,0,global.resWidth,global.resHeight, -scr_round(mx),-scr_round(my));
			}
			
			var pX = mx + obj_Map.playerMapX * msSizeW + (msSizeW/2),
				pY = my + obj_Map.playerMapY * msSizeH + (msSizeH/2);
			
			pMapIconFrameCounter++;
			if(pMapIconFrameCounter > pMapIconNumSeq[pMapIconFrame])
			{
				pMapIconFrame = scr_wrap(pMapIconFrame+1,0,array_length(pMapIconSeq));
				pMapIconFrameCounter = 0;
			}
			
			draw_sprite_ext(sprt_MapIcon_Player,pMapIconSeq[pMapIconFrame],scr_round(pX),scr_round(pY),1,1,0,c_white,1);
		}
		#endregion
		#region Inventory Screen
		if(currentScreen == PauseScreen.Inventory)
		{
			BentoDrawClear(,0.5);
			
			bm_set(bm_add);
			gpu_set_colourwriteenable(1,1,1,0);
			draw_sprite_ext(sprt_UI_Inventory_BG,0, ww/2,hh/2, 1,1,0, c_white,1);
			gpu_set_colourwriteenable(1,1,1,1);
			bm_set_UIBlend1();
			
			self.DrawInvPlayer(ww/2, hh/2);
		}
		#endregion
		#region Settings Screen
		if(currentScreen == PauseScreen.Settings)
		{
			
		}
		#endregion
		#region Logbook Screen
		if(currentScreen == PauseScreen.Logbook)
		{
			
		}
		#endregion
		
		BentoEnvironmentDraw(environment);
		
		#region Screen Select
		if(screenSelectAnim > 0)
		{
			draw_set_color(c_black);
			
			var anim = clamp(screenSelectAnim,0,1);
			anim = power(anim, 0.5);
			var x1 = scr_round(ww/2),
				y1 = scr_round((hh/2)*anim),
				x2 = scr_round(ww-(ww/2)*anim),
				y2 = scr_round(hh/2),
				x3 = scr_round(ww/2),
				y3 = scr_round(hh-(hh/2)*anim),
				x4 = scr_round((ww/2)*anim),
				y4 = scr_round(hh/2);
			
			var shift = 5;
			y1 += shift;
			y2 += shift;
			y3 += shift;
			y4 += shift;
			
			draw_triangle(x1,y1,x1-ww,y1-ww,x1+ww,y1-ww,false);
			draw_triangle(x2-1,y2-1,x2+ww-2,y2-ww-1,x2+ww-2,y2+ww,false);
			draw_triangle(x3-1,y3-2,x3-ww,y3+ww-1,x3+ww,y3+ww,false);
			draw_triangle(x4,y4-1,x4-ww,y4-ww-1,x4-ww,y4+ww,false);
			
			draw_sprite(sprt_UI_SelectArrows,4*(currentScreen == PauseScreen.Map),x1,y1);
			draw_sprite(sprt_UI_SelectIcons,4*(currentScreen == PauseScreen.Map),x1,y1-55);
			
			draw_sprite(sprt_UI_SelectArrows,1+4*(currentScreen == PauseScreen.Inventory),x2,y2);
			draw_sprite(sprt_UI_SelectIcons,1+4*(currentScreen == PauseScreen.Inventory),x2+55,y2);
			
			draw_sprite(sprt_UI_SelectArrows,2+4*(currentScreen == PauseScreen.Settings),x3,y3);
			draw_sprite(sprt_UI_SelectIcons,2+4*(currentScreen == PauseScreen.Settings),x3,y3+55);
			
			draw_sprite(sprt_UI_SelectArrows,3+4*(currentScreen == PauseScreen.Logbook),x4,y4);
			draw_sprite(sprt_UI_SelectIcons,3+4*(currentScreen == PauseScreen.Logbook),x4-55,y4);
		}
		#endregion
		
		var _textOutlineCol = make_colour_rgb(29,33,45);
		var ydif = scr_floor(7 * (1-screenFade));
		#region Header
			
			// Header base
			var cw = 24;
			var hh2 = sprite_get_height(sprt_UI_Header);
			draw_sprite_stretched_ext(sprt_UI_Header,0, (ww-global.ogResWidth)/2-cw,-ydif, global.ogResWidth+cw*2, hh2, c_white,1);
			
			// Energy & ammo numbers
			var _headStr = energyStatText+" "+string(_p.energy)+"/"+string(_p.energyMax);
			var _scribJr = ScribbleJrExt(_headStr, fa_left, fa_top, fnt_GUI);
			
			var _heWidth = _scribJr.GetWidth();
			
			var _mIcon = sprt_HUD_AmmoIcon_Missile,
				_mWidth = _heWidth+12,
				_mScrib = undefined;
			if(_p.hasItem[Item.Missile])
			{
				_heWidth += 12+sprite_get_width(_mIcon)+2;
				
				_mScrib = ScribbleJrExt(string(_p.missileStat)+"/"+string(_p.missileMax), fa_left, fa_top, fnt_GUI);
				_heWidth += _mScrib.GetWidth();
			}
			var _sMIcon = sprt_HUD_AmmoIcon_SuperMissile,
				_sMWidth = _heWidth+12,
				_sMScrib = undefined;
			if(_p.hasItem[Item.SuperMissile])
			{
				_heWidth += 12+sprite_get_width(_sMIcon)+2;
				
				_sMScrib = ScribbleJrExt(string(_p.superMissileStat)+"/"+string(_p.superMissileMax), fa_left, fa_top, fnt_GUI);
				_heWidth += _sMScrib.GetWidth();
			}
			var _pIcon = sprt_HUD_AmmoIcon_PowerBomb,
				_pWidth = _heWidth+12,
				_pScrib = undefined;
			if(_p.hasItem[Item.PowerBomb])
			{
				_heWidth += 12+sprite_get_width(_pIcon)+2;
				
				_pScrib = ScribbleJrExt(string(_p.powerBombStat)+"/"+string(_p.powerBombMax), fa_left, fa_top, fnt_GUI);
				_heWidth += _pScrib.GetWidth();
			}
			
			var _baseW = (ww-_heWidth)/2;
			draw_ScribbleJr_outline(_scribJr, _baseW, 3-ydif,,,_textOutlineCol);
			
			if(!is_undefined(_mScrib))
			{
				draw_sprite_ext(_mIcon,0, _baseW+_mWidth+sprite_get_xoffset(_mIcon), 2-ydif+sprite_get_yoffset(_mIcon), 1,1,0, c_white,1);
				draw_ScribbleJr_outline(_mScrib, _baseW+_mWidth+sprite_get_width(_mIcon)+2, 3-ydif,,,_textOutlineCol);
			}
			if(!is_undefined(_sMScrib))
			{
				draw_sprite_ext(_sMIcon,0, _baseW+_sMWidth+sprite_get_xoffset(_sMIcon), 2-ydif+sprite_get_yoffset(_sMIcon), 1,1,0, c_white,1);
				draw_ScribbleJr_outline(_sMScrib, _baseW+_sMWidth+sprite_get_width(_sMIcon)+2, 3-ydif,,,_textOutlineCol);
			}
			if(!is_undefined(_pScrib))
			{
				draw_sprite_ext(_pIcon,0, _baseW+_pWidth+sprite_get_xoffset(_pIcon), 2-ydif+sprite_get_yoffset(_pIcon), 1,1,0, c_white,1);
				draw_ScribbleJr_outline(_pScrib, _baseW+_pWidth+sprite_get_width(_pIcon)+2, 3-ydif,,,_textOutlineCol);
			}
			
			// Second header part
			var hw = 150;
			if(currentScreen != PauseScreen.Inventory)
			{
				_headStr = headerText[currentScreen];
				if(currentScreen == PauseScreen.Map && global.rmMapArea != noone)
				{
					_headStr = string_upper(global.rmMapArea.name);
				}
				
				_scribJr = ScribbleJrExt(_headStr, fa_center, fa_top, fnt_Menu);
				hw = max(44+_scribJr.GetWidth(), 150);
			}
			draw_sprite_stretched_ext(sprt_UI_PauseHeader,0, (ww-hw)/2,hh2-1-ydif, hw, hh2, c_white,1);
			if(currentScreen != PauseScreen.Inventory)
			{
				draw_ScribbleJr_outline(_scribJr, scr_round(ww/2), hh2+1-ydif,,,_textOutlineCol);
			}
			else
			{
				draw_sprite_ext(sprt_UI_Inventory_Text,0, ww/2,hh2+1-ydif, 1,1,0, c_white,1);
			}
			
		#endregion
		#region Footer
			
			// Footer base
			hh2 = sprite_get_height(sprt_UI_Footer);
			draw_sprite_stretched_ext(sprt_UI_Footer,0, (ww-global.ogResWidth)/2-cw,hh-hh2+ydif, global.ogResWidth+cw*2, hh2, c_white,1);
			
			// Input legend
			var _footStr = footerText[currentScreen];
			if(screenSelect)
			{
				_footStr = footerText[4];
			}
			
			var _scrib = scribble(_footStr)
			.starting_format(font_get_name(fnt_GUI_Small),c_white)
			.align(fa_center,fa_bottom);
			
			draw_scribble_shadow(_scrib, scr_round(ww/2), scr_round(hh)+ydif);
			
			// Playtime indicator
			var second = floor(global.currentPlayTime);
			var minute = floor(second / 60);
			var hour = floor(minute / 60);
			while(second >= 60)
			{
				second -= 60;
			}
			while(minute >= 60)
			{
				minute -= 60;
			}
			var tStr = string_format(hour,2,0)+":"+string_format(minute,2,0)+":"+string_format(second,2,0);
			tStr = string_replace_all(tStr," ","0");
			
			_scribJr = ScribbleJr(tStr,fa_left,fa_bottom,fnt_GUI_Small);
			
			var _pFoot = sprt_UI_PauseFooter,
				_clock = sprt_UI_Clock;
			
			var _lEdge = (ww-global.ogResWidth)/2,
				_timeW = sprite_get_width(_clock)+2+_scribJr.GetWidth(),
				_footW = max(_timeW+21*2, sprite_get_width(_pFoot));
			draw_sprite_ext(_pFoot,0, _lEdge,hh-hh2+ydif, _footW/sprite_get_width(_pFoot),1,0, c_white,1);
			
			draw_sprite_ext(_clock,0, _lEdge+(_footW-_timeW)/2,hh-hh2-1+ydif, 1,1,0, c_white,1);
			
			_scribJr.Draw(_lEdge+(_footW-_timeW)/2+2+sprite_get_width(_clock), hh-hh2+2+ydif);
			
			// Item percent indicator
			var percent = (ds_list_size(global.collectedItemList) / global.totalItems) * 100;
			var pStr = string_format(percent,2,0)+"%";
			pStr = string_replace_all(pStr," ","0");
			pStr = itemPercText+pStr;
			
			_scribJr = ScribbleJr(pStr,fa_center,fa_bottom,fnt_GUI_Small);
			
			var _rEdge = (ww+global.ogResWidth)/2;
			_footW = max(_scribJr.GetWidth()+21*2, sprite_get_width(_pFoot));
			draw_sprite_ext(_pFoot,0, _rEdge,hh-hh2+ydif, -_footW/sprite_get_width(_pFoot),1,0, c_white,1);
			
			_scribJr.Draw(_rEdge-(_footW/2), hh-hh2+2+ydif);
			
		#endregion
		
		bm_reset();
		surface_reset_target();
		
		surface_set_target(obj_Display.surfUI);
		bm_set_UIBlend1();
		draw_surface_ext(pauseSurf, 0,0,1,1,0,c_white,screenFade);
		bm_reset();
		surface_reset_target();
	}
}

if(loadFade > 0)
{
	surface_set_target(obj_Display.surfUI);
	bm_set_UIBlend1();
	
	BentoDrawClear(, loadFade);
	
	bm_reset();
	surface_reset_target();
}