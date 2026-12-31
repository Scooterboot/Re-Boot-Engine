
var flag = false;
with(obj_UI_SettingsMenu_Parent)
{
	if(screenFade >= 1)
	{
		flag = true;
	}
}
if(screenFade > 0 && (!instance_exists(obj_UI_SettingsMenu_Parent) || !flag))
{
	var xx = global.cameraX,
		yy = global.cameraY,
		ww = global.cameraWidth,
		hh = global.cameraHeight;
	
	if(!surface_exists(appBlurSurf))
	{
		appBlurSurf = surface_create(ww, hh);
	}
	if(surface_exists(appBlurSurf))
	{
		if(surface_get_width(appBlurSurf) != ww || surface_get_height(appBlurSurf) != hh)
		{
			surface_resize(appBlurSurf, ww, hh);
		}
	
		surface_set_target(appBlurSurf);
		
		draw_clear_alpha(c_black,1);
		
		shader_set(shd_PauseBlur);
		var tex = surface_get_texture(application_surface),
			texel_x = texture_get_texel_width(tex),
			texel_y = texture_get_texel_height(tex);
		shader_set_uniform_f(shader_get_uniform(shd_PauseBlur,"texelSize"),texel_x,texel_y);
		
		gpu_set_blendenable(false);
		draw_surface_stretched_ext(application_surface, 0,0,ww,hh, c_white,1);
		gpu_set_blendenable(true);
		
		shader_reset();
		
		draw_surface_stretched_ext(application_surface, 0,0,ww,hh, c_white,1-screenFade);
		
		surface_reset_target();
		
		gpu_set_blendenable(false);
		draw_surface_ext(appBlurSurf, xx,yy, 1,1,0, c_white,1);
		gpu_set_blendenable(true);
	}
}