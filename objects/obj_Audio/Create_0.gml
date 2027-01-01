/// @description Initialize

global.saveSettings_Audio = function()
{
	ini_open("config/audio.ini");
		
		var _sect = "Volume";
		ini_write_real(_sect, "musicVolume", global.musicVolume);
		ini_write_real(_sect, "soundVolume", global.soundVolume);
		ini_write_real(_sect, "ambianceVolume", global.ambianceVolume);
		
	ini_close();
}
global.loadSettings_Audio = function()
{
	ini_open("config/audio.ini");
		
		var _sect = "Volume";
		global.musicVolume = ini_read_real(_sect, "musicVolume", 75);
		global.soundVolume = ini_read_real(_sect, "soundVolume", 75);
		global.ambianceVolume = ini_read_real(_sect, "ambianceVolume", 75);
		
	ini_close();
}
global.loadSettings_Audio();

audio_group_load(audio_music);
audio_group_load(audio_sound);
audio_group_load(audio_ambiance);

audio_group_set_gain(audio_music,global.musicVolume/100,0);
audio_group_set_gain(audio_sound,global.soundVolume/100,0);
audio_group_set_gain(audio_ambiance,global.ambianceVolume/100,0);

skipTitleIntro = false;

playItemFanfare = false;
skipItemFanfare = false;
fanfare = noone;
fanfarePlayed = false;

playIntroFanfare = false;
skipIntroFanfare = false;

#region LoopedSong struct
function LoopedSong(_snd, _loopStart, _loopEnd) constructor
{
	songID = _snd;
	loopStart = _loopStart;
	loopEnd = _loopEnd;
	
	song = songID;
	function PlaySong(priority = 1, loops = true)
	{
		song = audio_play_sound(songID,priority,loops);
		audio_sound_gain(song,1,0);
		
		audio_sound_loop(song, loops);
		audio_sound_loop_start(song, loopStart);
		audio_sound_loop_end(song, loopEnd);
		
		return song;
	}
	function IsPlaying() { return audio_is_playing(song); }
	function StopSong() { audio_stop_sound(song); }
	function GetTrackPos() { return audio_sound_get_track_position(song); }
	function SetTrackPos(time) { audio_sound_set_track_position(song,time); }
	function Gain(level,time) { audio_sound_gain(song,level,time); }
	function GetGain() { return audio_sound_get_gain(song); }
	
	gainSet_Pause = false;
	function PauseSong()
	{
		if(self.IsPlaying())
		{
			if(!gainSet_Pause)
			{
				self.Gain(-1,50);
				gainSet_Pause = true;
			}
			if(self.GetGain() <= 0)
			{
				audio_pause_sound(song);
				gainSet_Pause = false;
			}
		}
		else
		{
			gainSet_Pause = false;
		}
	}
	function HardPause()
	{
		if(self.IsPlaying())
		{
			audio_pause_sound(song);
		}
	}
	function ResumeSong()
	{
		self.Gain(1,50);
		audio_resume_sound(song);
	}
	gainSet_Stop = false;
	function FadeStop(time)
	{
		if(self.IsPlaying())
		{
			if(!gainSet_Stop)
			{
				self.Gain(-1,time);
				gainSet_Stop = true;
			}
			if(self.GetGain() <= 0)
			{
				self.StopSong();
				gainSet_Stop = false;
			}
		}
		else
		{
			gainSet_Stop = false;
		}
	}
}
#endregion

global.rmMusic = new LoopedSong(noone,0,0);
global.musPrev = new LoopedSong(noone,0,0);
global.musCurrent = new LoopedSong(noone,0,0);
global.musNext = new LoopedSong(noone,0,0);

global.SilenceMusic = function()
{
	global.rmMusic = new LoopedSong(noone,0,0);
}

global.music_Title = new LoopedSong(mus_Title, 58.090, 90.858);
global.music_Prologue = new LoopedSong(mus_Prologue, 5.448, 139.500);

