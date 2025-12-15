package com.goodgamestudios.galaxy.view.dialogs.standard.properties
{
   public class GalaxyUsePremiumDialogProperties extends GalaxyStandardOkDialogProperties
   {
      
      public var premiumAmount:Number;
      
      public var titleParams:Array;
      
      public function GalaxyUsePremiumDialogProperties(param1:Number, param2:String, param3:String, param4:Function = null, param5:String = "", param6:Array = null, param7:String = null, param8:Array = null)
      {
         this.titleParams = param8;
         this.premiumAmount = param1;
         super(param2,param3,param4,param5,param6,param7);
      }
   }
}

