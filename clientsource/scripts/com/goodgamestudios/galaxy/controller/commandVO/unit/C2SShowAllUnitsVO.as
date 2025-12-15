package com.goodgamestudios.galaxy.controller.commandVO.unit
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowAllUnitsVO extends BasicCommandVO
   {
      
      public var SID:int;
      
      public function C2SShowAllUnitsVO(param1:int)
      {
         super();
         this.SID = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SHOW_ALL_UNITS;
      }
   }
}