global.music_ItemRoom = new LoopedSong(mus_ItemRoom, 13.962, 34.698);
global.music_AmbientSilence = new LoopedSong(mus_AmbientSilence, 10.562, 27.901);

global.music_Ceres = new LoopedSong(mus_Ceres, 5.031, 19.205);
global.music_CrateriaArrival = new LoopedSong(mus_CrateriaArrival, 19.352, 86.059);
global.music_CrateriaActive = new LoopedSong(mus_CrateriaActive, 0.495, 208.025);
global.music_CrateriaMain = new LoopedSong(mus_CrateriaMain, 28.602, 238.914);
global.music_BrinstarGreen = new LoopedSong(mus_BrinstarGreen, 64.806, 166.750);
global.music_BrinstarRed = new LoopedSong(mus_BrinstarRed, 106.264, 218.838);
global.music_UpperNorfair = new LoopedSong(mus_UpperNorfair, 49.169, 107.423);
global.music_LowerNorfair = new LoopedSong(mus_LowerNorfair, 130.679, 269.051);
global.music_WreckedShip = new LoopedSong(mus_WreckedShip, 2.100, 269.217);
global.music_WreckedShip_Active = new LoopedSong(mus_WreckedShip_Active, 3.563, 270.975);
global.music_UpperMaridia = new LoopedSong(mus_UpperMaridia, 5.802, 119.178);
global.music_LowerMaridia = new LoopedSong(mus_LowerMaridia, 37.870, 115.695);
global.music_TourianGateway = new LoopedSong(mus_TourianGateway, 0.041, 88.986);
global.music_Tourian = new LoopedSong(mus_Tourian, 0.041, 221.223);

global.music_NESNorfair = new LoopedSong(mus_NESNorfair, 22.855, 101.109);
global.music_KraidsLair = new LoopedSong(mus_KraidsLair, 23.790, 233.082);

global.music_BossTension = new LoopedSong(mus_BossTension, 0.027, 62.945);
global.music_BossAwakening = new LoopedSong(mus_BossAwakening, 31.557, 63.015);
global.music_Boss1 = new LoopedSong(mus_Boss1, 0.037, 64.490);
global.music_Boss2 = new LoopedSong(mus_Boss2, 13.712, 39.692);
global.music_Boss3 = new LoopedSong(mus_Boss3, 4.830, 69.342);
global.music_MiniBoss = new LoopedSong(mus_MiniBoss, 0.295, 123.175);

global.music_Escape = new LoopedSong(mus_Escape, 26.452, 57.994);
global.music_Ending = new LoopedSong(mus_Ending, 0, 0);

global.ambiance_Rain = new LoopedSong(amb_Rain, 19.352, 86.059);

global.prevShotSndIndex = noone;
global.prevExplodeSnd = noone;
global.breakSndCounter = 0;

sndPauseArray = [
snd_Somersault,
snd_Somersault_Loop,
snd_Somersault_SJ,
snd_ScrewAttack,
snd_ScrewAttack_Loop,
snd_Charge,
snd_Charge_Loop,
snd_SpeedBooster,
snd_SpeedBooster_Loop,
snd_ShineSpark,
snd_ShineSpark_Charge,
snd_PowerBombExplode,
snd_SpiderLoop1,
snd_SpiderLoop2,
snd_BoostBall_Charge,
snd_GrappleBeam_Loop,
//snd_Elevator,
snd_InteractLoop,
snd_HealthDrainLoop,
snd_LavaDamageLoop,
snd_LiquidTopDmgLoop,
snd_LowHealthAlarm,
snd_PushBlock_Move,
snd_Kraid_DyingRoar];

global.SilenceAudio = function()
{
	for(var i = 0; i < array_length(sndPauseArray); i++)
	{
		if(audio_is_playing(sndPauseArray[i]))
		{
			audio_stop_sound(sndPauseArray[i]);
		}
	}
}