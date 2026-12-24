
// shortcuts
function bm_reset()
{
	//gpu_set_blendmode(bm_normal);
	
	// Ordinarily this would just be 'gpu_set_blendmode(bm_normal);',
	// however, I kinda don't like GM's default blend mode,
	// so I'mma just do something else instead.
	
	gpu_set_blendequation(bm_add);
	gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_inv_src_alpha, bm_one, bm_inv_src_alpha);
	
	// While technically identical to the UI blend mode below,
	// I'm keeping it separate in case I change my mind later.
}
function bm_set(_bm)
{
	gpu_set_blendmode(_bm);
}

function bm_set_UIBlend1()
{
	gpu_set_blendequation(bm_add);
	gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_inv_src_alpha, bm_one, bm_inv_src_alpha);
}
function bm_set_UIBlend2()
{
	gpu_set_blendequation(bm_add);
	gpu_set_blendmode_ext(bm_one, bm_inv_src_alpha);
}
