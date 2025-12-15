package com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems
{
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   
   public class ResourceActiveBoosterListItem extends AActiveBoosterListItem
   {
      
      public function ResourceActiveBoosterListItem()
      {
         super();
      }
      
      override public function createDisp() : DisplayObject
      {
         return new ActiveBoosterList_Item_Resource();
      }
      
      override protected function createToolTipIconBG() : MovieClip
      {
         var _loc1_:IconSimple_Resource_BG = new IconSimple_Resource_BG();
         var _loc2_:BoosterStringComponent = boosterVO.getComponent(StringComponent.TYPE) as BoosterStringComponent;
         _loc1_.typeHolder.replaceIcon(getDefinitionByName(_loc2_.simpleIconClassName) as Class);
         _loc1_.x += _loc1_.width / 2 + 5;
         _loc1_.y += 2;
         return _loc1_;
      }
      
      override protected function getToPremiumShopReselecWodId() : int
      {
         var _loc1_:ShopComponent = boosterVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc1_.isVisibleInShop())
         {
            return boosterVO.wodId;
         }
         return 70000;
      }
   }
}

