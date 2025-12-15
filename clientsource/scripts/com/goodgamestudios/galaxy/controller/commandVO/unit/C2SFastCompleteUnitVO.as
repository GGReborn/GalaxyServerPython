package com.goodgamestudios.galaxy.controller.commandVO.unit
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SFastCompleteUnitVO extends BasicCommandVO
   {
      
      public function C2SFastCompleteUnitVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_FAST_COMPLETE_UNIT;
      }
   }
}

