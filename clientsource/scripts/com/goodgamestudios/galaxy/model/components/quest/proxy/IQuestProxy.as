package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.text.IQuestTextStrategy;
   
   public interface IQuestProxy
   {
      
      function setDoneCondition(param1:int, param2:Boolean) : void;
      
      function setProgressOfCondition(param1:int, param2:Number) : void;
      
      function setDynamicParams(param1:int, param2:Object) : void;
      
      function getConditionById(param1:int) : AbstractCondition;
      
      function npcIconClassNames() : Vector.<String>;
      
      function destroy() : void;
      
      function get questTextStrategy() : IQuestTextStrategy;
      
      function npcClassNames(param1:Boolean = false) : Vector.<String>;
      
      function get conditions() : Vector.<AbstractCondition>;
      
      function get wodId() : int;
      
      function get questType() : String;
      
      function get rewards() : Vector.<RewardVO>;
      
      function get isVisible() : Boolean;
      
      function set isVisible(param1:Boolean) : void;
      
      function get isActivated() : Boolean;
      
      function set isActivated(param1:Boolean) : void;
      
      function get isDone() : Boolean;
      
      function set isDone(param1:Boolean) : void;
      
      function get autoActive() : Boolean;
   }
}

