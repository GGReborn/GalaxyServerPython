package com.goodgamestudios.galaxy.controller.commandVO.battle
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBattleCancelVO extends BasicCommandVO
   {
      
      public function C2SBattleCancelVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BATTLE_CANCEL;
      }
   }
}

