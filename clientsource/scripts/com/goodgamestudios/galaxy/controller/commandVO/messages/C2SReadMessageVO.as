package com.goodgamestudios.galaxy.controller.commandVO.messages
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SReadMessageVO extends BasicCommandVO
   {
      
      public var MID:int;
      
      public function C2SReadMessageVO(param1:Object)
      {
         super();
         this.MID = param1.MID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_READ_MESSAGE;
      }
   }
}

