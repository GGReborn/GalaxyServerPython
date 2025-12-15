package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceResourceDonationVO extends BasicCommandVO
   {
      
      public var AT:int;
      
      public var AS:int;
      
      public var AE:int;
      
      public var AP:int;
      
      public function C2SAllianceResourceDonationVO(param1:Object)
      {
         super();
         this.AT = param1.AT;
         this.AS = param1.AS;
         this.AE = param1.AE;
         this.AP = param1.AP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_RESOURCE_DONATION;
      }
   }
}

