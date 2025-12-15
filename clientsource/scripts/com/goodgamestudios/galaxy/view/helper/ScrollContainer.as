package com.goodgamestudios.galaxy.view.helper
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.Event;
   
   public class ScrollContainer
   {
      
      private var _maskHeight:Number;
      
      private var content:DisplayObjectContainer;
      
      private var _sliderHelper:SliderHelper;
      
      private var contentMask:Shape;
      
      private var contentHeight:Number;
      
      private var _updateScrollPositionOnContentChange:Boolean;
      
      private var _fixContentHeight:Number;
      
      public function ScrollContainer(param1:Number, param2:DisplayObjectContainer, param3:MovieClip)
      {
         super();
         this._maskHeight = param1;
         this.content = param2;
         this._sliderHelper = new SliderHelper(param3);
         this._sliderHelper.sliderMovingSignal.add(this.onSliding);
         this._sliderHelper.sliderArrowUpSignal.add(this.onSliding);
         this._sliderHelper.sliderArrowDownSignal.add(this.onSliding);
         param2.addEventListener(Event.ADDED_TO_STAGE,this._onContentAddedToStage);
         param2.addEventListener(Event.ADDED,this.onContentChanged);
         param2.addEventListener(Event.REMOVED,this.onContentChanged);
         this.contentMask = new Shape();
         this.contentMask.x = param2.x;
         this.contentMask.y = param2.y;
         this._updateScrollPositionOnContentChange = true;
         if(param2.parent != null)
         {
            this._onContentAddedToStage(null);
         }
         else
         {
            param2.addEventListener(Event.ADDED_TO_STAGE,this._onContentAddedToStage);
         }
      }
      
      private function onSliding(param1:int) : void
      {
         this.update();
      }
      
      private function onContentChanged(param1:Event) : void
      {
         this.update(this._updateScrollPositionOnContentChange);
      }
      
      private function _onContentAddedToStage(param1:Event) : void
      {
         this.content.removeEventListener(Event.ADDED_TO_STAGE,this._onContentAddedToStage);
         this.content.parent.addChild(this.contentMask);
         this.update();
      }
      
      public function set fixContentHeight(param1:Number) : void
      {
         this._fixContentHeight = param1;
      }
      
      public function setToPosition(param1:int) : void
      {
         this._sliderHelper.currentPos = param1;
         this.update();
      }
      
      public function update(param1:Boolean = true) : void
      {
         var _loc2_:int = Math.round((this.contentMask.y - this.content.y) * 100 / (this.contentHeight - this._maskHeight));
         this.content.mask = null;
         if(this.content.width != 0 && this.content.height != 0)
         {
            this.contentMask.graphics.clear();
            this.contentMask.graphics.beginFill(16711935,1);
            this.contentMask.graphics.drawRect(0,0,this.content.width,this._maskHeight);
            this.contentMask.graphics.endFill();
            if(!isNaN(this._fixContentHeight) && this._fixContentHeight > 0)
            {
               this.contentHeight = this._fixContentHeight;
            }
            else
            {
               this.contentHeight = this.content.height;
            }
            this.contentMask.visible = true;
            this.content.mask = this.contentMask;
         }
         if(this._maskHeight <= this.contentHeight)
         {
            if(param1)
            {
               this._updateScroll();
               this._sliderHelper.enableButtons();
            }
            else
            {
               this._sliderHelper.setSliderPosition(0,100,_loc2_);
            }
         }
         else
         {
            this._sliderHelper.setSliderPosition(0,100,0);
            this._updateScroll();
            this._sliderHelper.disableButtons();
         }
      }
      
      private function _updateScroll() : void
      {
         this.content.y = this.contentMask.y - (this.contentHeight - this._maskHeight) * this._sliderHelper.currentPos / 100;
      }
      
      public function destroy() : void
      {
         this._sliderHelper.sliderMovingSignal.remove(this.onSliding);
         this._sliderHelper.sliderArrowUpSignal.remove(this.onSliding);
         this._sliderHelper.sliderArrowDownSignal.remove(this.onSliding);
         this.content.removeEventListener(Event.ADDED_TO_STAGE,this._onContentAddedToStage);
         this.content.removeEventListener(Event.ADDED,this.onContentChanged);
         this.content.removeEventListener(Event.REMOVED,this.onContentChanged);
      }
      
      public function get updateScrollPositionOnContentChange() : Boolean
      {
         return this._updateScrollPositionOnContentChange;
      }
      
      public function set updateScrollPositionOnContentChange(param1:Boolean) : void
      {
         this._updateScrollPositionOnContentChange = param1;
      }
      
      public function get sliderHelper() : SliderHelper
      {
         return this._sliderHelper;
      }
      
      public function get fixContentHeight() : Number
      {
         return this._fixContentHeight;
      }
      
      public function get maskHeight() : Number
      {
         return this._maskHeight;
      }
      
      public function set maskHeight(param1:Number) : void
      {
         this._maskHeight = param1;
      }
      
      public function hideMask() : void
      {
         this.contentMask.visible = false;
      }
      
      public function setButtonToolTips(param1:String, param2:String) : void
      {
         (this._sliderHelper.buttonUp as MovieClip).toolTipText = param1;
         (this._sliderHelper.buttonDown as MovieClip).toolTipText = param2;
      }
   }
}

