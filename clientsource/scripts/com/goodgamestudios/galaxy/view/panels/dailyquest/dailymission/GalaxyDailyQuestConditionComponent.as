package com.goodgamestudios.galaxy.view.panels.dailyquest.dailymission
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.helper.ScrollContainer;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class GalaxyDailyQuestConditionComponent extends GalaxyFlashUIComponent
   {
      
      private var scrollContainer:ScrollContainer;
      
      private var contentList:Sprite;
      
      private const maskHeight:Number = 342;
      
      public function GalaxyDailyQuestConditionComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.contentList = new Sprite();
         this.scrollContainer = new ScrollContainer(this.maskHeight,this.component.content_mc,this.component.slider_bar);
         this.scrollContainer.setButtonToolTips(Constants_XML_Ids.TERMS_TT_SCROLL_UP,Constants_XML_Ids.TERMS_TT_SCROLL_DOWN);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.questData.dailyQuestConfirmedSignal.add(this.initDailyQuests);
         GalaxyModel.questData.conditionProgressedSignal.add(this.onQuestProgressed);
      }
      
      private function onQuestProgressed(param1:int) : void
      {
         if(GalaxyModel.questData.getQuestById(param1).questType == Constants_Quest.MISSIONTYPE_DAILY_CONDITION)
         {
            this.initDailyQuests();
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.questData.conditionProgressedSignal.remove(this.initDailyQuests);
         GalaxyModel.questData.dailyQuestConfirmedSignal.remove(this.onQuestProgressed);
         super.removeEventsOnHide();
      }
      
      override public function show() : void
      {
         super.show();
         this.initDailyQuests();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.clearContent();
      }
      
      override public function destroy() : void
      {
         this.scrollContainer.destroy();
         super.destroy();
      }
      
      private function createConditionList(param1:Vector.<IQuestProxy>) : void
      {
         this.clearContent();
         var _loc2_:int = this.getNumOfDoneQuest(param1);
         var _loc3_:int = param1.length - _loc2_;
         var _loc4_:int = 0;
         this.addHeadline(Constants_XML_Ids.DAILYMISSION_COPY_TASKS_OPEN,_loc3_);
         this.addItemsOnList(_loc4_,_loc3_,param1,this.contentList);
         this.addHeadline("",0).visible = false;
         this.addHeadline(Constants_XML_Ids.DAILYMISSION_COPY_TASKS_FINISHED,_loc2_);
         this.addItemsOnList(_loc3_,param1.length,param1,this.contentList);
         this.component.content_mc.addChild(this.contentList);
      }
      
      private function addHeadline(param1:String, param2:int) : MovieClip
      {
         var _loc3_:DailyConditionHeadlineElement = new DailyConditionHeadlineElement();
         textfieldManager.saveAndSetText(_loc3_.txt_title,param1,[param2,GalaxyModel.questData.dailyQuests.length]);
         _loc3_.y = this.contentList.height;
         this.contentList.addChild(_loc3_);
         return _loc3_;
      }
      
      private function initDailyQuests() : void
      {
         var _loc1_:Vector.<IQuestProxy> = GalaxyModel.questData.dailyQuests;
         this.createConditionList(_loc1_);
      }
      
      private function addItemsOnList(param1:int, param2:int, param3:Vector.<IQuestProxy>, param4:Sprite) : void
      {
         var _loc5_:IQuestProxy = null;
         var _loc6_:AbstractCondition = null;
         var _loc7_:DailyConditionElement = null;
         while(param1 < param2)
         {
            _loc5_ = param3[param1];
            _loc6_ = _loc5_.conditions[0];
            _loc7_ = new DailyConditionElement();
            _loc7_.mouseChildren = false;
            if(_loc6_.isDone)
            {
               _loc7_.gotoAndStop(2);
            }
            else if(!_loc6_.isPossibleToSatisfy)
            {
               _loc7_.toolTipText = _loc6_.getImpossibleToSatisfyTextId();
               _loc7_.gotoAndStop(3);
            }
            else
            {
               _loc7_.gotoAndStop(1);
            }
            textfieldManager.saveAndSetText(_loc7_.txt_title,_loc6_.getConditionTextID(),_loc6_.getConditionTextParams());
            textfieldManager.saveAndSetText(_loc7_.txt_todo,GenericTextIds.VALUE_PROPORTIONAL_VALUE,[_loc6_.progress,_loc6_.requiredValue]);
            param4.addChild(_loc7_);
            _loc7_.y = param4.height;
            param1++;
         }
      }
      
      private function getNumOfDoneQuest(param1:Vector.<IQuestProxy>) : int
      {
         var _loc3_:IQuestProxy = null;
         var _loc2_:int = 0;
         for each(_loc3_ in param1)
         {
            if(_loc3_.isDone)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      private function clearContent() : void
      {
         var _loc1_:DisplayObject = null;
         while(this.contentList.numChildren > 0)
         {
            _loc1_ = this.contentList.removeChildAt(0);
            _loc1_ = null;
         }
         this.component.content_mc.clear();
      }
      
      private function get component() : DailyConditionComponent
      {
         return disp as DailyConditionComponent;
      }
   }
}

