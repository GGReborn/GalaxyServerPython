package com.goodgamestudios.galaxy.controller.commandVO.honor
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SHonorPastCyclesVO extends BasicCommandVO
   {
      
      public function C2SHonorPastCyclesVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_HONOR_PAST_CYCLES;
      }
   }
}

