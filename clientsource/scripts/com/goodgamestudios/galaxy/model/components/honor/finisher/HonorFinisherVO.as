package com.goodgamestudios.galaxy.model.components.honor.finisher
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public class HonorFinisherVO
   {
      
      public var userHonorRanking:Number;
      
      public var userHonorPoints:Number;
      
      public var allianceHonorRanking:Number;
      
      public var allianceHonorPoints:Number;
      
      public var userReward:Vector.<RewardVO>;
      
      public var allianceReward:Vector.<RewardVO>;
      
      public var rankingCategory:String;
      
      public function HonorFinisherVO()
      {
         super();
      }
   }
}

