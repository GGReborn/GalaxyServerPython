package com.goodgamestudios.galaxy.world
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.battleplacementtool.GalaxyBattlePlacementToolManager;
   import com.goodgamestudios.isocore.IIsoWorld;
   import com.goodgamestudios.isocore.IsoMouse;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class GalaxyIsoMouse extends IsoMouse
   {
      
      public var battleToolManager:GalaxyBattlePlacementToolManager;
      
      public function GalaxyIsoMouse(param1:IIsoWorld)
      {
         super(param1);
         this.battleToolManager = new GalaxyBattlePlacementToolManager(this.isoWorld);
      }
      
      override public function deactivate() : void
      {
         this.battleToolManager.destroy();
         super.deactivate();
      }
      
      override public function onMouseOut() : void
      {
         super.onMouseOut();
         clearSelectedObject();
      }
      
      override public function onMouseDown(param1:MouseEvent) : void
      {
         _mouseDown = true;
      }
      
      override public function onMouseWheel(param1:MouseEvent) : void
      {
         if(zoomEnabled)
         {
            if(Boolean(curIsoPos) && world.map.grid.isPointOnGrid(curIsoPos))
            {
               _world.camera.changeZoom(param1.delta,curIsoPos);
            }
            else
            {
               _world.camera.changeZoom(param1.delta);
            }
         }
      }
      
      override protected function onMouseLeave(param1:Event) : void
      {
         this.battleToolManager.onMouseLeave();
         if(_dragWorld)
         {
            isWorldDragging = false;
         }
      }
      
      public function resetMouseInteractions() : void
      {
         _mouseDown = false;
         isWorldDragging = false;
      }
      
      override public function clickAction() : void
      {
         if(!isOnObject)
         {
            this.isoWorld.isoWorldClickSignal.signal();
         }
      }
      
      override public function removeIDragObject() : void
      {
         super.removeIDragObject();
         this.isoWorld.removeAllHitAreas();
      }
      
      override protected function onMouseMove(param1:MouseEvent) : void
      {
         super.onMouseMove(param1);
         this.battleToolManager.onMouseMove(this.isoWorld.worldLayer.mouseX,this.isoWorld.worldLayer.mouseY);
      }
      
      override protected function dragObjectAction(param1:Point) : void
      {
         if(iDragObject && (iDragObject as IsoObject).wasOnMap && GalaxyModel.tutorialData.active)
         {
            iDragObject = null;
            return;
         }
         super.dragObjectAction(param1);
      }
      
      override protected function onWorldWouldLikeToBeMoved() : void
      {
         this.isoWorld.isoWorldPositionSignal.signal();
         super.onWorldWouldLikeToBeMoved();
      }
      
      protected function get isoWorld() : GalaxyIsoWorld
      {
         return world as GalaxyIsoWorld;
      }
   }
}

