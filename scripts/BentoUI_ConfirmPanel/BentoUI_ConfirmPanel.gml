function BentoUI_ConfirmPanel(_width, _height, _rawText = [], _creatorUI, _parent = other) : BentoUI_Element(_width, _height, _rawText, _creatorUI, _parent) constructor
{
	textFont = fnt_Menu;
	textAlignY = fa_top;
	textScribbleType = UI_TextScribType.ScribDeluxe;
	
	eventDraw = function()
	{
		var _alpha = image_alpha;
		
		BentoDrawClear(, 0.65 * _alpha);
		BentoDrawSprite(sprt_UI_MessageBox, 0);
		
		drawText(,textColor);
	}
}