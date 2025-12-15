package com.goodgamestudios.galaxy.controller.commandVO.account
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBugReportCommandVO extends BasicCommandVO
   {
      
      public var BM:String;
      
      public function C2SBugReportCommandVO(param1:String)
      {
         super();
         this.BM = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BUG_REPORT;
      }
   }
}

