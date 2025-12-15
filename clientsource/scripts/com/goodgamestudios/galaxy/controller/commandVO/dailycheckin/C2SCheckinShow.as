package com.goodgamestudios.galaxy.controller.commandVO.dailycheckin
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCheckinShow extends BasicCommandVO
   {
      
      public function C2SCheckinShow()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHECKIN_SHOW;
      }
   }
}

