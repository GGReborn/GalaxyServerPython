package com.goodgamestudios.galaxy.view.panels.premiumshop.preview
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyPremiumShopPanelWeaponItemPreview extends AGalaxyPremiumShopPanelItemPreview implements IGalaxyPremiumShopPanelItemPreview
   {
      
      public function GalaxyPremiumShopPanelWeaponItemPreview(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function fillPreview(param1:GalaxyWorldObjectVO, param2:ShopComponent) : void
      {
         saveItemWodIdAnSavePreviewScaleY(param1.wodId);
      }
      
      override public function onBuyItem() : void
      {
      }
   }
}

