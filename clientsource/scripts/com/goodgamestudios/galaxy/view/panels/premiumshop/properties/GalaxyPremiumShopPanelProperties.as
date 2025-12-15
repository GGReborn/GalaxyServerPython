package com.goodgamestudios.galaxy.view.panels.premiumshop.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyPremiumShopPanelProperties extends BasicProperties
   {
      
      public var category:String;
      
      public var selectedItemWodId:int;
      
      public function GalaxyPremiumShopPanelProperties(param1:String, param2:int = 0)
      {
         super();
         this.category = param1;
         this.selectedItemWodId = param2;
      }
      
      public function hasSelectedItemWodId() : Boolean
      {
         return this.selectedItemWodId > 0;
      }
   }
}

