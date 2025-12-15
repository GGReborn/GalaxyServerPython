package com.goodgamestudios.galaxy.model.components.quest
{
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   
   public class QuestVO
   {
      
      public var active:Boolean;
      
      public var important:Boolean;
      
      public var eventId:int;
      
      public var wodId:int;
      
      public var starterWodId:int;
      
      public var questChainId:int;
      
      public var npcStoryIDs:Vector.<int>;
      
      public var npcIconIDs:Vector.<int>;
      
      public var starterVOList:Vector.<StarterItemVO>;
      
      public var requiredId:int;
      
      public var requiredLevel:int;
      
      public var questType:String;
      
      public var conditions:Vector.<AbstractCondition>;
      
      public var rewards:Vector.<RewardVO>;
      
      public var optional:Boolean;
      
      public var isActivated:Boolean;
      
      public var isDone:Boolean;
      
      public var autoActive:Boolean;
      
      public function QuestVO()
      {
         super();
      }
   }
}

