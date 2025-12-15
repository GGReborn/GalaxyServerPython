package com.goodgamestudios.galaxy.controller.commandVO.honor
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SHonorOwnPlayerInfoVO extends BasicCommandVO
   {
      
      public function C2SHonorOwnPlayerInfoVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_HONOR_OWN_PLAYER_INFO;
      }
   }
}

