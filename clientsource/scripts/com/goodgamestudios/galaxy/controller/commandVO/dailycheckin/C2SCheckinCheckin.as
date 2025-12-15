package com.goodgamestudios.galaxy.controller.commandVO.dailycheckin
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCheckinCheckin extends BasicCommandVO
   {
      
      public function C2SCheckinCheckin()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHECKIN_CHECKIN;
      }
   }
}

