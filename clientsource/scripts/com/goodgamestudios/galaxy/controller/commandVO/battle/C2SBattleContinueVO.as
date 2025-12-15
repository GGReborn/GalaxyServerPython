package com.goodgamestudios.galaxy.controller.commandVO.battle
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBattleContinueVO extends BasicCommandVO
   {
      
      public var BID:int;
      
      public function C2SBattleContinueVO(param1:int)
      {
         super();
         this.BID = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BATTLE_CONTINUE;
      }
   }
}

