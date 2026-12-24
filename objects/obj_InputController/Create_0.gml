/// @description Initialize

enum ComboType
{
	Or,
	And,
	AndNot,
	Xor
}
enum PressType
{
	Tap,
	DoubleTap,
	Press,
	LongPress,
	Hold,
	LongHold,
	Release
}
#region ControlInput struct
function ControlInput(_verbIndex, _keyboardPressType, _keyboardComboType, _gamepadPressType, _gamepadComboType) constructor
{
	verbIndex = _verbIndex;
	defaultPressType_KB = _keyboardPressType;
	defaultComboType_KB = _keyboardComboType;
	defaultPressType_GP = _gamepadPressType;
	defaultComboType_GP = _gamepadComboType;
	
	pressType_KB = defaultPressType_KB;
	comboType_KB = defaultComboType_KB;
	pressType_GP = defaultPressType_GP;
	comboType_GP = defaultComboType_GP;
	
	pressType = pressType_KB;
	comboType = comboType_KB;
	
	pressTypeAllowed[PressType.Tap]			= true;
	pressTypeAllowed[PressType.DoubleTap]	= true;
	pressTypeAllowed[PressType.Press]		= true;
	pressTypeAllowed[PressType.LongPress]	= true;
	pressTypeAllowed[PressType.Hold]		= true;
	pressTypeAllowed[PressType.LongHold]	= true;
	pressTypeAllowed[PressType.Release]		= true;
	renamePressToToggle = false;
	
	allowPressTypeChange = true;
	allowCombo = true;
	
	inputCounter = 0;
	inputCounterMax = 15;
	
	static GetInput = function()
	{
		var _isGamepad = InputPlayerUsingGamepad();
		
		pressType = pressType_KB;
		comboType = comboType_KB;
		if(_isGamepad)
		{
			pressType = pressType_GP;
			comboType = comboType_GP;
		}
		
		var _input = false;
		if(comboType == ComboType.Or)
		{
			_input = InputCheck(verbIndex);
		}
		else
		{
			_input = InputCheck_Ext(verbIndex, 0);
			if(!is_undefined(InputBindingGet(_isGamepad, verbIndex, 1)))
			{
				if(comboType == ComboType.And)
				{
					_input &= InputCheck_Ext(verbIndex, 1);
				}
				if(comboType == ComboType.AndNot)
				{
					_input &= !InputCheck_Ext(verbIndex, 1);
				}
				if(comboType == ComboType.Xor)
				{
					_input ^= InputCheck_Ext(verbIndex, 1);
				}
			}
		}
		
		if(pressType == PressType.Tap)
		{
			return (_input && InputBufferPressed(verbIndex, inputCounterMax));
		}
		
		if(pressType == PressType.DoubleTap)
		{
			if(_input && InputPressed(verbIndex))
			{
				if(inputCounter <= 0)
				{
					inputCounter = inputCounterMax;
				}
				else
				{
					return true;
				}
			}
			inputCounter = max(inputCounter-1, 0);
		}
		else
		{
			inputCounter = 0;
		}
		
		if(pressType == PressType.Press || pressType == PressType.Hold)
		{
			return _input;
		}
		if(pressType == PressType.LongPress || pressType == PressType.LongHold)
		{
			return (_input && InputLong(verbIndex,,inputCounterMax));
		}
		
		if(pressType == PressType.Release)
		{
			return (_input && InputReleased(verbIndex));
		}
		
		return false;
	}
}
#endregion

