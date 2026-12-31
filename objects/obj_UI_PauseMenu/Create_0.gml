// Inherit the parent event
event_inherited();

pause = false;
isPaused = false;
unpause = true;
prevPauseState = PauseState.None;

loadGame = false;
gameLoaded = false;
loadFade = 0;
endGame = false;
gameEnded = false;

enum PauseScreen
{
	Map,
	Inventory,
	Settings,
	Logbook
}
currentScreen = PauseScreen.Map;
screenSelect = false;
screenSelectAnim = 0;

pauseMenuEnviro = "pause menu environment";
environment = undefined;

pauseSurf = noone;
appBlurSurf = noone;

headerTextRaw = [
"UNKNOWN AREA",
"INVENTORY",
"SETTINGS",
"LOG BOOK"];
energyStatText = "ENERGY";
itemPercText = "ITEMS: ";

footerTextRaw = [
"${MenuAccept_0} - Place Marker   ${MenuTertiary_0} - World Map   ${MenuSecondary_0} - Menu Switch   ${Start}/${MenuCancel_0} - Resume",
"${MenuAccept_0} - Toggle Ability   ${MenuTertiary_0} - Ability Info   ${MenuSecondary_0} - Menu Switch   ${Start}/${MenuCancel_0} - Resume",
"${MenuAccept_0} - Select  ${MenuSecondary_0} - Menu Switch   ${Start}/${MenuCancel_0} - Resume",
"${MenuAccept_0} - Select  ${MenuSecondary_0} - Menu Switch   ${Start}/${MenuCancel_0} - Resume",
"${MenuMove} - Choose Menu   ${MenuAccept_0}/${MenuCancel_0}/${MenuSecondary_0} - Cancel   ${Start} - Resume"];

#region Map screen

mapX = 0;
mapY = 0;
mapMoveVelX = 0;
mapMoveVelY = 0;

pMapIconFrame = 0;
pMapIconFrameCounter = 0;
pMapIconSeq =		[0,1,2,3,4,3,2,1];
pMapIconNumSeq =	[12,8,6,4,16,2,3,4];

#endregion
#region Inventory screen

enum InvPanel
{
	Visor,
	Beam,
	Equip,
	
	Suit,
	Mobility,
	Morph,
	
	_Length
}

invPanelHeader[InvPanel.Visor] =	[sprt_UI_InvItem_Header_IconsL,0,"VISOR"];
invPanelHeader[InvPanel.Beam] =		[sprt_UI_InvItem_Header_IconsL,1,"BEAM"];
invPanelHeader[InvPanel.Equip] =	[sprt_UI_InvItem_Header_IconsL,2,"GEAR"];

invPanelHeader[InvPanel.Suit] =		[sprt_UI_InvItem_Header_IconsR,0,"SUIT"];
invPanelHeader[InvPanel.Mobility] =	[sprt_UI_InvItem_Header_IconsR,1,"KINETIC"];
invPanelHeader[InvPanel.Morph] =	[sprt_UI_InvItem_Header_IconsR,2,"MORPH"];

invItemList[InvPanel.Visor] = [
[Item.ScanVisor,	"SCAN VISOR"],
[Item.XRayVisor,	"X-RAY VISOR"]
];
invItemList[InvPanel.Beam] = [
[Item.ChargeBeam,	"CHARGE BEAM"],
[Item.IceBeam,		"ICE BEAM"],
[Item.WaveBeam,		"WAVE BEAM"],
[Item.Spazer,		"SPAZER"],
[Item.PlasmaBeam,	"PLASMA BEAM"]
];
invItemList[InvPanel.Equip] = [
[Item.Missile,		"MISSILE"],
[Item.SuperMissile,	"SUPER MISSILE"],
[Item.PowerBomb,	"POWER BOMB"],
[Item.GrappleBeam,	"GRAPPLE BEAM"],
[Item.GravGrapple,	"GRAVITY COIL"]
];

