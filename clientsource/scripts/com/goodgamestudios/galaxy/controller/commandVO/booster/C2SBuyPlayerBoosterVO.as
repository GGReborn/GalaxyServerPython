package com.goodgamestudios.galaxy.controller.commandVO.booster
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBuyPlayerBoosterVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public function C2SBuyPlayerBoosterVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BUY_PLAYER_BOOSTER;
      }
   }
}

