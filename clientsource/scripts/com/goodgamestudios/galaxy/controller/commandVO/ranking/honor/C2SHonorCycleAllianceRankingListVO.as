package com.goodgamestudios.galaxy.controller.commandVO.ranking.honor
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SHonorCycleAllianceRankingListVO extends BasicCommandVO
   {
      
      public var R:int;
      
      public function C2SHonorCycleAllianceRankingListVO(param1:int)
      {
         super();
         this.R = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_HONOR_CYCLE_ALLIANCE_RANKINGLIST;
      }
   }
}

