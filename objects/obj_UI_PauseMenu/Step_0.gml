
#region Pause logic

var canPause = (room != rm_MainMenu && room != rm_GameOver && room != rm_Disclaimer && 
	global.pauseState != PauseState.RoomTrans && global.pauseState != PauseState.MessageBox && global.pauseState != PauseState.DeathAnim && global.pauseState != PauseState.RadialMenu &&
	instance_exists(obj_Player) && obj_Player.state != State.Elevator && obj_Player.state != State.Death && obj_Player.introAnimState == -1);

if(canPause)
{
	if(instance_exists(obj_UI_SettingsMenu_Parent))
	{
		isPaused = true;
	}
	else if(!loadGame && !endGame)
	{
		if((global.controlPressed[INPUT_VERB.Start] || (global.controlPressed[INPUT_VERB.MenuCancel] && isPaused && !screenSelect)) && (screenFade <= 0 || screenFade >= 1) && (obj_Player.state != State.Recharge || obj_Player.activeStation.object_index != obj_MapStation || isPaused))
		{
			isPaused = !isPaused;
		}
	}
}
else
{
	isPaused = false;
}

if(isPaused)
{
	screenFade = min(screenFade + screenFadeRate, 1);
}
else
{
	screenFade = max(screenFade - screenFadeRate, 0);
}
pause = (screenFade > 0);

if(prevPauseState == PauseState.PauseMenu)
{
	prevPauseState = PauseState.None;
}
if(pause)
{
	if(global.pauseState != PauseState.PauseMenu)
	{
		prevPauseState = global.pauseState;
		global.pauseState = PauseState.PauseMenu;
	}
	
	self.UpdateText();
	if(!BentoEnvironmentExists(pauseMenuEnviro))
	{
		environment = BentoEnvironmentCreate(pauseMenuEnviro);
	}
	
	unpause = false;
}
else
{
	if(!unpause)
	{
		global.pauseState = prevPauseState;
		BentoEnvironmentDestroy(environment);
		updateText = true;
		
		unpause = true;
	}
}
#endregion

