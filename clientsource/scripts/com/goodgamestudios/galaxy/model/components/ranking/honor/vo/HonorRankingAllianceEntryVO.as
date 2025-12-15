package com.goodgamestudios.galaxy.model.components.ranking.honor.vo
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public class HonorRankingAllianceEntryVO
   {
      
      public var rank:int;
      
      public var allianceID:Number;
      
      public var honorPoints:Number;
      
      public var faction:Number;
      
      public var allianceName:String;
      
      public var rewards:Vector.<RewardVO>;
      
      public function HonorRankingAllianceEntryVO()
      {
         super();
      }
   }
}

