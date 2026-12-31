// Inherit the parent event
event_inherited();

var ww = global.resWidth,
	ww2 = global.ogResWidth,
	hh = global.resHeight,
	this = id;

var _lW = ww2-16,
	_lH = hh-26;
var _mainList = new BentoUI_ScrollList_Page(_lW, _lH, 2, this, mainLayer);
with(_mainList)
{
	BentoSetOrigin(0.5, 0);
	BentoSetPosition(ww/2, 13);
}

var _space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,8,_space);

for(var i = 0; i < INPUT_VERB._Length; i++)
{
	var _pnl = new BentoUI_SettingsOptPanel(undefined, 11,, bindingText[i], this, _mainList);
	BentoLayoutSetGutter(1, 0, _pnl);
	
	var _allowPressTypeChange = global.controlInput[i].allowPressTypeChange,
		_allowCombo = global.controlInput[i].allowCombo;
	var _pad = 0,
		_bindWidth = 31;
	
	if(!_allowCombo)
	{
		_bindWidth = 53;
		_pad = 32;
	}
	
	BentoLayoutSetPaddingExt(0,0,_pad,0,_pnl);
	
	if(_allowPressTypeChange)
	{
		var _pressText = pressText;
		if(global.controlInput[i].renamePressToToggle)
		{
			_pressText = pressText_Toggle;
		}
		
		var _preBtn = new BentoUI_Button(, 79, 11, _pressText, this, _pnl);
		_preBtn.inputVerb = i;
		_preBtn.getText = method(_preBtn, function()
		{
			return self._GetText()[global.controlInput[inputVerb].pressType_GP];
		});
	}
	
	var _b1Btn = new BentoUI_BindingButton(i, 0, true, _bindWidth, 11, "", this, _pnl);
	_b1Btn.sprt = sprt_UI_Button2;
	
	if(_allowCombo)
	{
		var _comBtn = new BentoUI_Button(, 21, 11, comboText, this, _pnl);
		_comBtn.sprt = sprt_UI_Button2;
		_comBtn.inputVerb = i;
		_comBtn.getText = method(_comBtn, function()
		{
			return self._GetText()[global.controlInput[inputVerb].comboType_GP];
		});
		
		var _b2Btn = new BentoUI_BindingButton(i, 1, true, _bindWidth, 11, "", this, _pnl);
		_b2Btn.sprt = sprt_UI_Button2;
	}
}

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

_space = new BentoUI_Spacer(_mainList);
BentoLayoutSetSize(,8,_space);

headerTextRaw = ["CONTROLLER BINDINGS"];

footerTextRaw = [
"${MenuMove} - Move   ${MenuAccept_0} - Select   ${MenuCancel_0} - Back",
"${MenuMove} - Move   ${MenuAccept_0} - Select   ${MenuCancel_0} - Cancel"];
