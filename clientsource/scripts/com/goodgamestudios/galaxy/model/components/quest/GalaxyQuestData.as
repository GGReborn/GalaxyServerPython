package com.goodgamestudios.galaxy.model.components.quest
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestAccomplishedVO;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestRewardConfirmedVO;
   import com.goodgamestudios.galaxy.factories.ConditionCreator;
   import com.goodgamestudios.galaxy.factories.QuestProxyCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.DailyQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.DailyRewardQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IDailyQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StarterQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StoryQuestProxy;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildPopulationBuildingTutorialStep;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.Dictionary;
   
   public class GalaxyQuestData extends GalaxyBasicData
   {
      
      public static var conditionFactory:ConditionCreator = new ConditionCreator();
      
      public var newConditionDoneSignal:IntSignal = new IntSignal();
      
      public var questListChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var conditionProgressedSignal:IntSignal = new IntSignal();
      
      public var dailyQuestConfirmedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var dailyQuestRewardDoneSignal:NoneValueSignal = new NoneValueSignal();
      
      public var dailyQuestPanelThresholdSignal:NoneValueSignal = new NoneValueSignal();
      
      public var dailyQuestPanelHideSignal:NoneValueSignal = new NoneValueSignal();
      
      public var newAutomaticActivatedQuestSignal:IntSignal = new IntSignal();
      
      public var clickedQuestSignal:ArraySignal = new ArraySignal();
      
      public var questDoneSignal:IntSignal = new IntSignal();
      
      private var createdQuests:Dictionary;
      
      private var questWodXmlList:Array;
      
      private var questProxyCreator:QuestProxyCreator;
      
      public function GalaxyQuestData()
      {
         super();
         this.destroy();
         updateInterval = 500;
      }
      
      private function createQuestWodXMLList() : void
      {
         var _loc1_:WodElementVO = null;
         this.questWodXmlList = new Array();
         this.questProxyCreator = new QuestProxyCreator();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node == GalaxyWodData.QUESTS)
            {
               this.questWodXmlList.push(_loc1_);
            }
         }
      }
      
      public function testQuest() : void
      {
         var _loc1_:IQuestProxy = null;
         var _loc2_:WodElementVO = null;
         var _loc3_:AbstractCondition = null;
         var _loc4_:int = 0;
         var _loc5_:RewardVO = null;
         var _loc6_:int = 0;
         var _loc7_:StarterQuestProxy = null;
         for each(_loc2_ in this.questWodXmlList)
         {
            _loc1_ = this.questProxyCreator.create(_loc2_.xmlElement);
            if(_loc1_.questType == Constants_Quest.MISSIONTYPE_STORY)
            {
               _loc6_ = StoryQuestProxy(_loc1_).starterWodId;
               if(_loc6_ > 0)
               {
                  _loc7_ = this.createQuestById(_loc6_) as StarterQuestProxy;
                  StoryQuestProxy(_loc1_).addStarterItemVOList(_loc7_.starterVOList);
               }
            }
            if(_loc1_.questTextStrategy != null)
            {
            }
            _loc4_ = 1;
            if(Boolean(_loc1_.conditions) && _loc1_.conditions.length > 0)
            {
               for each(_loc3_ in _loc1_.conditions)
               {
                  _loc4_++;
               }
            }
            _loc4_ = 1;
            if(Boolean(_loc1_.rewards) && _loc1_.rewards.length > 0)
            {
               for each(_loc5_ in _loc1_.rewards)
               {
                  _loc4_++;
               }
            }
         }
      }
      
      public function parseQUS(param1:Object) : void
      {
         this.parseRunningQuest(param1.RQ);
         this.parseQuestsToActivate(param1.QTA);
         this.parseDailyQuests(param1.DQ);
         this.parseConfirmedDailyQuests(param1.DDQ);
         this.questListChangedSignal.signal();
         this.dailyQuestPanelThresholdSignal.signal();
      }
      
      public function parseQUD(param1:Object) : void
      {
         var _loc2_:int = int(param1.QID);
         var _loc3_:IQuestProxy = this.getQuestById(_loc2_);
         _loc3_.isDone = true;
         this.handleDoneQuestByType(_loc3_,_loc2_);
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.QUEST_FINISHED + _loc3_.questType.toLowerCase() + "_" + _loc2_);
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is BuildPopulationBuildingTutorialStep)
         {
            GalaxyModel.tutorialData.currentStep.showFinisher();
         }
      }
      
      private function handleDoneQuestByType(param1:IQuestProxy, param2:int) : void
      {
         switch(param1.questType)
         {
            case Constants_Quest.MISSIONTYPE_STARTER:
               param1.isVisible = false;
               this.questListChangedSignal.signal();
               break;
            case Constants_Quest.MISSIONTYPE_STORY:
            case Constants_Quest.MISSIONTYPE_STANDARD:
               param1.isVisible = true;
               this.questListChangedSignal.signal();
               this.questDoneSignal.signal(param2);
               break;
            case Constants_Quest.MISSIONTYPE_DAILY_REWARD:
               this.dailyQuestRewardDoneSignal.signal();
         }
         this.dailyQuestPanelThresholdSignal.signal();
      }
      
      public function parseQUN(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc6_:AbstractCondition = null;
         var _loc2_:int = int(param1.QID);
         var _loc3_:Array = param1.QC;
         var _loc4_:IQuestProxy = this.getQuestById(_loc2_);
         if(!_loc4_)
         {
            return;
         }
         _loc4_.isActivated = true;
         _loc4_.isVisible = true;
         this.setConditionsOfQuest(_loc4_,_loc3_);
         if(_loc4_.autoActive && _loc4_.questType != Constants_Quest.MISSIONTYPE_DAILY_CONDITION && _loc4_.questType != Constants_Quest.MISSIONTYPE_DAILY_REWARD)
         {
            this.newAutomaticActivatedQuestSignal.signal(_loc2_);
         }
         this.questListChangedSignal.signal();
         if(GalaxyModel.tutorialData.active && _loc4_.questType == Constants_Quest.MISSIONTYPE_STARTER)
         {
            _loc5_ = new Object();
            _loc6_ = _loc4_.conditions[0];
            _loc5_.QID = _loc4_.wodId;
            _loc5_.CID = _loc6_.id;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestAccomplishedVO(_loc5_));
         }
      }
      
      public function parseQUR(param1:Object) : void
      {
         var _loc2_:int = int(param1.QID);
         var _loc3_:IQuestProxy = this.getQuestById(_loc2_);
         _loc3_.isVisible = false;
         _loc3_.isActivated = false;
         this.questListChangedSignal.signal();
      }
      
      public function parseQAN(param1:Object) : void
      {
         var _loc2_:int = int(param1.QID);
         var _loc3_:IQuestProxy = this.getQuestById(_loc2_);
         if(_loc3_)
         {
            _loc3_.isVisible = true;
            _loc3_.isActivated = false;
            this.questListChangedSignal.signal();
         }
      }
      
      public function parseQRC(param1:Object) : void
      {
         var _loc2_:int = int(param1.QID);
         var _loc3_:IQuestProxy = this.getQuestById(_loc2_);
         this.handleQuestRewardConfirmationByType(_loc3_);
      }
      
      private function handleQuestRewardConfirmationByType(param1:IQuestProxy) : void
      {
         switch(param1.questType)
         {
            case Constants_Quest.MISSIONTYPE_STANDARD:
            case Constants_Quest.MISSIONTYPE_STORY:
            case Constants_Quest.MISSIONTYPE_STARTER:
               param1.isVisible = false;
               this.questListChangedSignal.signal();
               if(GalaxyModel.tutorialData.active && param1.questType == Constants_Quest.MISSIONTYPE_STORY)
               {
                  GalaxyModel.tutorialData.currentStep.startThisStep();
               }
               GalaxyDialogHandler.getInstance().blockDialogs = false;
               break;
            case Constants_Quest.MISSIONTYPE_DAILY_CONDITION:
            case Constants_Quest.MISSIONTYPE_DAILY_REWARD:
               (param1 as IDailyQuestProxy).isConfirmed = true;
               this.dailyQuestConfirmedSignal.signal();
         }
      }
      
      public function parseQUP(param1:Object) : void
      {
         var _loc2_:int = int(param1.QID);
         var _loc3_:IQuestProxy = this.getQuestById(_loc2_);
         var _loc4_:Array = param1.QC;
         this.setConditionsOfQuest(_loc3_,_loc4_);
      }
      
      private function parseRunningQuest(param1:Array) : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         for each(_loc3_ in param1)
         {
            _loc4_ = int(_loc3_.QID);
            _loc5_ = _loc3_.QC;
            _loc2_ = this.getQuestById(_loc4_);
            if(_loc2_)
            {
               _loc2_.isActivated = true;
               _loc2_.isVisible = true;
               this.setConditionsOfQuest(_loc2_,_loc5_);
            }
         }
      }
      
      private function parseQuestsToActivate(param1:Array) : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:int = 0;
         for each(_loc3_ in param1)
         {
            _loc2_ = this.getQuestById(_loc3_);
            if(_loc2_)
            {
               _loc2_.isActivated = false;
               _loc2_.isVisible = true;
            }
         }
      }
      
      private function parseDailyQuests(param1:Array) : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         for each(_loc3_ in param1)
         {
            _loc4_ = int(_loc3_.QID);
            _loc2_ = this.getQuestById(_loc4_);
            if(_loc2_)
            {
               _loc5_ = _loc3_.QC;
               this.setConditionsOfQuest(_loc2_,_loc5_);
               (_loc2_ as IDailyQuestProxy).isConfirmed = false;
            }
         }
      }
      
      private function parseConfirmedDailyQuests(param1:Array) : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         for each(_loc3_ in param1)
         {
            _loc4_ = _loc3_.PS;
            _loc5_ = int(_loc3_.ID);
            _loc2_ = this.getQuestById(_loc5_);
            if(_loc2_)
            {
               _loc2_.isDone = true;
               _loc2_.setDynamicParams(1,_loc4_);
               (_loc2_ as IDailyQuestProxy).isConfirmed = true;
            }
         }
      }
      
      private function setConditionsOfQuest(param1:IQuestProxy, param2:Array) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Boolean = false;
         for each(_loc4_ in param2)
         {
            _loc5_ = int(_loc4_.CID);
            _loc6_ = Number(_loc4_.P);
            _loc7_ = Boolean(_loc4_.D);
            if((_loc7_) && !param1.getConditionById(_loc5_).isDone)
            {
               _loc3_ = true;
            }
            param1.setProgressOfCondition(_loc5_,_loc6_);
            param1.setDynamicParams(_loc5_,_loc4_.PS);
            param1.setDoneCondition(_loc5_,_loc7_);
         }
         if(_loc3_)
         {
            this.newConditionDoneSignal.signal(param1.wodId);
         }
         this.conditionProgressedSignal.signal(param1.wodId);
      }
      
      public function get visiblePanelQuests() : Vector.<IQuestProxy>
      {
         var _loc2_:IQuestProxy = null;
         var _loc1_:Vector.<IQuestProxy> = new Vector.<IQuestProxy>();
         for each(_loc2_ in this.createdQuests)
         {
            if(_loc2_.isVisible && !this.isDailyQuestType(_loc2_))
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_.sort(this.sortQuestAlgo);
      }
      
      private function isDailyQuestType(param1:IQuestProxy) : Boolean
      {
         if(param1.questType == Constants_Quest.MISSIONTYPE_DAILY_CONDITION || param1.questType == Constants_Quest.MISSIONTYPE_DAILY_REWARD)
         {
            return true;
         }
         return false;
      }
      
      public function getRewardFromDoneQuests() : void
      {
         var _loc1_:IQuestProxy = null;
         var _loc2_:Object = null;
         for each(_loc1_ in this.createdQuests)
         {
            if(_loc1_.isVisible && _loc1_.isDone)
            {
               _loc2_ = new Object();
               _loc2_.QID = _loc1_.wodId;
               GalaxyDialogHandler.getInstance().blockDialogs = true;
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestRewardConfirmedVO(_loc2_));
            }
         }
      }
      
      private function createQuestById(param1:int) : IQuestProxy
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:WodElementVO = null;
         var _loc4_:int = 0;
         var _loc5_:StarterQuestProxy = null;
         for each(_loc3_ in this.questWodXmlList)
         {
            if(_loc3_.wodID == param1)
            {
               _loc2_ = this.questProxyCreator.create(_loc3_.xmlElement);
               this.createdQuests[_loc2_.wodId] = _loc2_;
               if(_loc2_.questType == Constants_Quest.MISSIONTYPE_STORY)
               {
                  _loc4_ = StoryQuestProxy(_loc2_).starterWodId;
                  if(_loc4_ > 0)
                  {
                     _loc5_ = this.createQuestById(_loc4_) as StarterQuestProxy;
                     StoryQuestProxy(_loc2_).addStarterItemVOList(_loc5_.starterVOList);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function getQuestById(param1:int) : IQuestProxy
      {
         if(this.createdQuests[param1])
         {
            return this.createdQuests[param1];
         }
         return this.createQuestById(param1);
      }
      
      private function sortDailyQuest(param1:DailyQuestProxy, param2:DailyQuestProxy) : Number
      {
         if(param1.isDone && !param2.isDone)
         {
            return 1;
         }
         if(!param1.isDone && param2.isDone)
         {
            return -1;
         }
         if(param1.sortId < param2.sortId)
         {
            return -1;
         }
         return 1;
      }
      
      private function sortDailyRewardQuest(param1:DailyRewardQuestProxy, param2:DailyRewardQuestProxy) : Number
      {
         if(param1.sortId > param2.sortId)
         {
            return -1;
         }
         return 1;
      }
      
      private function sortQuestAlgo(param1:IQuestProxy, param2:IQuestProxy) : Number
      {
         if(!param1.isActivated && param2.isActivated)
         {
            return -1;
         }
         if(param1.isActivated && !param2.isActivated)
         {
            return 1;
         }
         if(param1.isDone && !param2.isDone)
         {
            return -1;
         }
         if(!param1.isDone && param2.isDone)
         {
            return 1;
         }
         if(param1.questType == Constants_Quest.MISSIONTYPE_STORY && param2.questType != Constants_Quest.MISSIONTYPE_STORY)
         {
            return -1;
         }
         if(param1.questType != Constants_Quest.MISSIONTYPE_STORY && param2.questType == Constants_Quest.MISSIONTYPE_STORY)
         {
            return 1;
         }
         if(param1.wodId < param2.wodId)
         {
            return -1;
         }
         if(param1.wodId > param2.wodId)
         {
            return 1;
         }
         return 0;
      }
      
      public function get dailyQuests() : Vector.<IQuestProxy>
      {
         var _loc1_:Vector.<IQuestProxy> = this.getQuestsByType(Constants_Quest.MISSIONTYPE_DAILY_CONDITION);
         _loc1_.sort(this.sortDailyQuest);
         return _loc1_;
      }
      
      public function get dailyRewardQuests() : Vector.<IQuestProxy>
      {
         var _loc1_:Vector.<IQuestProxy> = this.getQuestsByType(Constants_Quest.MISSIONTYPE_DAILY_REWARD);
         _loc1_.sort(this.sortDailyRewardQuest);
         return _loc1_;
      }
      
      public function getMaxDailyQuestPoints() : int
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:RewardVO = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.dailyQuests)
         {
            _loc3_ = _loc2_.rewards[0];
            _loc1_ += _loc3_.rewardAmount;
         }
         return _loc1_;
      }
      
      public function getCurrentDailyQuestPoints() : int
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:RewardVO = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.dailyQuests)
         {
            if(_loc2_.isDone)
            {
               _loc3_ = _loc2_.rewards[0];
               _loc1_ += _loc3_.rewardAmount;
            }
         }
         return _loc1_;
      }
      
      public function get allAvailableDailyQuestRewardsCollected() : Boolean
      {
         var _loc1_:DailyRewardQuestProxy = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.dailyRewardQuests.length)
         {
            _loc1_ = this.dailyRewardQuests[_loc2_] as DailyRewardQuestProxy;
            if(!_loc1_.isConfirmed && _loc1_.isDone)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      private function getQuestsByType(param1:String) : Vector.<IQuestProxy>
      {
         var _loc3_:IQuestProxy = null;
         var _loc2_:Vector.<IQuestProxy> = new Vector.<IQuestProxy>(0);
         for each(_loc3_ in this.createdQuests)
         {
            if(_loc3_.questType == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      override public function destroy() : void
      {
         this.createQuestWodXMLList();
         this.createdQuests = new Dictionary();
         super.destroy();
      }
      
      public function dispatchDailyQuestPanelHideSignal() : void
      {
         if(GalaxyModel.dailyCheckin.isCurrentDayCheckedIn)
         {
            this.dailyQuestPanelHideSignal.signal();
         }
      }
   }
}

