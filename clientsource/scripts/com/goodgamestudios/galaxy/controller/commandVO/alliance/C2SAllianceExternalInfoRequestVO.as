package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceExternalInfoRequestVO extends BasicCommandVO
   {
      
      public var AID:int;
      
      public function C2SAllianceExternalInfoRequestVO(param1:Object)
      {
         super();
         this.AID = param1.AID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_EXTERNAL_INFO_REQUEST;
      }
   }
}

