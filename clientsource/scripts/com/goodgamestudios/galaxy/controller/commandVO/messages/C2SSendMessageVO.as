package com.goodgamestudios.galaxy.controller.commandVO.messages
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SSendMessageVO extends BasicCommandVO
   {
      
      public var RN:String;
      
      public var MH:String;
      
      public var MTXT:String;
      
      public function C2SSendMessageVO(param1:Object)
      {
         super();
         this.RN = param1.RN;
         this.MH = param1.MH;
         this.MTXT = param1.MTXT;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SEND_MESSAGE;
      }
   }
}

