package com.goodgamestudios.galaxy.model.components.quest.proxy
{
   import com.goodgamestudios.galaxy.factories.ConditionCreator;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.GalaxyQuestData;
   import com.goodgamestudios.galaxy.model.components.quest.QuestVO;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.condition.IDynamicCondition;
   import com.goodgamestudios.galaxy.model.components.quest.text.IQuestTextStrategy;
   
   public class BaseQuestProxy
   {
      
      protected var questVO:QuestVO;
      
      protected var _isVisible:Boolean;
      
      protected var _questTextStrategy:IQuestTextStrategy;
      
      protected var textId:String;
      
      public function BaseQuestProxy()
      {
         super();
         this.questVO = new QuestVO();
      }
      
      protected function parseXMLElement(param1:XML) : void
      {
         this.questVO.active = parseInt(param1.attribute("active")) == 1;
         this.questVO.eventId = parseInt(param1.attribute("eventID"));
         this.questVO.wodId = parseInt(param1.attribute("wodID"));
         this.questVO.questChainId = parseInt(param1.attribute("questChainID"));
         this.questVO.questType = String(param1.attribute("questType"));
         this.questVO.requiredId = parseInt(param1.attribute("requiredId"));
         this.questVO.requiredLevel = parseInt(param1.attribute("requiredLevel"));
         this.questVO.optional = String(param1.attribute("optional")).toLowerCase() == "true";
         this.questVO.autoActive = String(param1.attribute("autoActivate")).toLowerCase() == "true";
         this.parseConditions(String(param1.attribute("condition")));
         this.textId = String(param1.attribute("textID"));
         this.questVO.important = parseInt(param1.attribute("important")) == 1;
         this.parseReward(param1.attribute("reward"));
         this.parseNPCIconIDs(String(param1.attribute("npcIcon")));
         this.parseNPCStoryIDs(String(param1.attribute("npcStory")));
      }
      
      protected function parseConditions(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:AbstractCondition = null;
         this.questVO.conditions = new Vector.<AbstractCondition>();
         var _loc2_:Array = param1.split(ConditionCreator.SEPERATOR_DOLLAR);
         if(_loc2_.length > 1)
         {
            _loc2_.pop();
         }
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = _loc3_.split(ConditionCreator.SEPERATOR_EXCLAMATION);
            _loc4_.pop();
            if(_loc4_.length > 0)
            {
               _loc5_ = (_loc4_[0] as String).split(ConditionCreator.SEPERATOR_COLON);
               _loc6_ = _loc5_[1];
               _loc7_ = GalaxyQuestData.conditionFactory.create(_loc6_);
               _loc7_.parseCondition(_loc4_);
               this.questVO.conditions.push(_loc7_);
            }
         }
      }
      
      protected function parseNPCStoryIDs(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         this.questVO.npcStoryIDs = new Vector.<int>();
         var _loc2_:Array = param1.split(ConditionCreator.SEPERATOR_EXCLAMATION);
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = parseInt(_loc3_);
            if(_loc4_ > -1)
            {
               this.questVO.npcStoryIDs.push(_loc4_);
            }
         }
      }
      
      protected function parseNPCIconIDs(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         this.questVO.npcIconIDs = new Vector.<int>();
         var _loc2_:Array = param1.split(ConditionCreator.SEPERATOR_EXCLAMATION);
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = parseInt(_loc3_);
            if(_loc4_ > -1)
            {
               this.questVO.npcIconIDs.push(_loc4_);
            }
         }
      }
      
      protected function checkAllConditionsDone() : Boolean
      {
         var _loc2_:AbstractCondition = null;
         var _loc1_:Boolean = true;
         for each(_loc2_ in this.questVO.conditions)
         {
            if(_loc2_.isDone != true)
            {
               _loc1_ = false;
            }
         }
         return _loc1_;
      }
      
      protected function checkOneConditionDone() : Boolean
      {
         var _loc1_:AbstractCondition = null;
         for each(_loc1_ in this.questVO.conditions)
         {
            if(_loc1_.isDone)
            {
               return true;
            }
         }
         return false;
      }
      
      protected function parseReward(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:RewardVO = null;
         this.questVO.rewards = new Vector.<RewardVO>();
         var _loc2_:Array = param1.split(GalaxyRewardCreator.SEPERATOR_DOLLAR);
         if(_loc2_.length >= 1)
         {
            _loc2_.pop();
         }
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = _loc3_.split(GalaxyRewardCreator.SEPERATOR_EXCLAMATION);
            _loc5_ = int(_loc4_.shift());
            _loc6_ = String(_loc4_.shift());
            _loc7_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc6_,_loc5_);
            this.questVO.rewards.push(_loc7_);
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:AbstractCondition = null;
         this._isVisible = false;
         this.questVO.isActivated = false;
         for each(_loc1_ in this.questVO.conditions)
         {
            _loc1_.progress = 0;
            _loc1_.isDone = false;
         }
      }
      
      public function npcClassNames(param1:Boolean = false) : Vector.<String>
      {
         var _loc3_:int = 0;
         var _loc4_:* = null;
         var _loc2_:Vector.<String> = new Vector.<String>();
         for each(_loc3_ in this.questVO.npcStoryIDs)
         {
            _loc4_ = "Npc_";
            if(_loc3_ == 1)
            {
               _loc4_ += _loc3_.toString() + "_" + GalaxyModel.ownerData.getOwnInfoVO().factionId;
            }
            else
            {
               _loc4_ += _loc3_.toString();
            }
            if(param1)
            {
               _loc4_ += "_Preview";
            }
            _loc2_.push(_loc4_);
         }
         return _loc2_;
      }
      
      public function npcIconClassNames() : Vector.<String>
      {
         var _loc2_:int = 0;
         var _loc3_:* = null;
         var _loc1_:Vector.<String> = new Vector.<String>();
         for each(_loc2_ in this.questVO.npcIconIDs)
         {
            _loc3_ = "NPC_";
            if(_loc2_ == 1)
            {
               _loc3_ += GalaxyModel.ownerData.getOwnInfoVO().factionId + 5;
            }
            else
            {
               _loc3_ += _loc2_.toString();
            }
            _loc3_ += "_Icon";
            _loc1_.push(_loc3_);
         }
         return _loc1_;
      }
      
      public function getConditionById(param1:int) : AbstractCondition
      {
         var _loc2_:AbstractCondition = null;
         for each(_loc2_ in this.questVO.conditions)
         {
            if(param1 == _loc2_.id)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function setDoneCondition(param1:int, param2:Boolean) : void
      {
         var _loc3_:AbstractCondition = null;
         for each(_loc3_ in this.questVO.conditions)
         {
            if(param1 == _loc3_.id)
            {
               _loc3_.isDone = param2;
               if(_loc3_.isDone)
               {
                  _loc3_.progress = _loc3_.requiredValue;
               }
            }
         }
         if(this.questVO.optional)
         {
            this.questVO.isDone = this.checkOneConditionDone();
         }
         else
         {
            this.questVO.isDone = this.checkAllConditionsDone();
         }
      }
      
      public function setProgressOfCondition(param1:int, param2:Number) : void
      {
         var _loc3_:AbstractCondition = null;
         for each(_loc3_ in this.questVO.conditions)
         {
            if(param1 == _loc3_.id)
            {
               _loc3_.progress = param2;
            }
         }
      }
      
      public function setDynamicParams(param1:int, param2:Object) : void
      {
         if(!param2)
         {
            return;
         }
         var _loc3_:AbstractCondition = this.getConditionById(param1);
         if(_loc3_ is IDynamicCondition)
         {
            (_loc3_ as IDynamicCondition).setDynamicParam(param2);
         }
      }
      
      public function get conditions() : Vector.<AbstractCondition>
      {
         return this.questVO.conditions;
      }
      
      public function get questTextStrategy() : IQuestTextStrategy
      {
         return this._questTextStrategy;
      }
      
      public function get wodID() : int
      {
         return this.questVO.wodId;
      }
      
      public function get questType() : String
      {
         return this.questVO.questType;
      }
      
      public function get isVisible() : Boolean
      {
         return this._isVisible;
      }
      
      public function set isVisible(param1:Boolean) : void
      {
         this._isVisible = param1;
      }
      
      public function get isActivated() : Boolean
      {
         return this.questVO.isActivated;
      }
      
      public function set isActivated(param1:Boolean) : void
      {
         this.questVO.isActivated = param1;
      }
      
      public function get isDone() : Boolean
      {
         return this.questVO.isDone;
      }
      
      public function set isDone(param1:Boolean) : void
      {
         var _loc2_:AbstractCondition = null;
         this.questVO.isDone = param1;
         if(this.questVO.isDone && !this.checkAllConditionsDone())
         {
            for each(_loc2_ in this.conditions)
            {
               _loc2_.isDone = true;
               _loc2_.progress = _loc2_.requiredValue;
            }
         }
      }
      
      public function get wodId() : int
      {
         return this.questVO.wodId;
      }
      
      public function get rewards() : Vector.<RewardVO>
      {
         return this.questVO.rewards;
      }
      
      public function get autoActive() : Boolean
      {
         return this.questVO.autoActive;
      }
   }
}

