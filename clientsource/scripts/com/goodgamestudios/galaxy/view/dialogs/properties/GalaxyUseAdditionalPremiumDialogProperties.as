package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class GalaxyUseAdditionalPremiumDialogProperties extends BasicProperties
   {
      
      public var shopComponent:ShopComponent;
      
      public var instant:UseInstantEnum;
      
      public var useAdditionalPremium:UseAdditionalPremiumEnum;
      
      public var basePremium:Number;
      
      public var amount:int;
      
      public var functionConfirm:Function;
      
      public var functionAbort:Function;
      
      public function GalaxyUseAdditionalPremiumDialogProperties(param1:ShopComponent = null, param2:int = 1, param3:UseInstantEnum = null, param4:UseAdditionalPremiumEnum = null, param5:Function = null, param6:Function = null, param7:Number = 0)
      {
         super();
         this.shopComponent = param1;
         this.instant = param3;
         this.useAdditionalPremium = param4;
         this.amount = param2;
         this.functionConfirm = param5;
         this.functionAbort = param6;
         this.basePremium = param7;
      }
   }
}

