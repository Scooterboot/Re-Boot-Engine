
switch (messageType)
{
	case Message.Item:
	{
		if(messageDuration < messageDurMax_Item)
		{
			var anyStartButton = 
			(global.controlPressed[INPUT_VERB.Start] || 
			global.controlPressed[INPUT_VERB.MenuAccept] || 
			global.controlPressed[INPUT_VERB.MenuCancel] || 
			InputMousePressed(mb_left));
			
			if(messageDuration >= 30)
			{
				if(buttonAlphaNum == 1)
				{
					var _rate = 0.025;
					if(buttonAlpha < 0.5)
					{
						_rate = 0.075;
					}
					buttonAlpha = min(buttonAlpha+_rate,1);
					
					if(buttonAlpha >= 1)
					{
						buttonAlphaNum = -1;
					}
				}
				else
				{
					var _rate = 0.025;
					buttonAlpha = max(buttonAlpha-_rate,0.5);
					
					if(buttonAlpha <= 0.5)
					{
						buttonAlphaNum = 1;
					}
				}
				
				if(anyStartButton)
				{
					obj_Audio.skipItemFanfare = true;
					messageDuration = messageDurMax_Item;
				}
			}
			
			global.pauseState = PauseState.MessageBox;
			messageAlpha = min(messageAlpha+0.1,1);
		}
		else
		{
			messageAlpha = max(messageAlpha-0.1,0);
			buttonAlpha = max(buttonAlpha-0.1,0);
			kill = true;
		}
		//messageDuration++;
		if(messageDuration < 30)
		{
			messageDuration++;
		}
		break;
	}
	case Message.Expansion:
	{
		if(messageDuration < messageDurMax_Expan)
		{
			messageAlpha = min(messageAlpha+0.1,1);
		}
		else
		{
			messageAlpha = max(messageAlpha-0.1,0);
			kill = true;
		}
		messageDuration++;
		break;
	}
	case Message.Simple:
	{
		if(messageDuration < messageDurMax_Simple)
		{
			messageAlpha = min(messageAlpha+0.1,1);
		}
		else
		{
			messageAlpha = max(messageAlpha-0.05,0);
			kill = true;
		}
		messageDuration++;
		break;
	}
}

if(updateText || global.updateText)
{
	header = UI_InsertIconsIntoString(header_raw);
	description = UI_InsertIconsIntoString(description_raw);
	button = UI_InsertIconsIntoString(button_raw);
	updateText = false;
}

if(kill && messageAlpha <= 0)
{
	instance_destroy();
}
