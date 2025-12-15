package com.goodgamestudios.galaxy.controller.commandVO.module
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowBoughtModulesVO extends BasicCommandVO
   {
      
      public function C2SShowBoughtModulesVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SHOW_BOUGHT_MODULES;
      }
   }
}

