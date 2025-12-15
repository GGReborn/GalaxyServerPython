package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyScrollableTextComponent
   {
      
      protected static const STEP:int = 10;
      
      private var disp:MovieClip;
      
      private var startYPos:int;
      
      protected var dragChatButton:Boolean = false;
      
      protected var textfield:TextField;
      
      private var mouseOnComponent:Boolean = false;
      
      private var mouseWheelActiveOutsideComponent:Boolean;
      
      public function GalaxyScrollableTextComponent(param1:MovieClip, param2:TextField, param3:Boolean = true, param4:MovieClip = null)
      {
         super();
         this.disp = param1;
         this.mouseWheelActiveOutsideComponent = param3;
         param2.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.startYPos = param2.y;
         this.textfield = param2;
         param1.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         param1.addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         param1.addEventListener(MouseEvent.MOUSE_MOVE,this.onSliding);
         param1.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         param1.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         if(!param3)
         {
            param4.addEventListener(MouseEvent.ROLL_OVER,this.onMouseOver);
            param4.addEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
         }
         this.updateDisp();
         param1.mc_scrollHandle.btn_up.toolTipText = Constants_XML_Ids.TERMS_TT_SCROLL_UP;
         param1.mc_scrollHandle.btn_down.toolTipText = Constants_XML_Ids.TERMS_TT_SCROLL_DOWN;
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         this.mouseOnComponent = false;
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         this.mouseOnComponent = true;
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.disp.mc_scrollHandle.btn_up:
               this.scrollUp();
               break;
            case this.disp.mc_scrollHandle.btn_down:
               this.scrollDown();
               break;
            case this.disp.mc_scrollHandle.mc_sliderbar:
               this.onSliderClick(param1.localY);
         }
      }
      
      private function onSliderClick(param1:Number) : void
      {
         this.disp.mc_scrollHandle.btn_slider.y = Math.min(Math.max(param1,this.disp.mc_scrollHandle.mc_sliderbar.y),this.disp.mc_scrollHandle.mc_sliderbar.y + this.disp.mc_scrollHandle.mc_sliderbar.height);
         var _loc2_:Number = (this.disp.mc_scrollHandle.btn_slider.y - this.disp.mc_scrollHandle.mc_sliderbar.y) / this.disp.mc_scrollHandle.mc_sliderbar.height;
         _loc2_ = Math.min(Math.max(_loc2_,0),1);
         this.textfield.y = this.startYPos - _loc2_ * (this.textfield.height - this.disp.mc_InputChatMask.height);
         this.handleButtonStates();
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         this.dragChatButton = false;
      }
      
      protected function onMouseWheel(param1:MouseEvent) : void
      {
         if(!this.mouseWheelActiveOutsideComponent && !this.mouseOnComponent)
         {
            return;
         }
         if(param1.delta > 0)
         {
            this.scrollUp();
         }
         else if(param1.delta < 0)
         {
            this.scrollDown();
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !param1.target.enabled)
         {
            return;
         }
         if(param1.target == this.disp.mc_scrollHandle.btn_slider)
         {
            this.dragChatButton = true;
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         this.textfield.height = Math.max(this.textfield.textHeight + 20,this.disp.mc_InputChatMask.height - 1);
         if(this.textfield.height < this.disp.mc_InputChatMask.height)
         {
            this.disp.mc_scrollHandle.visible = false;
            this.textfield.y = this.startYPos;
         }
         else
         {
            this.disp.mc_scrollHandle.visible = true;
            if(this.textfield.caretIndex >= this.textfield.length)
            {
               this.textfield.y = this.startYPos - (this.textfield.height - this.disp.mc_InputChatMask.height);
            }
         }
         this.updateDisp();
      }
      
      public function updateDisp() : void
      {
         var _loc1_:Number = NaN;
         this.textfield.height = Math.max(this.textfield.textHeight + 20,this.disp.mc_InputChatMask.height - 1);
         if(this.textfield.height < this.disp.mc_InputChatMask.height)
         {
            this.textfield.y = this.startYPos;
            this.disp.mc_scrollHandle.btn_slider.y = this.disp.mc_scrollHandle.mc_sliderbar.y;
            this.disp.mc_scrollHandle.visible = false;
         }
         else
         {
            this.disp.mc_scrollHandle.visible = true;
            this.disp.mc_scrollHandle.mc_sliderbar.alpha = 0;
            _loc1_ = (this.startYPos - this.textfield.y) / (this.textfield.height - this.disp.mc_InputChatMask.height);
            _loc1_ = Math.min(Math.max(_loc1_,0),1);
            this.disp.mc_scrollHandle.btn_slider.y = this.disp.mc_scrollHandle.mc_sliderbar.y + this.disp.mc_scrollHandle.mc_sliderbar.height * _loc1_;
         }
         this.handleButtonStates();
      }
      
      protected function scrollUp() : void
      {
         this.textfield.y = Math.min(this.textfield.y + STEP,this.startYPos);
         this.updateDisp();
      }
      
      protected function scrollDown() : void
      {
         if(this.textfield.y + this.textfield.height > this.disp.mc_InputChatMask.y + this.disp.mc_InputChatMask.height)
         {
            this.textfield.y = Math.max(this.textfield.y - STEP,this.startYPos - (this.textfield.height - this.disp.mc_InputChatMask.height));
         }
         this.updateDisp();
      }
      
      protected function scrollToEnd() : void
      {
         if(this.textfield.height > this.disp.mc_InputChatMask.height)
         {
            this.textfield.y = this.startYPos - (this.textfield.height - this.disp.mc_InputChatMask.height);
         }
         this.updateDisp();
      }
      
      public function scrollToStart() : void
      {
         this.textfield.y = this.startYPos;
         this.updateDisp();
      }
      
      protected function onSliding(param1:MouseEvent) : void
      {
         if(!param1.buttonDown)
         {
            return;
         }
         if(!this.dragChatButton)
         {
            return;
         }
         this.disp.mc_scrollHandle.btn_slider.y = Math.min(Math.max(this.disp.mc_scrollHandle.mouseY,this.disp.mc_scrollHandle.mc_sliderbar.y),this.disp.mc_scrollHandle.mc_sliderbar.y + this.disp.mc_scrollHandle.mc_sliderbar.height);
         var _loc2_:Number = (this.disp.mc_scrollHandle.btn_slider.y - this.disp.mc_scrollHandle.mc_sliderbar.y) / this.disp.mc_scrollHandle.mc_sliderbar.height;
         _loc2_ = Math.min(Math.max(_loc2_,0),1);
         this.textfield.y = this.startYPos - _loc2_ * (this.textfield.height - this.disp.mc_InputChatMask.height);
         this.handleButtonStates();
      }
      
      private function handleButtonStates() : void
      {
         var _loc1_:Number = (this.disp.mc_scrollHandle.btn_slider.y - this.disp.mc_scrollHandle.mc_sliderbar.y) / this.disp.mc_scrollHandle.mc_sliderbar.height;
         _loc1_ = Math.min(Math.max(_loc1_,0),1);
         if(_loc1_ < 1)
         {
            this.disp.mc_scrollHandle.btn_down.enableButton = true;
         }
         else
         {
            this.disp.mc_scrollHandle.btn_down.enableButton = false;
         }
         if(_loc1_ > 0)
         {
            this.disp.mc_scrollHandle.btn_up.enableButton = true;
         }
         else
         {
            this.disp.mc_scrollHandle.btn_up.enableButton = false;
         }
      }
   }
}

