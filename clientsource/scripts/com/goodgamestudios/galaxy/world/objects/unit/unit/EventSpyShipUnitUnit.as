package com.goodgamestudios.galaxy.world.objects.unit.unit
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.GoroxExpansionIngameEventProxy;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class EventSpyShipUnitUnit extends BasicUnit
   {
      
      public function EventSpyShipUnitUnit()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
         addObjectContainer();
         initLayer();
         addStaticIconLayer();
         loadObjectClip();
         createHitArea();
         addMouseHandler();
         addEventListener();
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         super.onMouseDown(param1);
         var _loc2_:IBaseIngameEventProxy = GalaxyModel.ingameEventData.getEventProxyByVO(worldObjectVO);
         (_loc2_ as GoroxExpansionIngameEventProxy).showEventDialog();
      }
   }
}

