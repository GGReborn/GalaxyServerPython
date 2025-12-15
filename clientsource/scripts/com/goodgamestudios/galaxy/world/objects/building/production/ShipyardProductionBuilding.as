package com.goodgamestudios.galaxy.world.objects.building.production
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.factories.components.StringComponentCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.AnimatedBuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   
   public class ShipyardProductionBuilding extends ProductionBuilding
   {
      
      public function ShipyardProductionBuilding()
      {
         super();
      }
      
      override protected function addEventListener() : void
      {
         super.addEventListener();
         GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.add(this.onChangeUnitConstructionList);
      }
      
      override protected function removeEventListener() : void
      {
         GalaxyModel.unitConstructionList.changeUnitConstructionListSignal.remove(this.onChangeUnitConstructionList);
         super.removeEventListener();
      }
      
      override protected function loadObjectClip() : void
      {
         if(previewClip)
         {
            objectContainer.removeItem(previewClip);
         }
         if(objectClip)
         {
            objectContainer.removeItem(objectClip);
         }
         if(GalaxyModel.unitConstructionList.inConstruction)
         {
            this.decorateStringComponent();
         }
         super.loadObjectClip();
      }
      
      private function onChangeUnitConstructionList() : void
      {
         if(!GalaxyModel.unitConstructionList.inConstruction)
         {
            this.undecorateStringComponent();
         }
         this.loadObjectClip();
      }
      
      private function decorateStringComponent() : void
      {
         var _loc1_:StringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         _loc1_ = GalaxyModel.worldObjectData.worldObjectCreator.stringComponentCreator.decorateComponent(_loc1_,AnimatedBuildingStringComponent) as StringComponent;
         worldObjectVO.composite.addUnique(_loc1_);
      }
      
      private function undecorateStringComponent() : void
      {
         var _loc1_:StringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc2_:StringComponentCreator = GalaxyModel.worldObjectData.worldObjectCreator.stringComponentCreator;
         _loc1_ = _loc2_.undecorateComponent(_loc1_) as StringComponent;
         _loc1_ = GalaxyModel.worldObjectData.worldObjectCreator.stringComponentCreator.decorateComponent(_loc1_,BuildingStringComponent) as StringComponent;
         worldObjectVO.composite.addUnique(_loc1_);
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.NAME_SHIPYARD;
      }
   }
}

