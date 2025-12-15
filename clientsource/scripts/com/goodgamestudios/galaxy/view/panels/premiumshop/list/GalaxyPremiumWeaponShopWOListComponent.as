package com.goodgamestudios.galaxy.view.panels.premiumshop.list
{
   import com.goodgamestudios.galaxy.controller.commandVO.shop.C2SBuyDefenseWeaponVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyPremiumWeaponShopWOListComponent extends PremiumShopWOListComponent
   {
      
      private const MAX_WIDTH:int = 150;
      
      private const MAX_HEIGHT:int = 150;
      
      private const ITEMSPERPAGE:int = 12;
      
      public function GalaxyPremiumWeaponShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return this.shopList["i" + param1] as PremiumShopWeaponListItem;
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         return GalaxyModel.distanceWeaponData.weapons;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         var _loc3_:PremiumShopWeaponListItem = param1 as PremiumShopWeaponListItem;
         var _loc4_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         collectPriceInfo(param1,_loc4_);
         this.fillAmountInfo(param1,param2);
         _loc3_.buttonMode = _loc3_.useHandCursor = true;
         _loc3_.mc_contentHolder.specialOfferLayer.visible = false;
      }
      
      override protected function fillAmountInfo(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc3_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(param2.wodId);
         textfieldManager.setText(param1.mc_contentHolder.txt_copy_amount_in_inventory,_loc3_.toString());
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PremiumShopWeaponListItem = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         super.onClick(param1);
         if(param1.target is ShopPaymentButton)
         {
            _loc2_ = (param1.target as MovieClip).parent as PremiumShopWeaponListItem;
            _loc3_ = int(_loc2_.wodId);
            _loc4_ = {"WID":_loc3_};
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyDefenseWeaponVO(_loc4_));
         }
         if(param1.target is PremiumShopWeaponListItem)
         {
            _loc2_ = param1.target as MovieClip as PremiumShopWeaponListItem;
            _loc3_ = int(_loc2_.wodId);
            itemSelectedSignal.signal(_loc3_);
         }
      }
      
      override protected function get maxWidth() : int
      {
         return this.MAX_WIDTH;
      }
      
      override protected function get maxHeight() : int
      {
         return this.MAX_HEIGHT;
      }
      
      override protected function get itemsPerPage() : int
      {
         return this.ITEMSPERPAGE;
      }
      
      public function get shopList() : PremiumShopWeaponList
      {
         return disp as PremiumShopWeaponList;
      }
   }
}

