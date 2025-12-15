package com.goodgamestudios.galaxy.controller.commandVO.unit
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SStartUnitConstructionVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public var A:int;
      
      public var I:Boolean;
      
      public var UAP:Boolean;
      
      public function C2SStartUnitConstructionVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
         this.A = param1.A;
         this.I = param1.I;
         this.UAP = param1.UAP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_START_UNIT_CONSTRUCTION;
      }
   }
}

