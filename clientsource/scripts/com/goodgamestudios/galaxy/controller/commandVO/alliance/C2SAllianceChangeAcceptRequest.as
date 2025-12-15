package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceChangeAcceptRequest extends BasicCommandVO
   {
      
      public var A:Boolean;
      
      public function C2SAllianceChangeAcceptRequest(param1:Object)
      {
         super();
         this.A = param1.A;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_CHANGE_ACCEPT_REQUEST;
      }
   }
}

