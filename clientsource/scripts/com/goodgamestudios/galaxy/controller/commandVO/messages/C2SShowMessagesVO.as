package com.goodgamestudios.galaxy.controller.commandVO.messages
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowMessagesVO extends BasicCommandVO
   {
      
      public function C2SShowMessagesVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SHOW_MESSAGES;
      }
   }
}

