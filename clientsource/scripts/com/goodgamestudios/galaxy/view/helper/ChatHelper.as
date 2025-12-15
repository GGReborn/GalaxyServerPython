package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class ChatHelper
   {
      
      public var chatslider:SliderHelper;
      
      protected var chatHeight:int = 0;
      
      protected var _chatcomponent:MovieClip;
      
      protected var shown:Boolean;
      
      public function ChatHelper(param1:MovieClip)
      {
         super();
         this._chatcomponent = param1;
         this.chatslider = new SliderHelper(this._chatcomponent.mc_chatslider);
         this._chatcomponent.addEventListener(MouseEvent.CLICK,this.onClick);
         this.chatslider.sliderArrowDownSignal.add(this.onChatSliding);
         this.chatslider.sliderArrowUpSignal.add(this.onChatSliding);
         this.chatslider.sliderMovingSignal.add(this.onChatSliding);
         this.chatslider.buttonUp.addEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.chatslider.buttonUp.addEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         this.chatslider.buttonDown.addEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.chatslider.buttonDown.addEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         this.chatslider.stepSize = 20;
         this._chatcomponent.mc_textHolder.mask = this.chatcomponent.mc_mask;
      }
      
      private function onScrollBtnOver(param1:MouseEvent) : void
      {
         var _loc2_:String = "";
         if(param1.target == this.chatslider.buttonUp)
         {
            _loc2_ = Constants_XML_Ids.TERMS_TT_SCROLL_UP;
         }
         else
         {
            _loc2_ = Constants_XML_Ids.TERMS_TT_SCROLL_DOWN;
         }
         if(_loc2_)
         {
            this.layoutManager.tooltipManager.show(_loc2_,param1.target as DisplayObject);
         }
      }
      
      private function onScrollBtnOut(param1:MouseEvent) : void
      {
         this.layoutManager.tooltipManager.hide();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target == this._chatcomponent.btn_chatenter)
         {
            this.onSendMsg();
         }
      }
      
      public function enableSendMsg(param1:Boolean) : void
      {
         (this._chatcomponent.btn_chatenter as MovieClip).enabled = param1;
      }
      
      public function enableSliderButtons(param1:Boolean) : void
      {
         (this._chatcomponent.mc_chatslider.btn_up as BasicButton).enableButton = param1;
         (this._chatcomponent.mc_chatslider.btn_down as BasicButton).enableButton = param1;
         (this._chatcomponent.mc_chatslider.btn_slider as BasicButton).enableButton = param1;
      }
      
      public function onSendMsg() : void
      {
      }
      
      protected function scrollToEnd() : void
      {
         if(this.extraChatHeight > this._chatcomponent.mc_mask.height)
         {
            this._chatcomponent.mc_textHolder.y = this._chatcomponent.mc_mask.y - (this.extraChatHeight - this._chatcomponent.mc_mask.height);
         }
         this.updateSlider();
      }
      
      private function onChatSliding(param1:int) : void
      {
         if(this.extraChatHeight <= this._chatcomponent.mc_mask.height)
         {
            return;
         }
         this._chatcomponent.mc_textHolder.y = this._chatcomponent.mc_mask.y - (this.extraChatHeight - this._chatcomponent.mc_mask.height) * param1 * 0.01;
      }
      
      private function updateSlider() : void
      {
         if(this.extraChatHeight < this._chatcomponent.mc_mask.height)
         {
            return;
         }
         var _loc1_:int = this._chatcomponent.mc_textHolder.y - this._chatcomponent.mc_mask.y;
         var _loc2_:int = -(this.extraChatHeight - this._chatcomponent.mc_mask.height);
         var _loc3_:int = 100 - (_loc2_ - _loc1_) / _loc2_ * 100;
         this._chatcomponent.mc_chatslider.btn_slider.y = this._chatcomponent.mc_chatslider.mc_sliderbar.y + this._chatcomponent.mc_chatslider.mc_sliderbar.height * _loc3_ * 0.01;
      }
      
      protected function get extraChatHeight() : int
      {
         return this.chatHeight + 5;
      }
      
      public function show() : void
      {
         this.shown = true;
      }
      
      public function hide() : void
      {
         this.shown = false;
      }
      
      public function init() : void
      {
         this.chatHeight = 0;
         this._chatcomponent.txt_chatmsg.text = "";
         this._chatcomponent.mc_textHolder.clear();
         this._chatcomponent.mc_textHolder.y = this._chatcomponent.mc_mask.y;
      }
      
      public function get isInFocus() : Boolean
      {
         return this.shown;
      }
      
      public function destroy() : void
      {
         this._chatcomponent.removeEventListener(MouseEvent.CLICK,this.onClick);
         this.chatslider.sliderArrowDownSignal.remove(this.onChatSliding);
         this.chatslider.sliderArrowUpSignal.remove(this.onChatSliding);
         this.chatslider.sliderMovingSignal.remove(this.onChatSliding);
         this.chatslider.buttonUp.removeEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.chatslider.buttonUp.removeEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         this.chatslider.buttonDown.removeEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.chatslider.buttonDown.removeEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         if(this.chatslider)
         {
            this.chatslider.destroy();
         }
         this.chatslider = null;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function get chatcomponent() : MovieClip
      {
         return this._chatcomponent;
      }
   }
}

