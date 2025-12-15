package com.goodgamestudios.galaxy.model.components.dailycheckin.vo
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public class DailyCheckinRewardVO
   {
      
      public var dayCount:int;
      
      public var rewardList:Vector.<RewardVO>;
      
      public function DailyCheckinRewardVO()
      {
         super();
      }
   }
}

