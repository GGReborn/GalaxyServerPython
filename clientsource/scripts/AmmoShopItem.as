package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1804")]
   public dynamic class AmmoShopItem extends MovieClip
   {
      
      public var item_not_enough_ammo:MovieClip;
      
      public var hit_arm:MovieClip;
      
      public var btn_buy_ammo:Btn_Buy_Ammo;
      
      public var assetHolder:emptyMC;
      
      public var txt_info:TextField;
      
      public var item_enough_ammo:MovieClip;
      
      public var item_automatic_reload:AutomaticReloadItem;
      
      public var valueComponent:WoValueAmmhopComponent;
      
      public var hit_info:MovieClip;
      
      public var txt_title:TextField;
      
      public var btn_info:MovieClip;
      
      public var btn_arm:RadioCheckBox;
      
      public function AmmoShopItem()
      {
         super();
      }
   }
}

