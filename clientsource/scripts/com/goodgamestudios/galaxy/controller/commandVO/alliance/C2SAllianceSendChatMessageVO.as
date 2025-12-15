package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceSendChatMessageVO extends BasicCommandVO
   {
      
      public var MSG:String;
      
      public function C2SAllianceSendChatMessageVO(param1:Object)
      {
         super();
         this.MSG = param1.MSG;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_SEND_CHAT_MESSAGE;
      }
   }
}

