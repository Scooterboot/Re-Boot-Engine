//if(instance_exists(obj_Lava))
if(liquidType == LiquidType.Lava)
{
    bm_set(bm_add);
    draw_self();
    bm_reset();
}
else
{
    draw_self();
}