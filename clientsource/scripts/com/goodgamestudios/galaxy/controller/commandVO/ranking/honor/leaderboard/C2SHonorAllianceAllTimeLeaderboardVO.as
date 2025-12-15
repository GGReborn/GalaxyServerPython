package com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.leaderboard
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SHonorAllianceAllTimeLeaderboardVO extends BasicCommandVO
   {
      
      public function C2SHonorAllianceAllTimeLeaderboardVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_HONOR_ALLIANCE_ALLTIME_LEADERBOARD;
      }
   }
}

