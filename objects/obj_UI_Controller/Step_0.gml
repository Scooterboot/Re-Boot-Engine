/// @description 

switch(global.gamepadIconStyle)
{
	case UI_GamepadIconStyle.Switch:
	{
		global.gamepadType = INPUT_GAMEPAD_TYPE_SWITCH;
		break;
	}
	case UI_GamepadIconStyle.XBox:
	{
		global.gamepadType = INPUT_GAMEPAD_TYPE_XBOX;
		break;
	}
	case UI_GamepadIconStyle.PlayStation:
	{
		global.gamepadType = INPUT_GAMEPAD_TYPE_PS5;
		break;
	}
	case UI_GamepadIconStyle.Generic:
	{
		global.gamepadType = INPUT_GAMEPAD_TYPE_UNKNOWN;
		break;
	}
	default:
	{
		global.gamepadType = InputPlayerGetGamepadType();
		break;
	}
}

var _device = InputPlayerGetDevice();

if(room == rm_MainMenu || room == rm_GameOver || room == rm_Disclaimer || global.GamePaused())
{
	if (_device == INPUT_KBM)
	{
		if(instance_exists(obj_Mouse) && !obj_Mouse.hide)
		{
			usingMouse = true;
		}
		else if(InputPressedMany(-1) && !InputMouseCheck(mb_any) && !mouse_wheel_up() && !mouse_wheel_down())
		{
			usingMouse = false;
		}
		
		if(usingMouse)
		{
			global.bentoInputMode = BENTO_MODE_MOUSE;
		}
		else
		{
			global.bentoInputMode = BENTO_MODE_KEYBOARD;
		}
	}
	else if (_device == INPUT_TOUCH)
	{
		global.bentoInputMode = BENTO_MODE_TOUCH;
	}
	else if (InputDeviceIsGamepad(_device))
	{
		global.bentoInputMode = BENTO_MODE_GAMEPAD;
	}
}

global.updateText = false;
if(_device != prevDevice)
{
	self.GetClusterIcons();
	self.GetButtonIcons();
	
	global.updateText = true;
	prevDevice = _device;
}
