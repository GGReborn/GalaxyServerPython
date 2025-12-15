package com.goodgamestudios.galaxy.world.objects.building.decoration
{
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties.IVisualProperties;
   import com.goodgamestudios.galaxy.world.objects.rangebooster.BasicRangeBooster;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.rangedecobooster.BasicRangeBoosterVO;
   import flash.geom.Rectangle;
   
   public class ResourceDecorationBuilding extends DecorationBuilding
   {
      
      private const DECO_BOOSTER_COLOR:uint = 5238121;
      
      private const DECO_BOOSTER_ALPHA:Number = 1;
      
      private var decoBoosterVO:BasicRangeBoosterVO;
      
      public function ResourceDecorationBuilding()
      {
         super();
      }
      
      override protected function setDragGlow(param1:Rectangle) : void
      {
         super.setDragGlow(param1);
      }
      
      override public function addStaticItemByType(param1:String, param2:IVisualProperties = null) : void
      {
         super.addStaticItemByType(param1,param2);
         if(!this.decoBoosterVO)
         {
            this.createAndAddVO();
         }
         else
         {
            this.updateVO();
         }
      }
      
      private function updateVO() : void
      {
         this.decoBoosterVO.x = this.x;
         this.decoBoosterVO.y = this.y;
         this.decoBoosterVO.dispatchValueObjectChangeSignal(null);
      }
      
      private function createAndAddVO() : void
      {
         this.decoBoosterVO = new BasicRangeBoosterVO();
         this.decoBoosterVO.buildingWidth = this.buildingVO.width;
         this.decoBoosterVO.x = this.x;
         this.decoBoosterVO.y = this.y;
         var _loc1_:BoostComponent = buildingVO.getComponent(BoostComponent.TYPE) as BoostComponent;
         this.decoBoosterVO.boostValue = _loc1_.boostValue;
         this.decoBoosterVO.boostRange = _loc1_.boostRange;
         world.addLevelElement(this.decoBoosterVO);
      }
      
      override public function remove() : void
      {
         (world as GalaxyIsoWorld).hideDecoBoosterEffectOnResourceBuildings();
         this.removeStaticItemByType(null);
         super.remove();
      }
      
      override public function removeStaticItemByType(param1:String) : void
      {
         var _loc2_:BasicRangeBooster = null;
         super.removeStaticItemByType(param1);
         if(!world.isRunning)
         {
            return;
         }
         for each(_loc2_ in world.objectCollection.getObjectsByGroup(BasicRangeBoosterVO.GROUP))
         {
            world.removeVisualElement(_loc2_);
            _loc2_ = null;
         }
         this.decoBoosterVO = null;
      }
   }
}

