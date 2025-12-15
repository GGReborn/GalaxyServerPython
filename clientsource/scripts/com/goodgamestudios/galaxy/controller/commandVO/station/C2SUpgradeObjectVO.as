package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SUpgradeObjectVO extends BasicCommandVO
   {
      
      public var OID:int;
      
      public var I:Boolean;
      
      public var UAP:Boolean;
      
      public var RS:Boolean;
      
      public function C2SUpgradeObjectVO(param1:Object)
      {
         super();
         this.OID = param1.OID;
         this.I = param1.I;
         this.UAP = param1.UAP;
         this.RS = param1.RS;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_UPGRADE_OBJECT;
      }
   }
}

