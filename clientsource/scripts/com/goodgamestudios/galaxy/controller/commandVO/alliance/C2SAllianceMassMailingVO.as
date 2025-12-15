package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceMassMailingVO extends BasicCommandVO
   {
      
      public var T:String;
      
      public var M:String;
      
      public function C2SAllianceMassMailingVO(param1:Object)
      {
         super();
         this.T = param1.T;
         this.M = param1.M;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_MASS_MAILING;
      }
   }
}

