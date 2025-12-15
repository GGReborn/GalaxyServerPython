package com.goodgamestudios.galaxy.model.components.ingameevents
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IIsoIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.BaseIngameEventProxy;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.BasicUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.WrackedCargoShipUnitUnit;
   import com.goodgamestudios.isocore.VisualElement;
   
   public class GalaxyEventMovingData extends GalaxyBasicData
   {
      
      public function GalaxyEventMovingData()
      {
         super();
         this.destroy();
         updateInterval = 500;
         GalaxyModel.ingameEventData.eventStartedSignal.add(this.onEventChanged);
         GalaxyModel.ingameEventData.eventFinishedSignal.add(this.onEventChanged);
      }
      
      public function startMoving() : void
      {
         var _loc1_:BaseIngameEventProxy = null;
         this.destroySpaceMovings();
         if(GalaxyModel.ingameEventData.activ)
         {
            for each(_loc1_ in GalaxyModel.ingameEventData.startedEvents)
            {
               if(_loc1_ is IIsoIngameEventProxy && (_loc1_ as IIsoIngameEventProxy).isStaticObject)
               {
                  this.createMovingEventObject(_loc1_ as IIsoIngameEventProxy);
               }
            }
         }
      }
      
      private function onEventChanged(param1:int = 0) : void
      {
         if(Boolean(GalaxyLayoutManager.getInstance().isoScreen) && Boolean(this.isoWorld))
         {
            this.startMoving();
         }
      }
      
      private function createMovingEventObject(param1:IIsoIngameEventProxy) : void
      {
         param1.createEventObjectVO();
         this.isoWorld.addLevelElement(param1.eventObjectVO);
      }
      
      override public function destroy() : void
      {
         GalaxyModel.ingameEventData.eventStartedSignal.remove(this.onEventChanged);
         GalaxyModel.ingameEventData.eventFinishedSignal.remove(this.onEventChanged);
         super.destroy();
      }
      
      public function destroySpaceMovings() : void
      {
         var _loc3_:BasicUnit = null;
         var _loc4_:VisualElement = null;
         var _loc1_:Array = this.isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_UNIT);
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ is WrackedCargoShipUnitUnit)
            {
               _loc2_.push(_loc3_);
            }
         }
         for each(_loc4_ in _loc2_)
         {
            this.isoWorld.removeVisualElement(_loc4_);
         }
      }
      
      private function get isoWorld() : GalaxyIsoWorld
      {
         return GalaxyLayoutManager.getInstance().isoScreen.isoWorld;
      }
   }
}

