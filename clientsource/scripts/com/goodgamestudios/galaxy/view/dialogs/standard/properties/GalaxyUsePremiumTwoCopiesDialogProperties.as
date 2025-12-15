package com.goodgamestudios.galaxy.view.dialogs.standard.properties
{
   public class GalaxyUsePremiumTwoCopiesDialogProperties extends GalaxyStandardOkTwoCopiesDialogProperties
   {
      
      public var premiumAmount:Number;
      
      public function GalaxyUsePremiumTwoCopiesDialogProperties(param1:Number, param2:String, param3:String, param4:String, param5:Function = null, param6:String = "", param7:Array = null, param8:Array = null, param9:String = "")
      {
         this.premiumAmount = param1;
         super(param2,param3,param4,param5,param6,param7,param8,param9);
      }
   }
}

