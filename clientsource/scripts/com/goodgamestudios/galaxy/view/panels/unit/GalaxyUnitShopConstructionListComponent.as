package com.goodgamestudios.galaxy.view.panels.unit
{
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListComponent;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListItem;
   import flash.display.MovieClip;
   
   public class GalaxyUnitShopConstructionListComponent extends BasicBuildListComponent
   {
      
      public function GalaxyUnitShopConstructionListComponent(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function createBuildListItem() : BasicBuildListItem
      {
         return new GalaxyUnitShopConstructionListItem(new UnitShopConstructionListItem());
      }
      
      override protected function initBuildListItem(param1:BasicBuildListItem) : void
      {
         super.initBuildListItem(param1);
         param1.initItem();
      }
   }
}

