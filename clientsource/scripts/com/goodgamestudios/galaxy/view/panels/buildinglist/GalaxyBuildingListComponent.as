package com.goodgamestudios.galaxy.view.panels.buildinglist
{
   import com.goodgamestudios.galaxy.controller.commandVO.constructionlist.C2SMoveConstructionItemVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.construction.ConstructionSlotVO;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListComponent;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListItem;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import flash.display.MovieClip;
   
   public class GalaxyBuildingListComponent extends BasicBuildListComponent
   {
      
      public function GalaxyBuildingListComponent(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function createBuildListItem() : BasicBuildListItem
      {
         return new GalaxyBuildingListItem(new BuildListItem());
      }
      
      override protected function initBuildListItem(param1:BasicBuildListItem) : void
      {
         var _loc2_:GalaxyBuildingListItem = param1 as GalaxyBuildingListItem;
         _loc2_.initPremiumButtons();
         _loc2_.targetBuilding = layoutManager.isoScreen.isoWorld.objectCollection.getIsoObjectById(_loc2_.constructionSlotVO.objectId) as BasicBuilding;
         super.initBuildListItem(param1);
      }
      
      override protected function requestMoveFromServer(param1:BasicBuildListItem) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SMoveConstructionItemVO((param1.slotVO as ConstructionSlotVO).objectId,param1.pos));
      }
   }
}