invItemList[InvPanel.Suit] = [
[Item.VariaSuit,	"VARIA SUIT"],
[Item.GravitySuit,	"GRAVITY SUIT"]
];
invItemList[InvPanel.Mobility] = [
[Item.PowerGrip,	"POWER GRIP"],
[Item.HydroBoost,	"HYDRO BOOST"],
[Item.AccelDash,	"ACCEL DASH"],
[Item.SpeedBooster,	"SPEED BOOSTER"],
[Item.ChainSpark,	"CHAIN SPARK"],
[Item.HiJump,		"HI-JUMP BOOTS"],
[Item.SpaceJump,	"SPACE JUMP"],
[Item.ScrewAttack,	"SCREW ATTACK"]
];
invItemList[InvPanel.Morph] = [
[Item.MorphBall,	"MORPH BALL"],
[Item.MBBomb,		"M.B. BOMB"],
[Item.SpringBall,	"SPRING BALL"],
[Item.BoostBall,	"BOOST BALL"],
[Item.MagniBall,	"MAGNI BALL"],
[Item.SpiderBall,	"SPIDER BALL"]
];

toggledItem = false;
selectedInvItemEle = undefined;

inventoryLayer = "inventory menu";
#region CreateInventoryMenu
function CreateInventoryMenu()
{
	var ww = global.resWidth,
		hh = global.resHeight,
		this = id,
		p = obj_Player;
	
	var _mainLayer = BentoLayerCreate(inventoryLayer, environment);
	
	var _leftSideEle = new BentoUI_Spacer(_mainLayer);
	with(_leftSideEle)
	{
		BentoSetPosition((ww-global.ogResWidth)/2 + 2, 13);
		BentoLayoutSetSize(76, hh-34);
		BentoLayoutList(BENTO_AXIS_Y, 0, 0.5);
	}
	var _rightSideEle = new BentoUI_Spacer(_mainLayer);
	with(_rightSideEle)
	{
		BentoSetPosition((ww+global.ogResWidth)/2 - 78, 13);
		BentoLayoutSetSize(76, hh-34);
		BentoLayoutList(BENTO_AXIS_Y, 1, 0.5);
	}
	
	for(var k = 0; k < 2; k++)
	{
		var _dir = (k <= 0) ? 1 : -1;
		var _sideEle = (_dir == 1) ? _leftSideEle : _rightSideEle;
		var _start = (_dir == 1) ? InvPanel.Visor : InvPanel.Suit,
			_end = (_dir == 1) ? InvPanel.Equip : InvPanel.Morph;
		
		var _num = 1,
			_height = 0;
		var _topBtn = undefined,
			_botBtn = undefined;
		for(var i = _start; i <= _end; i++)
		{
			var _panelHead = invPanelHeader[i],
				_pHSprt = _panelHead[0],
				_pHInd = _panelHead[1],
				_pHName = _panelHead[2];
			var _panel = new BentoUI_InvItemPanel(_dir, _pHSprt, _pHInd, _pHName, this, _sideEle);
			_height += 7;
		
			var _itemList = invItemList[i];
			for(var j = 0, jlen = array_length(_itemList); j < jlen; j++)
			{
				var _itemInd = _itemList[j][0],
					_itemName = _itemList[j][1];
			
				if(p.hasItem[_itemInd])
				{
					var _btn = new BentoUI_InvItemButton(_dir, _itemInd, _itemName, this, _panel);
					BentoSetNavigationWrap(true, false, _btn);
					if(is_undefined(_topBtn))
					{
						_topBtn = _btn;
					}
					if(_btn != _topBtn)
					{
						_botBtn = _btn;
					}
					
					_height += 10;
				}
			}
		
			_num++;
		}
		var _gut = abs((hh-34 - _height) / _num);
		BentoLayoutSetGutter(0, _gut, _sideEle);
		
		if(!is_undefined(_topBtn) && !is_undefined(_botBtn))
		{
			BentoNavigationLinkY(_botBtn,_topBtn);
		}
	}
}
#endregion

playerInvSurf = noone;

enum InvPlayerGlowInd
{
	Suit,
	Visor,
	Torso,
	Cannon,
	Hand,
	Boots1,
	Boots2,
	Torso_Boots
}
prevGlowInd = -1;

prevItemInd = -1;
prevPanelInd = -1;

playerGlowSurf = noone;
playerGlowSurf2 = noone;

playerGlowY = 0;
playerFlashAlpha = 1;

