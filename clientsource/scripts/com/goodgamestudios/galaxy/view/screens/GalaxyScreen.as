package com.goodgamestudios.galaxy.view.screens
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.basic.view.screens.BasicScreen;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.components.IGalaxyViewComponent;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class GalaxyScreen extends BasicScreen implements IGalaxyViewComponent
   {
      
      private var _background:Sprite;
      
      private var _backgroundColor:uint;
      
      public function GalaxyScreen(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.addEventsOnInit();
      }
      
      protected function drawBackground(param1:Sprite, param2:uint) : void
      {
         this._backgroundColor = param2;
         if(Boolean(this._background) && param1.contains(this._background))
         {
            param1.removeChild(this._background);
         }
         this._background = new Sprite();
         this._background.graphics.beginFill(this._backgroundColor,1);
         this._background.graphics.drawRect(0,0,1,1);
         this._background.graphics.endFill();
         this._background.addEventListener(Event.ADDED_TO_STAGE,this.onBGAddedToStage);
         param1.addChildAt(this._background,0);
      }
      
      private function onBGAddedToStage(param1:Event) : void
      {
         this._background.removeEventListener(Event.ADDED_TO_STAGE,this.onBGAddedToStage);
         this._background.stage.addEventListener(Event.RESIZE,this.onResizeBG);
         this.onResizeBG(null);
      }
      
      override public function show() : void
      {
         super.show();
         this.addEventsOnShow();
      }
      
      public function addEventsOnShow() : void
      {
         this.layoutManager.layoutSignal.add(this.anChangeLayoutState);
      }
      
      public function addEventsOnInit() : void
      {
      }
      
      protected function anChangeLayoutState(param1:int) : void
      {
      }
      
      private function onResizeBG(param1:Event) : void
      {
         if(!this._background.stage)
         {
            return;
         }
         this._background.width = this._background.stage.stageWidth;
         this._background.height = this._background.stage.stageHeight;
         this._background.x = -disp.x;
         this._background.y = -disp.y;
      }
      
      public function removeEventsOnDestroy() : void
      {
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeEventsOnHide();
      }
      
      public function removeEventsOnHide() : void
      {
         this.layoutManager.layoutSignal.remove(this.anChangeLayoutState);
      }
      
      protected function removeBackground(param1:Sprite) : void
      {
         if(this._background)
         {
            this._background.removeEventListener(Event.RESIZE,this.onResizeBG);
            param1.removeChild(this._background);
         }
      }
      
      override public function destroy() : void
      {
         if(this._background)
         {
            this._background.removeEventListener(Event.ADDED_TO_STAGE,this.onBGAddedToStage);
            this._background.removeEventListener(Event.RESIZE,this.onResizeBG);
         }
         super.destroy();
         this.removeEventsOnDestroy();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         super.onMouseOver(param1);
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
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         super.onMouseOut(param1);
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
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
   }
}

