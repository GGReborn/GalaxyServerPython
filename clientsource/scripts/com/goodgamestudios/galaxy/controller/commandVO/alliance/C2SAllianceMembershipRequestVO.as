package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceMembershipRequestVO extends BasicCommandVO
   {
      
      public var AID:int;
      
      public var MTXT:String;
      
      public function C2SAllianceMembershipRequestVO(param1:Object)
      {
         super();
         this.AID = param1.AID;
         this.MTXT = param1.MTXT;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_MEMBERSHIP_REQUEST_SENT;
      }
   }
}