if(BentoEnvironmentExists(environment) && canPause && pause && screenFade >= 1 && !loadGame && !endGame)
{
	if(!screenSelect && (!instance_exists(obj_UI_SettingsMenu_Parent) || obj_UI_SettingsMenu_Parent.activeState != UI_ActiveState.Active))
	{
		if(screenSelectAnim < 1)
		{
			self.UpdateBentoEnviro(environment, instance_exists(obj_UI_SettingsMenu_Parent));
		}
		
		var canChangeMenu = true;
		#region Map Screen
		if(currentScreen = PauseScreen.Map)
		{
			var mapMoveX = global.controlClustX[INPUT_CLUSTER.MenuMove],
				mapMoveY = global.controlClustY[INPUT_CLUSTER.MenuMove];
			var spd = 0.1,
				fct = 0.2,
				_max = 2;
			
			var _xDest = mapMoveX*_max,
				_yDest = mapMoveY*_max;
			
			var _xSpd = spd * (mapMoveX != 0);
			if(sign(mapMoveVelX) != sign(_xDest))
			{
				_xSpd += fct;
			}
			if(mapMoveVelX < _xDest)
			{
				mapMoveVelX = min(mapMoveVelX+_xSpd, _xDest);
			}
			else if(mapMoveVelX > _xDest)
			{
				mapMoveVelX = max(mapMoveVelX-_xSpd, _xDest);
			}
			
			var _ySpd = spd * (mapMoveY != 0);
			if(sign(mapMoveVelY) != sign(_yDest))
			{
				_ySpd += fct;
			}
			if(mapMoveVelY < _yDest)
			{
				mapMoveVelY = min(mapMoveVelY+_ySpd, _yDest);
			}
			else if(mapMoveVelY > _yDest)
			{
				mapMoveVelY = max(mapMoveVelY-_ySpd, _yDest);
			}
			
			if(global.rmMapArea != noone)
			{
				mapX = clamp(mapX+mapMoveVelX,16,sprite_get_width(global.rmMapArea.sprt)-16);
				mapY = clamp(mapY+mapMoveVelY,16,sprite_get_height(global.rmMapArea.sprt)-16);
			}
		}
		else
		{
			var msSizeW = global.mapSquareSizeW,
				msSizeH = global.mapSquareSizeH;
			mapX = obj_Map.playerMapX * msSizeW + (msSizeW/2);
			mapY = obj_Map.playerMapY * msSizeH + (msSizeH/2);
			if(global.rmMapArea != noone)
			{
				mapX = clamp(mapX,16,sprite_get_width(global.rmMapArea.sprt)-16);
				mapY = clamp(mapY,16,sprite_get_height(global.rmMapArea.sprt)-16);
			}
			mapMove = 0;
		}
		#endregion
		#region Inventory Screen
		if(currentScreen = PauseScreen.Inventory)
		{
			if(!BentoLayerExists(inventoryLayer, environment))
			{
				self.CreateInventoryMenu();
			}
		}
		else
		{
			BentoLayerDestroy(inventoryLayer, environment);
			selectedInvItemEle = undefined;
		}
		#endregion
		#region Log Book Screen
		if(currentScreen = PauseScreen.Logbook)
		{
			
		}
		else
		{
			
		}
		#endregion
		#region Settings Screen
		if(currentScreen = PauseScreen.Settings)
		{
			if(!BentoLayerExists(settingsMenuLayer, environment))
			{
				self.CreateSettingsMenu();
			}
		}
		else
		{
			BentoLayerDestroy(settingsMenuLayer, environment);
		}
		#endregion
		
		if(canChangeMenu && screenSelectAnim <= 0 && global.controlPressed[INPUT_VERB.MenuSecondary])
		{
			screenSelect = true;
		}
	}
	
	#region Menu Select
	if(screenSelect)
	{
		screenSelectAnim = min(screenSelectAnim + 0.1, 1);
	}
	else
	{
		screenSelectAnim = max(screenSelectAnim - 0.1, 0);
	}
	
	if(screenSelectAnim >= 1 && screenSelect)
	{
		screenSelectAnim = 1.5;
		if(global.controlPressed[INPUT_VERB.MenuUp])
		{
			currentScreen = PauseScreen.Map;
			screenSelect = false;
		}
		if(global.controlPressed[INPUT_VERB.MenuDown])
		{
			currentScreen = PauseScreen.Settings;
			screenSelect = false;
		}
		if(global.controlPressed[INPUT_VERB.MenuLeft])
		{
			currentScreen = PauseScreen.Logbook;
			screenSelect = false;
		}
		if(global.controlPressed[INPUT_VERB.MenuRight])
		{
			currentScreen = PauseScreen.Inventory;
			screenSelect = false;
		}
		if(global.controlPressed[INPUT_VERB.MenuAccept] || global.controlPressed[INPUT_VERB.MenuCancel] || global.controlPressed[INPUT_VERB.MenuSecondary])
		{
			screenSelect = false;
		}
	}
	#endregion
}
else if(loadGame)
{
	if(!gameLoaded)
	{
		if(loadFade >= 1.15)
		{
			scr_LoadGame(global.currentPlayFile);
			gameLoaded = true;
			isPaused = false;
			pause = false;
			screenFade = 0;
		}
		loadFade = min(loadFade+0.075,1.15);
	}
	else
	{
		if(loadFade <= 0)
		{
			gameLoaded = false;
			loadGame = false;
		}
		loadFade = max(loadFade-0.075,0);
	}
}
else if(endGame)
{
	if(!gameEnded)
	{
		if(loadFade >= 1.15)
		{
			instance_destroy(obj_Player);
			instance_destroy(obj_Camera);
			room_goto(rm_MainMenu);
			gameEnded = true;
			isPaused = false;
			pause = false;
			screenFade = 0;
		}
		loadFade = min(loadFade+0.075,1.15);
	}
	else
	{
		if(loadFade <= 0)
		{
			gameEnded = false;
			endGame = false;
		}
		loadFade = max(loadFade-0.075,0);
	}
}
else
{
	if(screenFade <= 0)
	{
		screenSelect = false;
		screenSelectAnim = 0;
		currentScreen = PauseScreen.Map;
		
		if(instance_exists(obj_Map))
		{
			var msSizeW = global.mapSquareSizeW,
				msSizeH = global.mapSquareSizeH;
			mapX = obj_Map.playerMapX * msSizeW + (msSizeW/2);
			mapY = obj_Map.playerMapY * msSizeH + (msSizeH/2);
		}
		if(global.rmMapArea != noone)
		{
			mapX = clamp(mapX,16,sprite_get_width(global.rmMapArea.sprt)-16);
			mapY = clamp(mapY,16,sprite_get_height(global.rmMapArea.sprt)-16);
		}
		mapMove = 0;
	}
}
