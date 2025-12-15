package com.goodgamestudios.galaxy.controller.commandVO.alliance
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAllianceEffectIncreaseVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public var C:Boolean;
      
      public var UAP:Boolean;
      
      public var PWP:Boolean;
      
      public function C2SAllianceEffectIncreaseVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
         this.UAP = param1.UAP;
         this.C = param1.C;
         this.PWP = param1.PWP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ALLIANCE_EFFECT_INCREASE;
      }
   }
}

