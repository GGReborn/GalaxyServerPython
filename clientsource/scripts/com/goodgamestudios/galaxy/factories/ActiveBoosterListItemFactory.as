package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.model.components.booster.GalaxyBoosterData;
   import com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems.AActiveBoosterListItem;
   import com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems.CombatActiveBoosterListItem;
   import com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems.ResourceActiveBoosterListItem;
   import com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems.SupportActiveBoosterListItem;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class ActiveBoosterListItemFactory
   {
      
      private var itemList:Dictionary;
      
      public function ActiveBoosterListItemFactory()
      {
         super();
         this.createItemList();
      }
      
      private function createItemList() : void
      {
         this.itemList = new Dictionary();
         this.itemList[GalaxyBoosterData.TYPE_COMBAT] = CombatActiveBoosterListItem;
         this.itemList[GalaxyBoosterData.TYPE_RESOURCE] = ResourceActiveBoosterListItem;
         this.itemList[GalaxyBoosterData.TYPE_SUPPORT] = SupportActiveBoosterListItem;
      }
      
      public function createItem(param1:String) : AActiveBoosterListItem
      {
         return new this.itemList[param1]() as AActiveBoosterListItem;
      }
   }
}

