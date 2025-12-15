package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceFoundVO extends BasicCommandVO
   {
      
      public var AN:String;
      
      public var AD:String;
      
      public function C2SAllianceFoundVO(param1:Object)
      {
         super();
         this.AN = param1.AN;
         this.AD = param1.AD;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_FOUND;
      }
   }
}