playerLineY[InvPlayerGlowInd.Suit] = [30, -38];
playerLineY[InvPlayerGlowInd.Visor] = [30, -46];
playerLineY[InvPlayerGlowInd.Torso] = [30, -22];
playerLineY[InvPlayerGlowInd.Cannon] = [30, 2];
playerLineY[InvPlayerGlowInd.Hand] = [30, -14];
playerLineY[InvPlayerGlowInd.Boots1] = [22, 26];
playerLineY[InvPlayerGlowInd.Boots2] = [22, 50];
playerLineY[InvPlayerGlowInd.Torso_Boots] = playerLineY[InvPlayerGlowInd.Torso];

#region DrawInvPlayer
function DrawInvPlayer(_x, _y)
{
	var ww = global.resWidth,
		hh = global.resHeight,
		_p = obj_Player;
	
	var _itemInd = -1;
	var _panelInd = -1;
	var _glowInd = -1;
	
	#region Item index
	
	if(is_struct(selectedInvItemEle) && is_instanceof(selectedInvItemEle, BentoUI_InvItemButton))
	{
		_itemInd = selectedInvItemEle.itemIndex;
	}
	
	#endregion
	#region Panel index
	
	if(_itemInd != -1)
	{
		for(var i = 0; i < InvPanel._Length; i++)
		{
			var _itemList = invItemList[i];
			for(var j = 0, jlen = array_length(_itemList); j < jlen; j++)
			{
				var _itemListInd = _itemList[j][0];
				if(_itemInd == _itemListInd)
				{
					_panelInd = i;
					break;
				}
			}
			if(_panelInd != -1)
			{
				break;
			}
		}
	}
	
	#endregion
	#region Glow/Line index
	
	if(_panelInd == InvPanel.Visor)
	{
		_glowInd = InvPlayerGlowInd.Visor;
	}
	if(_panelInd == InvPanel.Beam || _panelInd == InvPanel.Equip)
	{
		_glowInd = InvPlayerGlowInd.Cannon;
		if(_itemInd == Item.PowerBomb)
		{
			_glowInd = InvPlayerGlowInd.Torso;
		}
	}
	if(_panelInd == InvPanel.Suit)
	{
		_glowInd = InvPlayerGlowInd.Suit;
	}
	if(_panelInd == InvPanel.Mobility)
	{
		_glowInd = InvPlayerGlowInd.Torso_Boots;
		if(_itemInd == Item.PowerGrip)
		{
			_glowInd = InvPlayerGlowInd.Hand;
		}
		if(_itemInd == Item.SpeedBooster || _itemInd == Item.ChainSpark || _itemInd == Item.ScrewAttack)
		{
			_glowInd = InvPlayerGlowInd.Suit;
		}
		if(_itemInd == Item.HiJump)
		{
			_glowInd = InvPlayerGlowInd.Boots2;
		}
		if(_itemInd == Item.SpaceJump)
		{
			_glowInd = InvPlayerGlowInd.Boots1;
		}
	}
	if(_panelInd == InvPanel.Morph)
	{
		_glowInd = InvPlayerGlowInd.Torso;
	}
	
	#endregion
	
	draw_set_color(c_white);
	draw_set_alpha(1);
	
	if(is_struct(selectedInvItemEle) && _glowInd != -1)
	{
		var _side = -1;
		if(selectedInvItemEle.bentoX > ww/2)
		{
			_side = 1;
		}
		
		var _itemX = ((_side == -1) ? selectedInvItemEle.bentoRight : selectedInvItemEle.bentoLeft) - _side,
			_itemY = selectedInvItemEle.bentoTop + 2;
		
		var _playerX = _x + playerLineY[_glowInd][0]*_side,
			_playerY = _y + playerLineY[_glowInd][1];
		
		var _totWidth = (_side == -1) ? (_playerX - _itemX) : (_itemX - _playerX),
			_hLineW = scr_floor(_totWidth/2)-2;
		if(_itemY == _playerY)
		{
			_hLineW = scr_ceil(_totWidth/2);
		}
		else
		{
			var vLine = sprt_UI_InvLines_V,
				vLineHeight = sprite_get_height(vLine),
				vLineInd = 0,
				vLineX = _itemX - _hLineW*_side,
				vLineY = _itemY,
				vLineXScale = -_side,
				vLineYScale = (_playerY-_itemY+5) / vLineHeight;
			if(_itemY > _playerY)
			{
				vLineY = _itemY+5;
				vLineYScale = (_playerY-_itemY-5) / vLineHeight;
			}
			if(abs(_playerY-_itemY) < vLineHeight-5)
			{
				vLineYScale = sign(_playerY-_itemY);
				vLineInd = vLineHeight-5-abs(_playerY-_itemY);
			}
			draw_sprite_ext(vLine,vLineInd, vLineX,vLineY, vLineXScale,vLineYScale,0, c_white,1);
		}
		
		draw_sprite_ext(sprt_UI_InvLines_H,0, _itemX,_itemY, _hLineW/sprite_get_width(sprt_UI_InvLines_H)*-_side,1,0, c_white,1);
		draw_sprite_ext(sprt_UI_InvLines_H,0, _playerX,_playerY, _hLineW/sprite_get_width(sprt_UI_InvLines_H)*_side,1,0, c_white,1);
	}
	
	#region Base surface
	
	if(!surface_exists(playerInvSurf))
	{
		playerInvSurf = surface_create(ww,hh);
	}
	if(surface_exists(playerInvSurf))
	{
		if(surface_get_width(playerInvSurf) != ww)
		{
			surface_resize(playerInvSurf, ww, hh);
		}
		
		surface_set_target(playerInvSurf);
		draw_clear_alpha(c_black,0);
		
		var i = (_p.item[Item.VariaSuit] || _p.item[Item.GravitySuit]) + _p.item[Item.GravitySuit],
			i2 = _p.item[Item.VariaSuit] + 2*_p.item[Item.GravitySuit];
		
		var b = 0;
		if(_itemInd != -1 && _p.item[_itemInd])
		{
			if(_itemInd == Item.ChargeBeam) { b = 1; }
			if(_itemInd == Item.IceBeam) { b = 2; }
			if(_itemInd == Item.WaveBeam) { b = 3; }
			if(_itemInd == Item.Spazer) { b = 4; }
			if(_itemInd == Item.PlasmaBeam) { b = 5; }
		}
		
		draw_sprite(sprt_UI_InvPlayer_Cannon, b, _x, _y);
		
		draw_sprite(sprt_UI_InvPlayer, i2, _x, _y);
		
		if(_p.item[Item.PowerGrip])
		{
			draw_sprite(sprt_UI_InvPlayer_Hand, i, _x, _y);
		}
		if(_p.item[Item.SpaceJump])
		{
			draw_sprite(sprt_UI_InvPlayer_Boots1, i, _x, _y);
		}
		if(_p.item[Item.HiJump])
		{
			draw_sprite(sprt_UI_InvPlayer_Boots2, i, _x, _y);
		}
		
		surface_reset_target();
		
		draw_surface_ext(playerInvSurf,1,1,1,1,0,c_black,0.75);
		draw_surface_ext(playerInvSurf,0,0,1,1,0,c_white,1);
	}
	
	#endregion
	#region Glow surfaces
	
	var _maskBody = false,
		_maskVisor = false,
		_maskTorso = false,
		_maskCannon = false,
		_maskHand = false,
		_maskBoots1 = false,
		_maskBoots2 = false;
	if(_glowInd == InvPlayerGlowInd.Suit)
	{
		_maskBody = true;
		_maskCannon = true;
		_maskHand = true;
		_maskBoots1 = true;
		_maskBoots2 = true;
	}
	if(_glowInd == InvPlayerGlowInd.Visor)
	{
		_maskVisor = true;
	}
	if(_glowInd == InvPlayerGlowInd.Torso)
	{
		_maskTorso = true;
	}
	if(_glowInd == InvPlayerGlowInd.Cannon)
	{
		_maskCannon = true;
	}
	if(_glowInd == InvPlayerGlowInd.Hand)
	{
		_maskHand = true;
	}
	if(_glowInd == InvPlayerGlowInd.Boots1)
	{
		_maskBoots1 = true;
		_maskBoots2 = true;
	}
	if(_glowInd == InvPlayerGlowInd.Boots2)
	{
		_maskBoots2 = true;
	}
	if(_glowInd == InvPlayerGlowInd.Torso_Boots)
	{
		_maskTorso = true;
		_maskBoots1 = true;
		_maskBoots2 = true;
	}
	
	if(_glowInd != -1)
	{
		if(_glowInd != prevGlowInd || 
			(_panelInd == InvPanel.Beam && _itemInd != prevItemInd) || 
			(prevPanelInd == InvPanel.Beam && _panelInd != prevPanelInd))
		{
			playerFlashAlpha = max(playerFlashAlpha, 0.6);
			playerGlowY = 0;
		}
		if(toggledItem)
		{
			playerFlashAlpha = max(playerFlashAlpha, 0.85);
		}
		
		if(!surface_exists(playerGlowSurf))
		{
			playerGlowSurf = surface_create(ww,hh);
		}
		if(surface_exists(playerGlowSurf))
		{
			if(surface_get_width(playerGlowSurf) != ww)
			{
				surface_resize(playerGlowSurf, ww, hh);
			}
			
			surface_set_target(playerGlowSurf);
			draw_clear_alpha(c_black,0);
			
			var i = _p.item[Item.VariaSuit],
				b = 2 * _p.item[Item.VariaSuit];
			if(_panelInd == InvPanel.Beam && _itemInd != -1 && _p.item[_itemInd])
			{
				b += 1;
			}
			
			if(_maskBody)
			{
				draw_sprite(sprt_UI_InvPlayerMask, i, _x, _y);
			}
			if(_maskVisor)
			{
				draw_sprite(sprt_UI_InvPlayerMask_Visor, 0, _x, _y);
			}
			if(_maskTorso)
			{
				draw_sprite(sprt_UI_InvPlayerMask_Torso, i, _x, _y);
			}
			if(_maskCannon)
			{
				draw_sprite(sprt_UI_InvPlayerMask_Cannon, b, _x, _y);
			}
			if(_maskHand)
			{
				draw_sprite(sprt_UI_InvPlayerMask_Hand, _p.item[Item.PowerGrip], _x, _y);
			}
			if(_maskBoots1)
			{
				draw_sprite(sprt_UI_InvPlayerMask_Boots1, _p.item[Item.SpaceJump], _x, _y);
			}
			if(_maskBoots2)
			{
				draw_sprite(sprt_UI_InvPlayerMask_Boots2, _p.item[Item.HiJump], _x, _y);
			}
			
			surface_reset_target();
		}
		
		if(!surface_exists(playerGlowSurf2))
		{
			playerGlowSurf2 = surface_create(ww,hh);
		}
		if(surface_exists(playerGlowSurf2))
		{
			if(surface_get_width(playerGlowSurf2) != ww)
			{
				surface_resize(playerGlowSurf2, ww, hh);
			}
			
			surface_set_target(playerGlowSurf2);
			draw_clear_alpha(c_black,0);
			
			var _bm = gpu_get_blendmode_ext_sepalpha(),
				_bme = gpu_get_blendequation_sepalpha();
			
			bm_set(bm_normal);
			gpu_set_colorwriteenable(0,0,0,1);
			
			playerGlowY = scr_wrap(playerGlowY + 1, 0, hh);
			var height = 20;
			for(var i = -height; i < height; i++)
			{
				var lx1 = 0, lx2 = ww,
					ly = scr_wrap(i+playerGlowY, 0, hh);
				
				draw_set_alpha((1-(abs(i)/height))*0.85);
				
				var _num = 4;
				for(var j = 0; j < _num; j++)
				{
					var ly2 = scr_wrap(ly + floor(hh/_num)*j, 0, hh);
					draw_line(lx1, ly2, lx2, ly2);
				}
			}
			draw_set_alpha(1);
			
			gpu_set_colorwriteenable(1,1,1,0);
			draw_surface_ext(playerGlowSurf,0,0,1,1,0,make_color_rgb(136,232,16),1);
			
			gpu_set_colorwriteenable(1,1,1,1);
			if(playerFlashAlpha > 0)
			{
				gpu_set_fog(true,make_color_rgb(136,232,16),0,0);
				draw_surface_ext(playerGlowSurf,0,0,1,1,0,c_white,playerFlashAlpha);
				gpu_set_fog(false,0,0,0);
			}
			
			surface_reset_target();
			
			bm_set(bm_add);
			gpu_set_colorwriteenable(1,1,1,0);
			draw_surface_ext(playerGlowSurf2,0,0,1,1,0,c_white,1);
			gpu_set_colorwriteenable(1,1,1,1);
			
			gpu_set_blendmode_ext_sepalpha(_bm[0], _bm[1], _bm[2], _bm[3]);
			gpu_set_blendequation_sepalpha(_bme[0], _bme[1]);
		}
	}
	else
	{
		playerGlowY = 0;
	}
	
	#endregion
	
	playerFlashAlpha = max(playerFlashAlpha-0.05,0);
	
	prevGlowInd = _glowInd;
	prevItemInd = _itemInd;
	prevPanelInd = _panelInd;
	
	toggledItem = false;
	if(!is_undefined(selectedInvItemEle) && !BentoCursorGetHover(selectedInvItemEle))
	{
		selectedInvItemEle = undefined;
	}
}
#endregion

