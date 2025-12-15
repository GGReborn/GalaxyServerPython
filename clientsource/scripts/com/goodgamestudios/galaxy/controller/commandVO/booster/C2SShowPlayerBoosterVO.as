package com.goodgamestudios.galaxy.controller.commandVO.booster
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowPlayerBoosterVO extends BasicCommandVO
   {
      
      public function C2SShowPlayerBoosterVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2C_SHOW_PLAYER_BOOSTER;
      }
   }
}

