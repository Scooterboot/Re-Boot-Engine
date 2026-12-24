/// @description Redraw Application Surface
var screenX = scr_round(global.screenX),
	screenY = scr_round(global.screenY),
	screenW = global.resWidth*screenScale,
	screenH = global.resHeight*screenScale;

//display_set_gui_maximize(1, 1, 0, 0);

gpu_set_texfilter(false);
draw_clear_alpha(c_black,0);

if(!surface_exists(finalAppSurf))
{
	finalAppSurf = surface_create(screenW,screenH);
}
if(surface_exists(finalAppSurf))
{
	surface_resize(finalAppSurf,screenW,screenH);
	surface_set_target(finalAppSurf);
	
	gpu_set_blendenable(false);
	draw_surface_ext(application_surface,0,0,screenScale/global.zoomScale,screenScale/global.zoomScale,0,c_white,1);
	gpu_set_blendenable(true);
	
	bm_set_UIBlend2();
	draw_surface_ext(surfUI,0,0,screenScale,screenScale,0,c_white,1);
	bm_reset();
	
	surface_reset_target();
	
	gpu_set_blendenable(false);
	draw_surface_ext(finalAppSurf,screenX,screenY,1,1,0,c_white,1);
	gpu_set_blendenable(true);
}

if(keyboard_check_pressed(vk_f12))
{
    screen_save_part("screenshot.png",screenX,screenY,screenW,screenH);
}
