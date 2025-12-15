package com.goodgamestudios.galaxy.controller.commandVO.ammo
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAmmoShowVO extends BasicCommandVO
   {
      
      public function C2SAmmoShowVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_AMMO_SHOW;
      }
   }
}

