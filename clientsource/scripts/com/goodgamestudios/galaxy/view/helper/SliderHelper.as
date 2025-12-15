package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class SliderHelper
   {
      
      private var sliderMC:MovieClip;
      
      private var _buttonDown:BasicStateButton;
      
      private var _buttonUp:BasicStateButton;
      
      private var buttonSlider:BasicStateButton;
      
      private var sliderBar:MovieClip;
      
      private var _currentPos:int;
      
      public var stepSize:int = 10;
      
      public var sliderMovingSignal:IntSignal = new IntSignal();
      
      public var sliderArrowUpSignal:IntSignal = new IntSignal();
      
      public var sliderArrowDownSignal:IntSignal = new IntSignal();
      
      public var sliderStopSignal:NoneValueSignal = new NoneValueSignal();
      
      public function SliderHelper(param1:MovieClip)
      {
         super();
         this.sliderMC = param1;
         if(this.sliderMC.hasOwnProperty("btn_up"))
         {
            this._buttonUp = this.sliderMC["btn_up"];
            this._buttonUp.addEventListener(MouseEvent.CLICK,this.onClickButtonUp);
         }
         if(this.sliderMC.hasOwnProperty("btn_down"))
         {
            this._buttonDown = this.sliderMC["btn_down"];
            this._buttonDown.addEventListener(MouseEvent.CLICK,this.onClickButtonDown);
         }
         if(this.sliderMC.hasOwnProperty("btn_slider"))
         {
            this.buttonSlider = this.sliderMC["btn_slider"];
            this.buttonSlider.addEventListener(MouseEvent.MOUSE_DOWN,this.onSliderMouseDown);
         }
         if(this.sliderMC.hasOwnProperty("mc_sliderbar"))
         {
            this.sliderBar = this.sliderMC["mc_sliderbar"];
            this.sliderBar.addEventListener(MouseEvent.CLICK,this.onClickSlider);
            this.sliderBar.alpha = 0;
         }
         this.sliderMC.parent.addEventListener(MouseEvent.ROLL_OVER,this.onOverScrollContainer);
         this.sliderMC.parent.addEventListener(MouseEvent.ROLL_OUT,this.onOutScrollContainer);
      }
      
      public function enableButtons() : void
      {
         this.handleButtonStates();
      }
      
      public function disableButtons() : void
      {
         this._buttonUp.enableButton = false;
         this._buttonDown.enableButton = false;
         this.buttonSlider.enableButton = false;
      }
      
      public function get currentPos() : int
      {
         return this._currentPos;
      }
      
      public function set currentPos(param1:int) : void
      {
         this.setSliderPosition(0,100,param1);
      }
      
      private function onOverScrollContainer(param1:MouseEvent) : void
      {
         this.sliderMC.parent.addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
      }
      
      private function onOutScrollContainer(param1:MouseEvent) : void
      {
         this.sliderMC.parent.removeEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
      }
      
      private function onSliderMouseDown(param1:MouseEvent) : void
      {
         if(!this.buttonSlider.enabled)
         {
            return;
         }
         this.buttonSlider.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onSliding);
         this.buttonSlider.stage.addEventListener(MouseEvent.MOUSE_UP,this.onStopSliding);
      }
      
      private function onStopSliding(param1:MouseEvent) : void
      {
         this.handleButtonStates();
         this.buttonSlider.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.onSliding);
         this.buttonSlider.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onStopSliding);
         this.sliderStopSignal.signal();
      }
      
      private function handleButtonStates() : void
      {
         if(this._currentPos < 100)
         {
            this._buttonDown.enableButton = true;
         }
         else
         {
            this._buttonDown.enableButton = false;
         }
         if(this._currentPos > 1)
         {
            this._buttonUp.enableButton = true;
         }
         else
         {
            this._buttonUp.enableButton = false;
         }
         this.buttonSlider.enableButton = true;
      }
      
      private function onSliding(param1:MouseEvent) : void
      {
         this._buttonDown.enableButton = false;
         this._buttonUp.enableButton = false;
         if(!param1.buttonDown)
         {
            return;
         }
         if(this.sliderBar.height > this.sliderBar.width)
         {
            this.verticalSlider(this.sliderBar.mouseY - this._currentPos * (this.sliderBar.height / this.sliderBar.scaleY) / 100);
         }
         else
         {
            this.horizontalSlider(this.sliderBar.mouseX - this._currentPos * this.sliderBar.width / 100);
         }
         this.sliderMovingSignal.signal(this._currentPos);
      }
      
      private function verticalSlider(param1:Number) : void
      {
         var _loc2_:int = this.buttonSlider.y + param1;
         if(_loc2_ <= this.sliderBar.height + this.sliderBar.y && _loc2_ >= this.sliderBar.y)
         {
            this.buttonSlider.y = _loc2_;
         }
         var _loc3_:int = this.buttonSlider.y - this.sliderBar.y;
         var _loc4_:int = this.sliderBar.height;
         this._currentPos = 100 - (_loc4_ - _loc3_) / _loc4_ * 100;
      }
      
      private function horizontalSlider(param1:Number) : void
      {
         var _loc2_:int = this.buttonSlider.x + param1;
         if(_loc2_ <= this.sliderBar.width + this.sliderBar.x && _loc2_ >= this.sliderBar.x)
         {
            this.buttonSlider.x = _loc2_;
         }
         var _loc3_:int = this.buttonSlider.x - this.sliderBar.x;
         var _loc4_:int = this.sliderBar.width;
         this._currentPos = 100 - (_loc4_ - _loc3_) / _loc4_ * 100;
      }
      
      private function onClickButtonUp(param1:MouseEvent) : void
      {
         if(!this._buttonUp.enabled)
         {
            return;
         }
         this._currentPos = MathBase.max(0,this._currentPos - this.stepSize);
         this.updateSliderButton();
         this.handleButtonStates();
         this.sliderArrowDownSignal.signal(this._currentPos);
      }
      
      private function onClickButtonDown(param1:MouseEvent) : void
      {
         if(!this._buttonDown.enabled)
         {
            return;
         }
         this._currentPos = MathBase.min(100,this._currentPos + this.stepSize);
         this.updateSliderButton();
         this.handleButtonStates();
         this.sliderArrowUpSignal.signal(this._currentPos);
      }
      
      private function onClickSlider(param1:MouseEvent) : void
      {
         if(!this.buttonSlider.enabled)
         {
            return;
         }
         if(this.sliderBar.height > this.sliderBar.width)
         {
            this.verticalSlider(param1.localY - this._currentPos * this.sliderBar.height / 100);
         }
         else
         {
            this.horizontalSlider(param1.localX - this._currentPos * this.sliderBar.width / 100);
         }
         this.sliderMovingSignal.signal(this._currentPos);
      }
      
      private function onMouseWheel(param1:MouseEvent) : void
      {
         if(param1.delta > 0)
         {
            if(!this._buttonUp.enabled)
            {
               return;
            }
            this._currentPos = MathBase.max(0,this._currentPos - this.stepSize);
            this.updateSliderButton();
            this.sliderArrowDownSignal.signal(this._currentPos);
         }
         else if(param1.delta < 0)
         {
            if(!this._buttonDown.enabled || this._currentPos == 100)
            {
               return;
            }
            this._currentPos = MathBase.min(100,this._currentPos + this.stepSize);
            this.updateSliderButton();
            this.sliderArrowUpSignal.signal(this._currentPos);
         }
         this.handleButtonStates();
      }
      
      private function updateSliderButton() : void
      {
         if(this.buttonSlider)
         {
            if(this.sliderBar.height > this.sliderBar.width)
            {
               this.buttonSlider.y = this.sliderBar.height * this._currentPos / 100 + this.sliderBar.y;
            }
            else
            {
               this.buttonSlider.x = this.sliderBar.width * this._currentPos / 100 + this.sliderBar.x;
            }
         }
      }
      
      public function setSliderPosition(param1:int, param2:int, param3:int) : void
      {
         param3 = MathBase.max(param1,MathBase.min(param2,param3));
         this._currentPos = Math.ceil((param3 - param1) / ((param2 - param1) / 100));
         this.updateSliderButton();
         this.handleButtonStates();
      }
      
      public function destroy() : void
      {
         if(this._buttonDown)
         {
            this._buttonDown.removeEventListener(MouseEvent.CLICK,this.onClickButtonDown);
         }
         if(this._buttonUp)
         {
            this._buttonUp.removeEventListener(MouseEvent.CLICK,this.onClickButtonUp);
         }
         if(this.buttonSlider)
         {
            this.buttonSlider.removeEventListener(MouseEvent.MOUSE_DOWN,this.onSliderMouseDown);
         }
         if(this.sliderBar)
         {
            this.sliderBar.removeEventListener(MouseEvent.CLICK,this.onClickSlider);
         }
         this.sliderMC.parent.addEventListener(MouseEvent.ROLL_OVER,this.onOverScrollContainer);
         this.sliderMC.parent.addEventListener(MouseEvent.ROLL_OUT,this.onOutScrollContainer);
      }
      
      public function get buttonDown() : BasicStateButton
      {
         return this._buttonDown;
      }
      
      public function get buttonUp() : BasicStateButton
      {
         return this._buttonUp;
      }
   }
}

