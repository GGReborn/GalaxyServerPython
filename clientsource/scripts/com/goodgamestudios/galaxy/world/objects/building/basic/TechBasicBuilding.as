package com.goodgamestudios.galaxy.world.objects.building.basic
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   
   public class TechBasicBuilding extends BasicBuilding
   {
      
      public function TechBasicBuilding()
      {
         super();
      }
      
      override protected function addEventListener() : void
      {
         super.addEventListener();
         GalaxyModel.researchData.researchCompletedSignal.add(this.researchCompleted);
         GalaxyModel.researchData.changeResearchedItemsSignal.add(this.onChangeResearch);
      }
      
      override protected function removeEventListener() : void
      {
         GalaxyModel.researchData.researchCompletedSignal.remove(this.researchCompleted);
         GalaxyModel.researchData.changeResearchedItemsSignal.remove(this.onChangeResearch);
         super.removeEventListener();
      }
      
      override protected function objectMainBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         super.objectMainBitmapClipIsLoaded(param1);
         if(!GalaxyModel.researchData.inProgress)
         {
            stopAllAnimations();
         }
      }
      
      private function onChangeResearch(param1:Boolean) : void
      {
         if(param1)
         {
            startAllAnimations();
         }
         else
         {
            stopAllAnimations();
         }
      }
      
      override protected function onStartAnimation() : void
      {
         if(GalaxyModel.researchData.inProgress)
         {
            super.onStartAnimation();
         }
      }
      
      private function researchCompleted() : void
      {
         stopAllAnimations();
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.NAME_TECH;
      }
   }
}

