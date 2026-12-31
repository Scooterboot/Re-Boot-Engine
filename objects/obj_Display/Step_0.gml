/// @description Main

global.resWidth = global.ogResWidth;
if(global.widescreenEnabled)
{
	global.resWidth = global.wideResWidth;
}

self.CalcMaxResolutionScale();

global.screenX = (window_get_width() - (global.resWidth*screenScale)) / 2;
global.screenY = (window_get_height() - (global.resHeight*screenScale)) / 2;

if(global.resScale >= 1)
{
	screenScale = global.resScale;
}
else if(global.resScale == 0)
{
	screenScale = min(max(window_get_width()/global.resWidth,1),max(window_get_height()/global.resHeight,1));
}

self.SetScreenSizes();

if(!instance_exists(obj_Camera))
{
	global.cameraX = camera_get_view_x(view_camera[0]);
	global.cameraY = camera_get_view_y(view_camera[0]);
}

if(obj_Debug.debug > 0)
{
	window_set_cursor(cr_default);
}
else if(window_get_cursor() != cr_none)
{
	window_set_cursor(cr_none);
}

hyperRainbowCycle = scr_wrap(hyperRainbowCycle+0.5,0,10);
