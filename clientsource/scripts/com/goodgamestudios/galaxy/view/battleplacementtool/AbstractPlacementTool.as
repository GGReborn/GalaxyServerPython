package com.goodgamestudios.galaxy.view.battleplacementtool
{
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class AbstractPlacementTool extends GalaxyFlashUIComponent implements IBattlePlacementTool
   {
      
      protected var _isoWorld:GalaxyIsoWorld;
      
      protected var mouseDownTime:int;
      
      private const CLICK_TIME_TOLERANCE:int = 250;
      
      public function AbstractPlacementTool(param1:DisplayObject, param2:GalaxyIsoWorld)
      {
         super(param1);
         this._isoWorld = param2;
         this._isoWorld.worldLayer.addChild(this.tool);
      }
      
      override public function addEventsOnShow() : void
      {
         layoutManager.mouseOnPanelSignal.add(this.onMouseOutOfIsoworld);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         layoutManager.mouseOnPanelSignal.remove(this.onMouseOutOfIsoworld);
         super.removeEventsOnHide();
      }
      
      public function updateContent() : void
      {
      }
      
      protected function build() : void
      {
      }
      
      protected function computeState() : void
      {
      }
      
      protected function enable() : void
      {
         unlocked();
      }
      
      protected function disable() : void
      {
         lock();
      }
      
      public function placeTool(param1:Number, param2:Number) : void
      {
         this.tool.x = param1;
         this.tool.y = param2;
      }
      
      private function onMouseOutOfIsoworld() : void
      {
         hide();
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         super.onMouseDown(param1);
         this.mouseDownTime = getTimer();
      }
      
      override protected function onMouseUp(param1:MouseEvent) : void
      {
         super.onMouseUp(param1);
         if(this.mouseDownTime + this.CLICK_TIME_TOLERANCE > getTimer())
         {
            this.onCustomClick();
         }
      }
      
      protected function onCustomClick() : void
      {
      }
      
      protected function cursorIsoPixelPos() : Point
      {
         var _loc1_:Number = (2 * this._isoWorld.worldLayer.mouseY - (this._isoWorld.worldLayer.mouseX - this.isoWorld.map.grid.tileW)) / 2;
         var _loc2_:Number = this._isoWorld.worldLayer.mouseX - this.isoWorld.map.grid.tileW + _loc1_;
         _loc1_ /= this._isoWorld.map.grid.tileH;
         _loc2_ /= this._isoWorld.map.grid.tileW;
         return new Point(_loc2_,_loc1_);
      }
      
      protected function circleRectIntersects(param1:Point, param2:Number, param3:Rectangle) : Boolean
      {
         var _loc4_:Number = this.clamp(param1.x,param3.x,param3.right);
         var _loc5_:Number = this.clamp(param1.y,param3.y,param3.bottom);
         var _loc6_:Number = param1.x - _loc4_;
         var _loc7_:Number = param1.y - _loc5_;
         var _loc8_:Number = _loc6_ * _loc6_ + _loc7_ * _loc7_;
         return _loc8_ < param2 * param2;
      }
      
      private function clamp(param1:Number, param2:Number, param3:Number) : Number
      {
         if(param1 < param2)
         {
            param1 = param2;
         }
         else if(param1 > param3)
         {
            param1 = param3;
         }
         return param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this._isoWorld.worldLayer.contains(this.tool))
         {
            this._isoWorld.worldLayer.removeChild(this.tool);
         }
      }
      
      protected function get tool() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function get isoWorld() : GalaxyIsoWorld
      {
         return this._isoWorld;
      }
   }
}

