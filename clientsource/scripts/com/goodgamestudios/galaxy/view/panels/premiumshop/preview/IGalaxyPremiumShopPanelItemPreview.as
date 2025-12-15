package com.goodgamestudios.galaxy.view.panels.premiumshop.preview
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public interface IGalaxyPremiumShopPanelItemPreview
   {
      
      function fillPreview(param1:GalaxyWorldObjectVO, param2:ShopComponent) : void;
      
      function onBuyItem() : void;
      
      function resetPreview() : void;
      
      function clear() : void;
      
      function fadeInPreview() : void;
      
      function tweenUsedBoughtLayer() : void;
      
      function show() : void;
      
      function hide() : void;
      
      function destroy() : void;
   }
}

