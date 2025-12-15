package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceChangeDescriptionVO extends BasicCommandVO
   {
      
      public var AID:int;
      
      public var AD:String;
      
      public function C2SAllianceChangeDescriptionVO(param1:Object)
      {
         super();
         this.AD = param1.AD;
         this.AID = param1.AID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_CHANGE_DESCRIPTION;
      }
   }
}

