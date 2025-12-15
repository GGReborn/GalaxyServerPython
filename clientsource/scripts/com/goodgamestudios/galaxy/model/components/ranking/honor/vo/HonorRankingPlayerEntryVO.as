package com.goodgamestudios.galaxy.model.components.ranking.honor.vo
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public class HonorRankingPlayerEntryVO
   {
      
      public var rank:int;
      
      public var playerID:Number;
      
      public var honorPoints:Number;
      
      public var faction:Number;
      
      public var rewards:Vector.<RewardVO>;
      
      public var userName:String;
      
      public var allianceName:String;
      
      public function HonorRankingPlayerEntryVO()
      {
         super();
      }
   }
}

