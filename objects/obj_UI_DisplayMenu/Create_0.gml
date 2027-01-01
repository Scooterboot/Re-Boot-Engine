// Inherit the parent event
event_inherited();

var ww = global.resWidth,
	ww2 = global.ogResWidth,
	hh = global.resHeight,
	this = id;

var _mainElement = new BentoUI_Spacer(mainLayer);
BentoLayoutSetResize(BENTO_RESIZE_INFLATE, BENTO_RESIZE_INFLATE, _mainElement);
BentoLayoutList(BENTO_AXIS_Y, 0.5, 0.5, _mainElement);

var _lW = ww2-16,
	_lH = hh-26;
var _mainList = new BentoUI_ScrollList_Page(_lW, _lH, 2, this, _mainElement);
BentoSetOrigin(0.5, 0.5, _mainList);

var _space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,4,_space);

var _first = undefined, _last = undefined;

#region DISPLAY

	var _labelText = "DISPLAY";
	var _label = new BentoUI_SettingsOptLabel(undefined,,_labelText, this, _mainList);
	
	var _pnlText = "WINDOW MODE";
	var _pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	var _btnFunc = function(_dir)
	{
		global.SetWindow();
		
		global.saveSettings_Display();
	}
	var _btnText = ["WINDOWED", "BORDERLESS", "FULLSCREEN"];
	var _btn = new BentoUI_Stepper(BentoRef(global, "windowMode"),0,2,,,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_first = _btn;
	
	_pnlText = "RESOLUTION SCALE";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_dir)
	{
		with(obj_Display)
		{
			if(global.resScale >= 1 && global.windowMode == 0)
			{
				screenScale = global.resScale;
				window_set_size(global.resWidth*screenScale,global.resHeight*screenScale);
				window_center();
				alarm[0] = 10;
			}
		}
		
		global.saveSettings_Display();
	}
	_btnText = ["STRETCH", "x"];
	_btn = new BentoUI_Stepper(BentoRef(global, "resScale"),0,global.maxResScale,,,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_btn.getText = method(_btn, function(n)
	{
		var _text = _GetText()[0];
		if(n > 0)
		{
			_text = string(n) + _GetText()[1];
		}
		return _text + " ("+string(global.resWidth*obj_Display.screenScale)+"x"+string(global.resHeight*obj_Display.screenScale)+")";
	});
	
	_pnlText = "ASPECT RATIO";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_dir)
	{
		with(obj_Display)
		{
			if(global.resScale >= 1 && global.windowMode == 0)
			{
				global.resWidth = global.ogResWidth;
				if(global.widescreenEnabled)
				{
					global.resWidth = global.wideResWidth;
				}
				
				window_set_size(global.resWidth*screenScale,global.resHeight*screenScale);
				window_center();
				alarm[0] = 10;
			}
		}
		
		global.saveSettings_Display();
	}
	_btnText = ["4:3", "16:9"];
	_btn = new BentoUI_Stepper(BentoRef(global, "widescreenEnabled"),false,true,,,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	
	_pnlText = "V-SYNC";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_dir)
	{
		display_reset(0, global.vsync);
		
		global.saveSettings_Display();
	}
	_btnText = ["DISABLED", "ENABLED"];
	_btn = new BentoUI_Stepper(BentoRef(global, "vsync"),false,true,,,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);

#endregion

_space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,8,_space);

#region GRAPHICS

	_labelText = "GRAPHICS";
	_label = new BentoUI_SettingsOptLabel(undefined,,_labelText, this, _mainList);
	
	_pnlText = "LIQUID DISTORTION";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_dir)
	{
		global.saveSettings_Display();
	}
	_btnText = ["DISABLED", "ENABLED"];
	_btn = new BentoUI_Stepper(BentoRef(global, "waterDistortion"),false,true,,,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	
	// will prolly add more

#endregion

_space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,8,_space);

#region HUD

	_labelText = "HUD VISIBILITY";
	_label = new BentoUI_SettingsOptLabel(undefined,,_labelText, this, _mainList);
	
	_pnlText = [
		"HUD ENERGY",
		"HUD EQUIP ICONS",
		"HUD AMMO COUNTERS",
		"HUD MINIMAP"
	];
	var _refs = [
		"hudDisplay_Energy",
		"hudDisplay_Equip",
		"hudDisplay_Ammo",
		"hudDisplay_MiniMap"
	];
	for(var i = 0; i < 4; i++)
	{
		_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText[i], this, _mainList);
		_btnFunc = function(_dir)
		{
			global.saveSettings_Display();
		}
		_btnText = ["DISABLED", "ENABLED"];
		_btn = new BentoUI_Stepper(BentoRef(global, _refs[i]),false,true,,,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
		BentoSetNavigationEnable(false, true, _btn);
	}
	
	_pnlText = "HUD MINIMAP WIDTH";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_dir)
	{
		global.saveSettings_Display();
	}
	_btnText = [""];
	_btn = new BentoUI_Stepper(BentoRef(global, "hud_MiniMapW"),3,11,2,false,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_btn.getText = method(_btn, function(n)
	{
		return string(n) + " SQUARES";
	});
	
	_pnlText = "HUD MINIMAP HEIGHT";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_dir)
	{
		global.saveSettings_Display();
	}
	_btnText = [""];
	_btn = new BentoUI_Stepper(BentoRef(global, "hud_MiniMapH"),3,11,2,false,,_btnFunc,_lW/2,11,_btnText,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_btn.getText = method(_btn, function(n)
	{
		return string(n) + " SQUARES";
	});
	_last = _btn;

#endregion

_space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,8,_space);

var _bbtn = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(56, 11,_bbtn);

var backFunc = function()
{
	creatorUI.activeState = UI_ActiveState.Inactive;
				
	audio_play_sound(snd_MenuTick,0,false);
}
var backBtn = new BentoUI_Button(backFunc, 56, 11, "BACK", this, _bbtn);
backBtn.hotKey = backBtn.hotKey_cancel;
BentoSetNavigationEnable(false, true, backBtn);
BentoNavigationLinkY(_last,backBtn);
BentoNavigationLinkY(backBtn,_first);

_space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,4,_space);

BentoHover(_first);

headerTextRaw = ["DISPLAY SETTINGS"];

footerTextRaw = [
"${MenuMove} - Move   ${MenuAccept_0} - Select   ${MenuCancel_0} - Back",
"${MenuMove} - Move   ${MenuAccept_0} - Select   ${MenuCancel_0} - Cancel"];
