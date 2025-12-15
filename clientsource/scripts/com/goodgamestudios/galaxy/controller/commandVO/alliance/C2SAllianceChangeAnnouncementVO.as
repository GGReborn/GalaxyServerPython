package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceChangeAnnouncementVO extends BasicCommandVO
   {
      
      public var AM:String;
      
      public var AID:int;
      
      public function C2SAllianceChangeAnnouncementVO(param1:Object)
      {
         super();
         this.AM = param1.AM;
         this.AID = param1.AID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_CHANGE_ANNOUNCEMENT;
      }
   }
}

