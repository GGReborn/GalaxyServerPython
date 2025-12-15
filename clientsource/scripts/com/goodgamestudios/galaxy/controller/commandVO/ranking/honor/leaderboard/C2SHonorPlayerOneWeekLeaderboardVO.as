package com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.leaderboard
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SHonorPlayerOneWeekLeaderboardVO extends BasicCommandVO
   {
      
      public var WI:int;
      
      public function C2SHonorPlayerOneWeekLeaderboardVO(param1:int)
      {
         super();
         this.WI = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_HONOR_PLAYER_ONEWEEK_LEADERBOARD;
      }
   }
}

