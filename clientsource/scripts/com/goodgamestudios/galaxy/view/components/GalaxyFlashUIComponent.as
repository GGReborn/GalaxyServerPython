package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.basic.view.FlashUIComponent;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class GalaxyFlashUIComponent extends FlashUIComponent implements IGalaxyViewComponent
   {
      
      private var _locked:Boolean = false;
      
      public function GalaxyFlashUIComponent(param1:DisplayObject)
      {
         super(param1);
         if(param1.stage)
         {
            onAddedToStage(new Event(""));
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.addEventsOnInit();
      }
      
      public function addEventsOnInit() : void
      {
      }
      
      override public function show() : void
      {
         super.show();
         this.addEventsOnShow();
      }
      
      public function addEventsOnShow() : void
      {
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
            return;
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.hide();
            }
            return;
         }
      }
      
      override protected function onRemovedFromStage(param1:Event) : void
      {
         super.onRemovedFromStage(param1);
         this.hide();
         this.destroy();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.removeEventsOnDestroy();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeEventsOnHide();
      }
      
      public function removeEventsOnDestroy() : void
      {
      }
      
      public function removeEventsOnHide() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function get locked() : Boolean
      {
         return this._locked;
      }
      
      public function unlocked() : void
      {
         this._locked = false;
      }
      
      public function lock() : void
      {
         this._locked = true;
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

