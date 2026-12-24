/// @description Unpause

if(global.pauseState == PauseState.MessageBox)
{
	global.pauseState = PauseState.None;
}
if(surface_exists(surf))
{
	surface_free(surf);
}
