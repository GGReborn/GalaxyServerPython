package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceKickMemberVO extends BasicCommandVO
   {
      
      public var PID:int;
      
      public function C2SAllianceKickMemberVO(param1:Object)
      {
         super();
         this.PID = param1.PID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_KICK_MEMBER;
      }
   }
}

