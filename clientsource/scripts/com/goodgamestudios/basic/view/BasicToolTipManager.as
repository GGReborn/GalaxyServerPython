package com.goodgamestudios.basic.view
{
   import com.goodgamestudios.basic.event.BasicToolTipEvent;
   import com.goodgamestudios.basic.event.LanguageDataEvent;
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class BasicToolTipManager
   {
      
      public static const TOOLTIP_LABEL:String = "toolTipText";
      
      protected const TEXT_BORDER:int = 30;
      
      protected var ARROW_HEIGHT:int = 8;
      
      protected var ARROW_OFFSET:int = 5;
      
      protected const TIP_SPACE:int = 5;
      
      protected const MIN_WIDTH:int = 60;
      
      protected var _max_width:int = 200;
      
      protected var textFieldHeightAdditive:int = 5;
      
      protected var textFieldWidthAdditive:int = 5;
      
      protected var backGroundHeightAdditive:int = 0;
      
      protected var _standardTextFieldY:int;
      
      protected var _target:DisplayObject;
      
      protected var _tooltipLayer:Sprite;
      
      protected var _disp:Sprite;
      
      protected var _tooltipBody:MovieClip;
      
      protected var _tooltipArrow:MovieClip;
      
      protected var _background:Sprite;
      
      protected var _textField:TextField;
      
      protected var _ggsTextField:IBasicGGSTextField;
      
      protected var toolTipHeight:Number;
      
      public function BasicToolTipManager(param1:Sprite, param2:Class, param3:Class)
      {
         super();
         this._tooltipLayer = param1;
         this._tooltipLayer.mouseChildren = false;
         this._tooltipLayer.mouseEnabled = false;
         this._disp = new Sprite();
         this._tooltipLayer.addEventListener(BasicToolTipEvent.TOOLTIP_HIDE,this.onHide);
         this._tooltipBody = new param2();
         this._tooltipArrow = new param3();
         this._disp.mouseChildren = false;
         this._disp.mouseEnabled = false;
         this._disp.addChild(this._tooltipArrow);
         this._disp.addChild(this._tooltipBody);
         this._tooltipLayer.addChild(this._disp);
         this._textField = this._tooltipBody.txt_label;
         this._standardTextFieldY = this._textField.y;
         this._background = this._tooltipBody.background;
         this.updateTextField();
         this.hide();
         this.toolTipHeight = this._disp.getBounds(this._disp).height;
         this.languageFontmanager.addEventListener(LanguageDataEvent.FONT_LOAD_COMPLETE,this.onFontsLoaded);
      }
      
      protected function onFontsLoaded(param1:LanguageDataEvent) : void
      {
         this.updateTextField();
      }
      
      public function destroy() : void
      {
         this._tooltipLayer.removeEventListener(BasicToolTipEvent.TOOLTIP_HIDE,this.onHide);
         this.languageFontmanager.removeEventListener(LanguageDataEvent.FONT_LOAD_COMPLETE,this.onFontsLoaded);
      }
      
      protected function updateTextField() : void
      {
         this._textField.y = this._standardTextFieldY;
      }
      
      protected function get languageFontmanager() : BasicLanguageFontManager
      {
         return BasicLanguageFontManager.getInstance();
      }
      
      private function onHide(param1:BasicToolTipEvent) : void
      {
         this.hide();
      }
      
      public function show(param1:Object, param2:DisplayObject = null) : void
      {
         if(param1 == null)
         {
            return;
         }
         this.updatePosition();
         if(this._ggsTextField)
         {
            this._ggsTextField.width = this._max_width;
         }
         else
         {
            this._textField.width = this._max_width;
         }
         if(this._ggsTextField)
         {
            this._ggsTextField.height = 2000;
         }
         else
         {
            this._textField.height = 2000;
         }
         this._target = param2;
         var _loc3_:Rectangle = this._target.getBounds(null);
         if(Boolean(this._textField) && Boolean(this._background))
         {
            this.assignToolTipText(param1);
            if(this._ggsTextField.multiline)
            {
               this._ggsTextField.width = this._max_width;
            }
            this._ggsTextField.width = this._ggsTextField.textWidth + this.textFieldWidthAdditive;
            this._ggsTextField.height = this._ggsTextField.textHeight + this.textFieldHeightAdditive;
            this._ggsTextField.x = -(this._ggsTextField.width * 0.5);
            this._ggsTextField.y = -this._ggsTextField.height;
            this._background.width = Math.max(this.MIN_WIDTH,this._ggsTextField.width + this.TEXT_BORDER);
            if(this._ggsTextField.multiline)
            {
               this._background.height = this._ggsTextField.height + this.backGroundHeightAdditive;
            }
            this.toolTipHeight = this._background.height;
         }
         var _loc4_:int = this._background.width * 0.5;
         var _loc5_:Point = this._target.parent.localToGlobal(new Point(this._target.x,this._target.y));
         var _loc6_:int = _loc5_.x;
         var _loc7_:int = _loc5_.y;
         this._tooltipArrow.scaleY = 1;
         if(_loc6_ + _loc4_ > this._disp.stage.stageWidth)
         {
            this._disp.x = this._disp.stage.stageWidth - _loc4_ - this.TIP_SPACE;
            this._tooltipArrow.x = MathBase.min(int(this._background.width * 0.5 - 10),int(this._disp.globalToLocal(new Point(_loc5_.x,0)).x));
         }
         else if(_loc6_ - _loc4_ < 0)
         {
            this._disp.x = _loc4_ + this.TIP_SPACE;
            this._tooltipArrow.x = this._disp.globalToLocal(new Point(_loc5_.x,0)).x;
         }
         else
         {
            this._disp.x = _loc6_;
            this._tooltipArrow.x = 0;
         }
         if(_loc7_ + (_loc3_.top - this.toolTipHeight - this.ARROW_OFFSET - this.ARROW_HEIGHT) * this._disp.scaleY < 0)
         {
            _loc7_ = this.flipHorizontalToolTip(this.toolTipHeight,_loc3_,_loc5_);
         }
         else
         {
            _loc7_ += (_loc3_.top - this.ARROW_HEIGHT - this.ARROW_OFFSET) * this._disp.scaleY;
            this._tooltipArrow.y = 0;
         }
         this._disp.y = _loc7_;
         this._disp.visible = true;
         this._target.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
      }
      
      protected function assignToolTipText(param1:Object) : void
      {
         if(this._ggsTextField != null)
         {
            this._ggsTextField.textContentVO = new LocalizationVO(String(param1));
         }
         else
         {
            this._ggsTextField = this.textFieldManager.registerTextField(this._textField,new LocalizationVO(String(param1)));
         }
      }
      
      protected function flipHorizontalToolTip(param1:int, param2:Rectangle, param3:Point) : int
      {
         this._tooltipArrow.scaleY = -1;
         this._tooltipArrow.y = -this.toolTipHeight;
         return param3.y + (param2.bottom + param1 + this.ARROW_OFFSET + this.ARROW_HEIGHT) * this._disp.scaleY;
      }
      
      public function updatePosition() : void
      {
      }
      
      public function hideAdvancedTooltip() : void
      {
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function get disp() : Sprite
      {
         return this._disp;
      }
      
      public function hide() : void
      {
         this._disp.visible = false;
         if(this._target)
         {
            this._target.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         }
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

