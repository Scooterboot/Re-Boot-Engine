// Inherit the parent event
event_inherited();

var ww = global.resWidth,
	ww2 = global.ogResWidth,
	hh = global.resHeight,
	this = id;

var _lW = ww2-16,
	_lH = hh-26;
var _mainList = new BentoUI_ScrollList_Page(_lW, _lH, 2, this, mainLayer);
BentoSetOrigin(0.5, 0, _mainList);
BentoSetPosition(ww/2, 13,, _mainList);

var _space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,4,_space);

var _first = undefined, _last = undefined;

#region VOLUME

	var _labelText = "VOLUME";
	var _label = new BentoUI_SettingsOptLabel(undefined,,_labelText, this, _mainList);
	
	var _pnlText = "MUSIC VOLUME";
	var _pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	var _btnFunc = function(_oldValue, _newValue)
	{
		audio_group_set_gain(audio_music,global.musicVolume/100,0);
		
		global.saveSettings_Audio();
	}
	var _btn = new BentoUI_Slider(BentoRef(global, "musicVolume"),0,100,5,,,,_btnFunc,_lW/2,11,,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_btn.getText = method(_btn, function(n)
	{
		return string(n) + "%";
	});
	_first = _btn;
	
	_pnlText = "SOUND VOLUME";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_oldValue, _newValue)
	{
		audio_group_set_gain(audio_sound,global.soundVolume/100,0);
		
		global.saveSettings_Audio();
	}
	_btn = new BentoUI_Slider(BentoRef(global, "soundVolume"),0,100,5,,,,_btnFunc,_lW/2,11,,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_btn.getText = method(_btn, function(n)
	{
		return string(n) + "%";
	});
	
	_pnlText = "AMBIENCE VOLUME";
	_pnl = new BentoUI_SettingsOptPanel(undefined, 11,, _pnlText, this, _mainList);
	_btnFunc = function(_oldValue, _newValue)
	{
		audio_group_set_gain(audio_ambiance,global.ambianceVolume/100,0);
		
		global.saveSettings_Audio();
	}
	_btn = new BentoUI_Slider(BentoRef(global, "ambianceVolume"),0,100,5,,,,_btnFunc,_lW/2,11,,this,_pnl);
	BentoSetNavigationEnable(false, true, _btn);
	_btn.getText = method(_btn, function(n)
	{
		return string(n) + "%";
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

headerTextRaw = ["AUDIO SETTINGS"];

footerTextRaw = [
"${MenuMove} - Move   ${MenuAccept_0} - Select   ${MenuCancel_0} - Back",
"${MenuMove} - Move   ${MenuAccept_0} - Select   ${MenuCancel_0} - Cancel"];
