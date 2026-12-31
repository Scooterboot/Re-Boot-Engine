/// @description Initialize

application_surface_draw_enable(false); //disable default application surface drawing
display_set_gui_maximize(1, 1, 0, 0);
gpu_set_zwriteenable(false);
surface_depth_disable(true);

// Reference of resolutions from other games
// Super Metroid:	256 x 224 (widescreen: 400 x 224) | in tiles: 16 x 14		(ws: 25 x 14)
// AM2R:			320 x 240 (widescreen: 426 x 240) | in tiles: 20 x 15		(ws: 26.625 x 15)
// Axiom Verge:		360 x 270 (widescreen: 480 x 270) | in tiles: 22.5 x 16.875	(ws: 30 x 16.875)
global.wideResWidth = 426;
global.ogResWidth = 320;
global.resHeight = 240;

ini_open("config/display.ini");
	global.widescreenEnabled = ini_read_real("Display", "widescreenEnabled", true);
ini_close();
global.resWidth = global.ogResWidth;
if(global.widescreenEnabled)
{
	global.resWidth = global.wideResWidth;
}

global.maxResScale = 1;
function CalcMaxResolutionScale()
{
	var _dWidth = display_get_width(),
		_dHeight = display_get_height(),
		_rWidth = global.resWidth,
		_rHeight = global.resHeight;
	while(_dWidth > _rWidth*(global.maxResScale+1) && _dHeight > _rHeight*(global.maxResScale+1))
	{
		global.maxResScale += 1;
	}
	while((_dWidth < _rWidth*global.maxResScale || _dHeight < _rHeight*global.maxResScale) && global.maxResScale > 1)
	{
	    global.maxResScale -= 1;
	}
}
self.CalcMaxResolutionScale();

global.saveSettings_Display = function()
{
	ini_open("config/display.ini");
	
		var _sect = "Display";
		ini_write_real(_sect, "windowMode", global.windowMode); // 0 = windowed, 1 = borderless, 2 = fullscreen
		ini_write_real(_sect, "resScale", global.resScale);
		ini_write_real(_sect, "widescreenEnabled", global.widescreenEnabled);
		ini_write_real(_sect, "vsync", global.vsync);
		
		_sect = "Graphics";
		ini_write_real(_sect, "waterDistortion", global.waterDistortion);
		
		_sect = "HUD";
		ini_write_real(_sect, "hudDisplay_Energy", global.hudDisplay_Energy);
		ini_write_real(_sect, "hudDisplay_Equip", global.hudDisplay_Equip);
		ini_write_real(_sect, "hudDisplay_Ammo", global.hudDisplay_Ammo);
		ini_write_real(_sect, "hudDisplay_MiniMap", global.hudDisplay_MiniMap);
		ini_write_real(_sect, "hud_MiniMapW", global.hud_MiniMapW);
		ini_write_real(_sect, "hud_MiniMapH", global.hud_MiniMapH);
	
	ini_close();
}
global.loadSettings_Display = function()
{
	ini_open("config/display.ini");
	
		var _sect = "Display";
		global.windowMode = ini_read_real(_sect, "windowMode", 0); // 0 = windowed, 1 = borderless, 2 = fullscreen
		global.resScale = ini_read_real(_sect, "resScale", global.maxResScale);
		global.widescreenEnabled = ini_read_real(_sect, "widescreenEnabled", true);
		global.vsync = ini_read_real(_sect, "vsync", true);
		
		_sect = "Graphics";
		global.waterDistortion = ini_read_real(_sect, "waterDistortion", true);
		
		_sect = "HUD";
		global.hudDisplay_Energy = ini_read_real(_sect, "hudDisplay_Energy", true);
		global.hudDisplay_Equip = ini_read_real(_sect, "hudDisplay_Equip", true);
		global.hudDisplay_Ammo = ini_read_real(_sect, "hudDisplay_Ammo", true);
		global.hudDisplay_MiniMap = ini_read_real(_sect, "hudDisplay_MiniMap", true);
		global.hud_MiniMapW = ini_read_real(_sect, "hud_MiniMapW", 5);
		global.hud_MiniMapH = ini_read_real(_sect, "hud_MiniMapH", 3);
	
	ini_close();
}
global.loadSettings_Display();

screenScale = 1;
if(global.resScale > 0)
{
	screenScale = global.resScale;
}
global.zoomScale = 1;
global.zoomResWidth = global.resWidth*global.zoomScale;
global.zoomResHeight = global.resHeight*global.zoomScale;

surfUI = noone;
finalAppSurf = noone;

mainCamera = camera_create_view(0, 0, global.resWidth, global.resHeight);
function SetScreenSizes()
{
	global.zoomResWidth = global.resWidth*global.zoomScale;
	global.zoomResHeight = global.resHeight*global.zoomScale;
	global.cameraWidth = ceil(global.zoomResWidth);
	global.cameraHeight = ceil(global.zoomResHeight);
	
	surface_resize(application_surface,global.cameraWidth,global.cameraHeight);
	
	view_camera[0] = mainCamera;
	view_visible[0] = true;
	view_enabled = true;
	
	view_set_wport(0,global.cameraWidth);
	view_set_hport(0,global.cameraHeight);
	camera_set_view_size(view_camera[0],global.cameraWidth,global.cameraHeight);
}
self.SetScreenSizes();

global.SetWindow = function()
{
	if(global.windowMode == 0)
	{
		window_set_fullscreen(false);
		window_enable_borderless_fullscreen(false);
		
		window_set_size(global.resWidth*obj_Display.screenScale,global.resHeight*obj_Display.screenScale);
		window_center();
		obj_Display.alarm[0] = 10;
	}
	if(global.windowMode == 1)
	{
		window_enable_borderless_fullscreen(true);
		window_set_fullscreen(true);
		
		window_set_size(display_get_width(),display_get_height());
	}
	if(global.windowMode == 2)
	{
		window_enable_borderless_fullscreen(false);
		window_set_fullscreen(true);
		
		window_set_size(display_get_width(),display_get_height());
	}
}
global.SetWindow();
display_reset(0, global.vsync);
window_set_size(global.resWidth*screenScale,global.resHeight*screenScale);
window_center();
alarm[0] = 10;

global.screenX = (window_get_width() - (global.resWidth*screenScale)) / 2;
global.screenY = (window_get_height() - (global.resHeight*screenScale)) / 2;

global.cameraX = camera_get_view_x(view_camera[0]);
global.cameraY = camera_get_view_y(view_camera[0]);

hyperRainbowCycle = 0;
