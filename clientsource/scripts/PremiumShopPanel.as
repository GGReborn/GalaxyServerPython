package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2672")]
   public dynamic class PremiumShopPanel extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var consumableShopList:PremiumShopConsumableList;
      
      public var tickerMC:MovieClip;
      
      public var resourceShopList:PremiumShopConsumableList;
      
      public var weaponShopList:PremiumShopWeaponList;
      
      public var btn_consumables:Btn_Defense_Tab;
      
      public var bg:emptyMC;
      
      public var premium_info:MovieClip;
      
      public var txt_title:TextField;
      
      public var btn_booster:Btn_Booster_Tab;
      
      public var btn_help:Btn_Help;
      
      public var btn_weapons:Btn_Military_Tab;
      
      public var boosterShopList:PremiumShopBoosterList;
      
      public var comp_itemPreview:MovieClip;
      
      public var btn_resource:Btn_Resource_Tab;
      
      public function PremiumShopPanel()
      {
         super();
      }
   }
}

