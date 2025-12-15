package com.goodgamestudios.galaxy.model.components.session.onlinetimereward
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public class OnlineTimeRewardVO
   {
      
      public var timeLeftInSeconds:Number;
      
      public var ready:Boolean;
      
      public var wodId:int;
      
      public var rewards:Vector.<RewardVO>;
      
      public function OnlineTimeRewardVO()
      {
         super();
      }
   }
}

