package com.goodgamestudios.galaxy.controller.commandVO.battle
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SPlaceUnitsVO extends BasicCommandVO
   {
      
      public var UL:Object;
      
      public function C2SPlaceUnitsVO(param1:Object)
      {
         super();
         this.UL = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_PLACE_UNITS;
      }
   }
}

