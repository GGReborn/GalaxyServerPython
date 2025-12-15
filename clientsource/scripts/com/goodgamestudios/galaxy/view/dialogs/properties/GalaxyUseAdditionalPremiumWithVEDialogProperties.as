package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class GalaxyUseAdditionalPremiumWithVEDialogProperties extends GalaxyUseAdditionalPremiumDialogProperties
   {
      
      public var vo:GalaxyWorldObjectVO;
      
      public function GalaxyUseAdditionalPremiumWithVEDialogProperties(param1:ShopComponent = null, param2:int = 1, param3:UseInstantEnum = null, param4:UseAdditionalPremiumEnum = null, param5:Function = null, param6:Function = null, param7:Number = 0, param8:GalaxyWorldObjectVO = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
         this.vo = param8;
      }
   }
}

