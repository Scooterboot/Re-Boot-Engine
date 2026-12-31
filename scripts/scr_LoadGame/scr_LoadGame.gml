/// @decription scr_LoadGame
/// @param savefile
function scr_LoadGame()
{
	var file = argument[0];

	global.currentPlayFile = file;

	// destroy these just in case
	instance_destroy(obj_Player);
	instance_destroy(obj_Camera);
	if(instance_exists(obj_ScreenShaker))
	{
		obj_ScreenShaker.active = false;
	}

	if(file_exists(scr_GetFileName(file)))
	{
		try
		{
			var _wrapper = scr_LoadJSONFromFile(scr_GetFileName(file));
			var _list = _wrapper[? "ROOT"];
	
			var _map = _list[| 0];
		
			var rm = _map[? "room"];
			room_goto(asset_get_index(rm));
		
			with(instance_create_depth(_map[? "x"],_map[? "y"],0,obj_Player))
			{
				energyMax = _map[? "energyMax"];
				energy = _map[? "energy"];
				missileMax = _map[? "missileMax"];
				missileStat = _map[? "missileStat"];
				superMissileMax = _map[? "superMissileMax"];
				superMissileStat = _map[? "superMissileStat"];
				powerBombMax = _map[? "powerBombMax"];
				powerBombStat = _map[? "powerBombStat"];

				for(var i = 0; i < array_length(item); i++)
				{
					var _item = _map[? "item"+string(i)];
					if(!is_undefined(_item))
					{
						item[i] = _item;
					}
				}
				for(var i = 0; i < array_length(hasItem); i++)
				{
					var _hasItem = _map[? "hasItem"+string(i)];
					if(!is_undefined(_hasItem))
					{
						hasItem[i] = _hasItem;
					}
				}
				
				var _wIndex = _map[? "equipIndex"];
				equipIndex = !is_undefined(_wIndex) ? _wIndex : -1;
				var _vIndex = _map[? "visorIndex"];
				visorIndex = !is_undefined(_vIndex) ? _vIndex : -1;
			
				instance_create_depth(x-(global.cameraWidth/2),y-(global.cameraHeight/2),0,obj_Camera);
			}
	
			var _map_map = _list[| 1];
			for(var i = 0; i < array_length(global.mapArea); i++)
			{
				var dsWidth = ds_grid_width(global.mapArea[i].grid),
					dsHeight = ds_grid_height(global.mapArea[i].grid);
				ds_grid_clear(global.mapArea[i].grid,false);
				ds_grid_read(global.mapArea[i].grid, _map_map[? "mapReveal_"+global.mapArea[i].name]);
				ds_grid_resize(global.mapArea[i].grid,dsWidth,dsHeight);
				
				ds_list_clear(global.mapArea[i].icons);
				ds_list_read(global.mapArea[i].icons, _map_map[? "mapIcons_"+global.mapArea[i].name]);
				global.mapArea[i].IconsConvertStringsToSprites();
				
				global.mapArea[i].visited = _map_map[? "mapVisited_"+global.mapArea[i].name];
				global.mapArea[i].stationUsed = _map_map[? "mapStationUsed_"+global.mapArea[i].name];
				
				global.mapArea[i].updateSurf = true;
			}
	
			var _worldFlags_map = _list[| 2];
			global.currentPlayTime = _worldFlags_map[? "currentPlayTime"];
			ds_list_clear(global.openHatchList);
			ds_list_read(global.openHatchList, _worldFlags_map[? "openHatchList"]);
			ds_list_clear(global.collectedItemList);
			ds_list_read(global.collectedItemList, _worldFlags_map[? "collectedItemList"]);
			ds_list_clear(global.npcKillList);
			ds_list_read(global.npcKillList, _worldFlags_map[? "npcKillList"]);
			
			obj_Audio.playIntroFanfare = true;
	
	
			ds_map_destroy(_wrapper);
	
			show_debug_message("Game file "+string(file)+" loaded");
		}
		catch(_exception)
		{
			show_debug_message(_exception.message);
			show_debug_message(_exception.longMessage);
			show_debug_message(_exception.script);
			show_debug_message(_exception.stacktrace);
		}
		/*finally
		{
			room_goto(rm_debug01_Start);
			var sx = 80,
				sy = 694;
			instance_create_layer(sx,sy,"Player",obj_Player);
			instance_create_layer(sx-(global.resWidth/2),sy-(global.resHeight/2),"Camera",obj_Camera);
		}*/
	}
	else
	{
		room_goto(rm_debugRedBrin_Start);
		var sx = 80,
			sy = 694;
		instance_create_depth(sx,sy,0,obj_Player);
		instance_create_depth(sx-(global.resWidth/2),sy-(global.resHeight/2),0,obj_Camera);
		
		for(var i = 0; i < array_length(global.mapArea); i++)
		{
			ds_grid_clear(global.mapArea[i].grid,false);
			ds_list_clear(global.mapArea[i].icons);
			
			global.mapArea[i].visited = false;
			global.mapArea[i].stationUsed = false;
			
			global.mapArea[i].updateSurf = true;
		}
		
		global.currentPlayTime = 0;
		ds_list_clear(global.openHatchList);
		ds_list_clear(global.collectedItemList);
		ds_list_clear(global.npcKillList);
		
		obj_Audio.playIntroFanfare = true;
	}
}