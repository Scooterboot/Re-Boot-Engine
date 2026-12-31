/// @description Initialize
clampCam = true;
pauseFlag = false;

enum CamLimit
{
	Left,
	Right,
	Top,
	Bottom
}
camLimitDef[CamLimit.Left] = 32;
camLimitDef[CamLimit.Right] = 32;
camLimitDef[CamLimit.Top] = 16;
camLimitDef[CamLimit.Bottom] = 16;

for(var i = 0; i < 4; i++)
{
	camLimitMax[i] = camLimitDef[i];
	camLimit[i] = camLimitDef[i];
}

camLimit_ExtraX = 32;
camLimit_ExtraY = 32;

cLimIncrVelX = 1;
cLimIncrVelY = 1;
cLimIncrSpd = 0.0375;
cLimDecrVelX = 1;
cLimDecrVelY = 1;
cLimDecrSpd = 0.01875;

function CamLimitIncr(_limit, _max, _incrSpd, _decrSpd, _pos)
{
	if(_limit < _max)
	{
		_limit = max(_limit,min(_pos,0));
		_limit = min(_limit+_incrSpd,_max);
	}
	if(_limit > _max)
	{
		_limit = min(_limit,max(_pos,0));
		_limit = max(_limit-_decrSpd,_max);
	}
	return _limit;
}

velX = 0;
velY = 0;
fVelX = velX;
fVelY = velY;
camSpeedX = 0;
camSpeedY = 0;
xDir = 0;
yDir = 0;
camKey = false;
playerX = x + (global.resWidth/2);
playerY = y + (global.resHeight/2);
playerXRayX = playerX;
playerXRayY = playerY;
targetX = playerX;
targetY = playerY;
if(instance_exists(obj_Player))
{
	playerX = obj_Player.x;
	playerY = obj_Player.y;
	targetX = playerX;
	targetY = playerY;
}
prevPlayerX = playerX;
prevPlayerY = playerY;

stallX = false;
stallY = false;

function camWidth()
{
	return ceil(global.zoomResWidth);
}
function camWidth_NonWide()
{
	return ceil(global.ogResWidth*global.zoomScale);
}
function camHeight()
{
	return ceil(global.zoomResHeight);
}

colList = ds_list_create();

function camera_collide(colX, colY, dsList, _wMod = 0, _hMod = 0)
{
	var _x = x+colX,
		_y = y+colY,
		centerX = _x + self.camWidth()/2,
		centerY = _y + self.camHeight()/2,
		_pX = obj_Player.x,
		_pY = obj_Player.y;
	
	var _num = collision_rectangle_list(_x - _wMod, _y - _hMod, _x+self.camWidth() + _wMod, _y+self.camHeight() + _hMod,obj_CamTile,false,true,dsList,true);
	
	var wDiff = abs(self.camWidth() - self.camWidth_NonWide())/2;
	_num += collision_rectangle_list(_x+wDiff - _wMod, _y - _hMod, _x+wDiff+self.camWidth_NonWide() + _wMod, _y+self.camHeight() + _hMod,obj_CamTile_NonWScreen,false,true,dsList,true);
	
	if(_num > 0)
	{
		for(var i = _num-1; i >= 0; i--)
		{
			var col = colList[| i];
			if(!instance_exists(col)) { continue; }
			if(!col.diamondCollision) { continue; }
			
			var resWidth = self.camWidth();
			if(col.object_index == obj_CamTile_NonWScreen || object_is_ancestor(col.object_index,obj_CamTile_NonWScreen))
			{
				resWidth = self.camWidth_NonWide();
			}
			
			var _colL = centerX - (resWidth/2),
				_colR = centerX + (resWidth/2);
			var amt = 0;
			//if(col.bbox_bottom < centerY)
			if(col.bbox_bottom < _pY)
			{
				//amt = clamp((centerY-col.bbox_bottom) / (self.camHeight()/2), 0, 1);
				var _height = _pY - _y;
				amt = clamp((_pY-col.bbox_bottom) / _height, 0, 1);
			}
			//if(centerY < col.bbox_top)
			if(_pY < col.bbox_top)
			{
				//amt = clamp((col.bbox_top-centerY) / (self.camHeight()/2), 0, 1);
				var _height = (_y+self.camHeight()) - _pY;
				amt = clamp((col.bbox_top-_pY) / _height, 0, 1);
			}
			_colL = scr_round(lerp(_colL, centerX, amt));
			_colR = scr_round(lerp(_colR, centerX, amt));
			
			var _colT = centerY - (self.camHeight()/2),
				_colB = centerY + (self.camHeight()/2);
			amt = 0;
			//if(col.bbox_right < centerX)
			if(col.bbox_right < _pX)
			{
				//amt = clamp((centerX-col.bbox_right) / (resWidth/2), 0, 1);
				var _width = _pX - (centerX - (resWidth/2));
				amt = clamp((_pX-col.bbox_right) / _width, 0, 1);
			}
			//if(centerX < col.bbox_left)
			if(_pX < col.bbox_left)
			{
				//amt = clamp((col.bbox_left-centerX) / (resWidth/2), 0, 1);
				var _width = (centerX + (resWidth/2)) - _pX;
				amt = clamp((col.bbox_left-_pX) / _width, 0, 1);
			}
			_colT = scr_round(lerp(_colT, centerY, amt));
			_colB = scr_round(lerp(_colB, centerY, amt));
				
			//if(col.bbox_right < _colL-_wMod || col.bbox_left > _colR+_wMod ||
			//	col.bbox_bottom < _colT-_hMod || col.bbox_top > _colB+_hMod)
			if((col.bbox_right < _colL-_wMod && col.bbox_bottom < _colT-_hMod) ||
				(col.bbox_right < _colL-_wMod && col.bbox_top > _colB+_hMod) ||
				(col.bbox_left > _colR+_wMod && col.bbox_bottom < _colT-_hMod) ||
				(col.bbox_left > _colR+_wMod && col.bbox_top > _colB+_hMod))
			{
				ds_list_delete(dsList, i);
			}
		}
	}
	
	return ds_list_size(dsList);
}