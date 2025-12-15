package com.goodgamestudios.galaxy.controller.commandVO.account
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SSetPlayerFactionVO extends BasicCommandVO
   {
      
      public var FID:int;
      
      public function C2SSetPlayerFactionVO(param1:int)
      {
         super();
         this.FID = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SET_PLAYER_FACTION;
      }
   }
}