#endregion
#region Settings screen

settingsMenuText = [
"DISPLAY SETTINGS",
"AUDIO SETTINGS",
"GAMEPLAY SETTINGS",
"KEYBOARD BINDINGS",
"CONTROLLER BINDINGS",

"RESTART FROM LAST SAVE",
"QUIT TO MAIN MENU",
"QUIT TO DESKTOP"];

settingsMenuLayer = "settings menu";
function CreateSettingsMenu()
{
	var ww = global.resWidth,
		hh = global.resHeight,
		this = id;
	
	var _mainElement = new BentoUI_Spacer(BentoLayerCreate(settingsMenuLayer, environment));
	BentoLayoutSetResize(BENTO_RESIZE_INFLATE, BENTO_RESIZE_INFLATE, _mainElement);
	BentoLayoutList(BENTO_AXIS_Y, 0.5, 0.5, _mainElement);
	
	var btn = [],
		btnFunc = [],
		btnW = 168,
		btnH = 11;
	
	_mainElement = new BentoUI_Spacer(_mainElement);
	BentoLayoutSetGutter(0, 3, _mainElement);
	BentoLayoutSetSize(btnW, undefined, _mainElement);
	BentoLayoutList(BENTO_AXIS_Y, 0, 0.5, _mainElement);
	BentoSetOrigin(0.5, 0.5, _mainElement);
	
	btnFunc[0] = function()
	{
		// display
		if(!instance_exists(obj_UI_SettingsMenu_Parent))
		{
			instance_create_depth(0,0,creatorUI.depth-1,obj_UI_DisplayMenu);
		}
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	btnFunc[1] = function()
	{
		// audio
		if(!instance_exists(obj_UI_SettingsMenu_Parent))
		{
			instance_create_depth(0,0,creatorUI.depth-1,obj_UI_AudioMenu);
		}
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	btnFunc[2] = function()
	{
		// gameplay
		if(!instance_exists(obj_UI_SettingsMenu_Parent))
		{
			instance_create_depth(0,0,creatorUI.depth-1,obj_UI_GameplayMenu);
		}
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	btnFunc[3] = function()
	{
		// keyboard
		if(!instance_exists(obj_UI_SettingsMenu_Parent))
		{
			instance_create_depth(0,0,creatorUI.depth-1,obj_UI_KeyboardMenu);
		}
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	btnFunc[4] = function()
	{
		// controller
		if(!instance_exists(obj_UI_SettingsMenu_Parent))
		{
			instance_create_depth(0,0,creatorUI.depth-1,obj_UI_GamepadMenu);
		}
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	
	btnFunc[5] = function()
	{
		// Restart from last save
		global.SilenceAudio();
		global.SilenceMusic();
		creatorUI.loadGame = true;
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	btnFunc[6] = function()
	{
		// Quit to main menu
		global.SilenceAudio();
		global.SilenceMusic();
		creatorUI.endGame = true;
		
		audio_play_sound(snd_MenuBoop,0,false);
	}
	btnFunc[7] = function()
	{
		// Quit to desktop
		instance_deactivate_object(all);
		game_end();
	}
	
	for(var i = 0; i < array_length(settingsMenuText); i++)
	{
		var _bw = btnW;
		
		btn[i] = new BentoUI_Button(btnFunc[i], _bw, btnH, settingsMenuText[i], this, _mainElement);
		btn[i].textAlignX = fa_left;
		if(i >= 5)
		{
			BentoSetOffset(,8,btn[i]);
		}
		
		if(i == 0 || i == 7)
		{
			BentoSetNavigationWrap(false, true, btn[i]);
		}
		
		BentoAnimPlayBuildIn(7,2*i, 0,0,0,1, 0,animCur_UI_Basic,false,btn[i]);
	}
}

#endregion
#region Logbook screen



#endregion
