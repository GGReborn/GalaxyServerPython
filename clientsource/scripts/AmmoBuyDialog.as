package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3157")]
   public dynamic class AmmoBuyDialog extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var assetHolder:emptyMC;
      
      public var txt_deal_info:TextField;
      
      public var txt_advice:TextField;
      
      public var resouceComponent:WOValueResourceComponentVertical;
      
      public var icon_ammo:Icon_Ammo_Simple;
      
      public var btn_buy:Btn_TextLeftGrowBlue;
      
      public var btn_buy_premium:Btn_TextPremiumLeftGrowNew;
      
      public var ammoAmount:MovieClip;
      
      public var txt_add_ammo:TextField;
      
      public var txt_ammo_name:TextField;
      
      public var ammoAmountComponent:ResourceDonationComponent;
      
      public var txt_resources:TextField;
      
      public function AmmoBuyDialog()
      {
         super();
      }
   }
}

