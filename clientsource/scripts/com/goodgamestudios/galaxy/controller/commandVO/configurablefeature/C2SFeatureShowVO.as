package com.goodgamestudios.galaxy.controller.commandVO.configurablefeature
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SFeatureShowVO extends BasicCommandVO
   {
      
      public var ID:int;
      
      public function C2SFeatureShowVO(param1:int)
      {
         this.ID = param1;
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_FEATURE_SHOW;
      }
   }
}

