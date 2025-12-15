package com.goodgamestudios.galaxy.controller.commandVO.configurablefeature
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetConfigFeaturesVO extends BasicCommandVO
   {
      
      public function C2SGetConfigFeaturesVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_CONFIG_FEATURES;
      }
   }
}

