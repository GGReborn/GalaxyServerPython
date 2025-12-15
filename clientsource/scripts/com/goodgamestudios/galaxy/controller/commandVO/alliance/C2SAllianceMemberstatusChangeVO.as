package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceMemberstatusChangeVO extends BasicCommandVO
   {
      
      public var PID:int;
      
      public var AP:int;
      
      public function C2SAllianceMemberstatusChangeVO(param1:Object)
      {
         super();
         this.PID = param1.PID;
         this.AP = param1.AP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_MEMBERSTATUS_CHANGE;
      }
   }
}

