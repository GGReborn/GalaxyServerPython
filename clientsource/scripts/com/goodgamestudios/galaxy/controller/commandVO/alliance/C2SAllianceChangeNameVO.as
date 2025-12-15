package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceChangeNameVO extends BasicCommandVO
   {
      
      public var AID:int;
      
      public var AN:String;
      
      public var OR:Boolean;
      
      public var UAP:Boolean;
      
      public function C2SAllianceChangeNameVO(param1:Object)
      {
         super();
         this.AN = param1.AN;
         this.AID = param1.AID;
         this.OR = param1.OR;
         this.UAP = param1.UAP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_CHANGE_NAME;
      }
   }
}

