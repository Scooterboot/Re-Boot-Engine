
function draw_scribble_outline(_scrib, _x, _y, _col = c_white, _alph = 1, _outCol = c_black, _outAlph = 1, _outCorners = true)
{
	///@param scribble
	///@param x
	///@param y
	///@param color=white
	///@param alpha=1
	///@param outlineColor=black
	///@param outlineAlpha=1
	///@param outlineCorners=true
	
	//_scrib.blend(_outCol,_outAlph).draw(_x+_outOffX, _y+_outOffY);
	var k = _outCorners ? 8 : 4;
	for(var i = 0; i < k; i++)
	{
		var _outDir = i * (360/k),
			_outOffX = scr_ceil(lengthdir_x(1, _outDir)),
			_outOffY = scr_ceil(lengthdir_y(1, _outDir));
		_scrib.blend(_outCol,_outAlph).draw(_x+_outOffX, _y+_outOffY);
	}
	_scrib.blend(_col,_alph).draw(_x, _y);
}

function draw_ScribbleJr_outline(_scribJr, _x, _y, _col = c_white, _alph = 1, _outCol = c_black, _outAlph = 1, _outCorners = true)
{
	///@param ScribbleJr
	///@param x
	///@param y
	///@param color=white
	///@param alpha=1
	///@param outlineColor=black
	///@param outlineAlpha=1
	///@param outlineCorners=true
	
	//_scribJr.Draw(_x+_outOffX, _y+_outOffY, _outCol, _outAlph);
	var k = _outCorners ? 8 : 4;
	for(var i = 0; i < k; i++)
	{
		var _outDir = i * (360/k),
			_outOffX = scr_ceil(lengthdir_x(1, _outDir)),
			_outOffY = scr_ceil(lengthdir_y(1, _outDir));
		_scribJr.Draw(_x+_outOffX, _y+_outOffY, _outCol, _outAlph);
	}
	_scribJr.Draw(_x, _y, _col, _alph);
}
