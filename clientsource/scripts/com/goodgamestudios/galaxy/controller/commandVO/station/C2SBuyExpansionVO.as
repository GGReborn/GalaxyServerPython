package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBuyExpansionVO extends BasicCommandVO
   {
      
      public var ID:int;
      
      public var CT:int;
      
      public var UAP:Boolean;
      
      public function C2SBuyExpansionVO(param1:Object)
      {
         super();
         this.ID = param1.ID;
         this.CT = param1.CT;
         this.UAP = param1.UAP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BUY_EXPANSION;
      }
   }
}

