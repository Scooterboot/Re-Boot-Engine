/// @description 

self.DrawBreakable(x,y,image_index,0);
if(up)
{
	self.DrawBreakable(x,y,image_index,1);
	
	bm_set(bm_add);
	draw_sprite_ext(glowSprt,0,x,y,image_xscale/2,image_yscale/2,image_angle,c_white,glowAlpha);
	bm_reset();
}
if(down)
{
	self.DrawBreakable(x,y,image_index,2);
	
	bm_set(bm_add);
	draw_sprite_ext(glowSprt,1,x,y,image_xscale/2,image_yscale/2,image_angle,c_white,glowAlpha);
	bm_reset();
}
if(left)
{
	self.DrawBreakable(x,y,image_index,3);
	
	bm_set(bm_add);
	draw_sprite_ext(glowSprt,2,x,y,image_xscale/2,image_yscale/2,image_angle,c_white,glowAlpha);
	bm_reset();
}
if(right)
{
	self.DrawBreakable(x,y,image_index,4);
	
	bm_set(bm_add);
	draw_sprite_ext(glowSprt,3,x,y,image_xscale/2,image_yscale/2,image_angle,c_white,glowAlpha);
	bm_reset();
}