for(var i = 0; i < INPUT_VERB._Length; i++)
{
	var _pressTypeKB = PressType.Press,
		_comboTypeKB = ComboType.Or,
		_pressTypeGP = PressType.Press,
		_comboTypeGP = ComboType.Or,
		_pressTypeAllowed = array_create(7, true),
		_renamePressToToggle = false,
		
		_allowPressTypeChange = false,
		_allowCombo = false;
	
	#region per verb logic
	switch(i)
	{
		//case INPUT_VERB.MenuUp: break;
		//case INPUT_VERB.MenuDown: break;
		//case INPUT_VERB.MenuLeft: break;
		//case INPUT_VERB.MenuRight: break;
		
		//case INPUT_VERB.MenuScrollUp: break;
		//case INPUT_VERB.MenuScrollDown: break;
		
		case INPUT_VERB.Start:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuAccept:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuCancel: 
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuSecondary:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuTertiary:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuR1:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuR2:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuL1:
			_allowCombo = true;
		break;
		case INPUT_VERB.MenuL2:
			_allowCombo = true;
		break;
	
		//case INPUT_VERB.PlayerUp: break;
		//case INPUT_VERB.PlayerDown: break;
		//case INPUT_VERB.PlayerLeft: break;
		//case INPUT_VERB.PlayerRight: break;
	
		case INPUT_VERB.Jump:
			_allowCombo = true;
		break;
		case INPUT_VERB.Fire:
			_allowCombo = true;
		break;
		case INPUT_VERB.Sprint:
			_allowCombo = true;
		break;
		case INPUT_VERB.Dodge:
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		case INPUT_VERB.InstaShield:
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		case INPUT_VERB.Morph:
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		case INPUT_VERB.BoostBall:
			_allowCombo = true;
		break;
		case INPUT_VERB.SpiderBall:
			_pressTypeKB = PressType.Hold;
			_pressTypeGP = PressType.Hold;
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
	
		case INPUT_VERB.AimUp:
			_allowCombo = true;
		break;
		case INPUT_VERB.AimDown:
			_allowCombo = true;
		break;
		case INPUT_VERB.AimLock:
			_pressTypeKB = PressType.Hold;
			_pressTypeGP = PressType.Hold;
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_comboTypeKB = ComboType.And;
			_comboTypeGP = ComboType.And;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		case INPUT_VERB.ReverseAim:
			_pressTypeKB = PressType.Hold;
			_pressTypeGP = PressType.Hold;
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		case INPUT_VERB.Moonwalk:
			_pressTypeKB = PressType.Hold;
			_pressTypeGP = PressType.Hold;
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		
		case INPUT_VERB.EquipToggle:
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		
		case INPUT_VERB.VisorToggle:
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		case INPUT_VERB.VisorCycle:
			_pressTypeAllowed[PressType.Tap]		= true;
			_pressTypeAllowed[PressType.DoubleTap]	= true;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= true;
			_pressTypeAllowed[PressType.Hold]		= false;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		
		case INPUT_VERB.RadialUIOpen:
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		//case INPUT_VERB.RadialUIUp: break;
		//case INPUT_VERB.RadialUIDown: break;
		//case INPUT_VERB.RadialUILeft: break;
		//case INPUT_VERB.RadialUIRight: break;
		
		case INPUT_VERB.VisorUse:
			_pressTypeAllowed[PressType.Tap]		= false;
			_pressTypeAllowed[PressType.DoubleTap]	= false;
			_pressTypeAllowed[PressType.Press]		= true;
			_pressTypeAllowed[PressType.LongPress]	= false;
			_pressTypeAllowed[PressType.Hold]		= true;
			_pressTypeAllowed[PressType.LongHold]	= false;
			_pressTypeAllowed[PressType.Release]	= false;
			_renamePressToToggle = true;
			_allowPressTypeChange = true;
			_allowCombo = true;
		break;
		//case INPUT_VERB.VisorUp: break;
		//case INPUT_VERB.VisorDown: break;
		//case INPUT_VERB.VisorLeft: break;
		//case INPUT_VERB.VisorRight: break;
	}
	#endregion
	
	global.controlInput[i] = new ControlInput(i, _pressTypeKB, _comboTypeKB, _pressTypeGP, _comboTypeGP);
	global.controlInput[i].pressTypeAllowed = _pressTypeAllowed;
	global.controlInput[i].renamePressToToggle = _renamePressToToggle;
	global.controlInput[i].allowPressTypeChange = _allowPressTypeChange;
	global.controlInput[i].allowCombo = _allowCombo;
	
	global.control[i] = false;
	global.controlPressed[i] = false;
	global.controlValue[i] = 0;
}

for(var i = 0; i < INPUT_CLUSTER._Length; i++)
{
	global.controlClustX[i] = 0;
	global.controlClustY[i] = 0;
	global.controlDirection[i] = 0;
	global.controlDistance[i] = 0;
}

ini_open("settings.ini");
	global.HUD = ini_read_real("Controls", "hud style", 0);
	global.aimStyle = ini_read_real("Controls", "aim style", 0);
	global.autoSprint = ini_read_real("Controls", "auto sprint", false);
	global.quickClimb = ini_read_real("Controls", "quick climb", true);

	global.gripStyle = ini_read_real("Controls", "grip control", 0);
	global.grappleStyle = ini_read_real("Controls", "grapple control", 0);
	global.spiderBallStyle = ini_read_real("Controls", "spiderball control", 0);
	global.dodgeStyle = ini_read_real("Controls", "dodge control", 0);
	
	global.grappleAimAssist = ini_read_real("Controls", "grapple aim assist", true);
ini_close();

// temp
InputPlayerSetMinThreshold(INPUT_THRESHOLD.BOTH, 0.35);
//InputPlayerSetMaxThreshold(INPUT_THRESHOLD.BOTH, 0.9);
