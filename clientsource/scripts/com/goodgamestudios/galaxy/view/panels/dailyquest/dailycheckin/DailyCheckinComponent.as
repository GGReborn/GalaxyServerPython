package com.goodgamestudios.galaxy.view.panels.dailyquest.dailycheckin
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.dailycheckin.C2SCheckinCheckin;
   import com.goodgamestudios.galaxy.controller.commandVO.dailycheckin.C2SCheckinCollect;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class DailyCheckinComponent extends GalaxyFlashUIComponent
   {
      
      private static const FIRST_DAY_X:int = -250;
      
      private static const FIRST_DAY_Y:int = -145;
      
      private static const DAY_OFFSET_X:int = 1;
      
      private static const DAY_OFFSET_Y:int = 1;
      
      private static const REWARD_TAB_1:String = "rewardTab1";
      
      private static const REWARD_TAB_2:String = "rewardTab2";
      
      private static const REWARD_TAB_3:String = "rewardTab3";
      
      private static const REWARD_TAB_4:String = "rewardTab4";
      
      private static const REWARD_TAB_5:String = "rewardTab5";
      
      private var btnIndexMapping:Dictionary;
      
      private var zSortButtonList:Vector.<SortButtonVO>;
      
      private var currentRewardTab:String;
      
      private var dayItems:Vector.<DailyCheckinDayItem>;
      
      private var dailyCheckinCounter:DailyCheckinCounter;
      
      private var dailyCheckinRewardItems:Vector.<DailyCheckinRewardItem>;
      
      public function DailyCheckinComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_monday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "1");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_tuesday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "2");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_wednesday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "3");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_thursday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "4");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_friday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "5");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_saturday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "6");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_sunday,Constants_XML_Ids.DAILYCHECKIN_COPY_DAY + "7");
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_daysCheckedin,Constants_XML_Ids.DAILYCHECKIN_COPY_CHECKIN_COUNTER);
         this.dailyCheckinCounter = new DailyCheckinCounter(this.dailyCheckinPanel.mc_amountDaysCheckedin);
         this.initRewardItems();
         this.initButtonList();
      }
      
      private function initRewardItems() : void
      {
         this.dailyCheckinRewardItems = new Vector.<DailyCheckinRewardItem>();
         this.dailyCheckinRewardItems.push(this.dailyCheckinPanel.item0);
         this.dailyCheckinRewardItems.push(this.dailyCheckinPanel.item1);
         this.dailyCheckinRewardItems.push(this.dailyCheckinPanel.item2);
         this.dailyCheckinRewardItems.push(this.dailyCheckinPanel.item3);
         this.dailyCheckinRewardItems.push(this.dailyCheckinPanel.item4);
         this.dailyCheckinRewardItems.push(this.dailyCheckinPanel.item5);
      }
      
      private function initButtonList() : void
      {
         this.zSortButtonList = new Vector.<SortButtonVO>();
         this.zSortButtonList.push(new SortButtonVO(REWARD_TAB_1,this.dailyCheckinPanel.btn_rewardTab0));
         this.zSortButtonList.push(new SortButtonVO(REWARD_TAB_2,this.dailyCheckinPanel.btn_rewardTab1));
         this.zSortButtonList.push(new SortButtonVO(REWARD_TAB_3,this.dailyCheckinPanel.btn_rewardTab2));
         this.zSortButtonList.push(new SortButtonVO(REWARD_TAB_4,this.dailyCheckinPanel.btn_rewardTab3));
         this.zSortButtonList.push(new SortButtonVO(REWARD_TAB_5,this.dailyCheckinPanel.btn_rewardTab4));
         this.btnIndexMapping = new Dictionary();
         this.btnIndexMapping[REWARD_TAB_1] = 0;
         this.btnIndexMapping[REWARD_TAB_2] = 1;
         this.btnIndexMapping[REWARD_TAB_3] = 2;
         this.btnIndexMapping[REWARD_TAB_4] = 3;
         this.btnIndexMapping[REWARD_TAB_5] = 4;
      }
      
      override public function show() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.show();
         this.currentRewardTab = null;
         _loc2_ = 0;
         while(_loc2_ < this.zSortButtonList.length && this.currentRewardTab == null)
         {
            _loc1_ = this.getDayCountByRewardTabIndex(_loc2_);
            if(_loc2_ == this.zSortButtonList.length - 1 || !GalaxyModel.dailyCheckin.hasSufficientCheckinDays(_loc1_) && !GalaxyModel.dailyCheckin.isRewardAlreadyCollectedByDayCount(_loc1_))
            {
               this.currentRewardTab = this.zSortButtonList[_loc2_].category;
            }
            _loc2_++;
         }
         this.updateDays();
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.btn_checkin.txt_label,Constants_XML_Ids.DAILYCHECKIN_BTN_CHECKIN);
         this.switchTab(this.currentRewardTab);
         _loc2_ = 0;
         while(_loc2_ < this.zSortButtonList.length)
         {
            _loc1_ = this.getDayCountByRewardTabIndex(_loc2_);
            textfieldManager.saveAndSetText(this.zSortButtonList[_loc2_].button.txt_label,Constants_XML_Ids.DAILYCHECKIN_COPY_CHECKIN_REWARDS,[_loc1_]);
            this.zSortButtonList[_loc2_].button.toolTipText = Constants_XML_Ids.DAILYCHECKIN_TT_CHECKIN_REWARDS + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc1_;
            _loc2_++;
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.dailyCheckin.calendarUpdatedSignal.add(this.updateValues);
      }
      
      override public function destroy() : void
      {
         this.removeDayItems();
         this.dailyCheckinCounter.destroy();
         super.destroy();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.dailyCheckin.calendarUpdatedSignal.remove(this.updateValues);
         super.removeEventsOnHide();
      }
      
      private function switchTab(param1:String) : void
      {
         this.currentRewardTab = param1;
         this.setTabsSelectedState();
         this.updateRewards();
         this.zSortButtons(this.dailyCheckinPanel);
         this.setCategoryButtonToTop(param1,this.dailyCheckinPanel);
      }
      
      private function setTabsSelectedState() : void
      {
         this.dailyCheckinPanel.btn_rewardTab0.isSelected = this.currentRewardTab == REWARD_TAB_1;
         this.dailyCheckinPanel.btn_rewardTab1.isSelected = this.currentRewardTab == REWARD_TAB_2;
         this.dailyCheckinPanel.btn_rewardTab2.isSelected = this.currentRewardTab == REWARD_TAB_3;
         this.dailyCheckinPanel.btn_rewardTab3.isSelected = this.currentRewardTab == REWARD_TAB_4;
         this.dailyCheckinPanel.btn_rewardTab4.isSelected = this.currentRewardTab == REWARD_TAB_5;
      }
      
      private function zSortButtons(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SortButtonVO = null;
         if(this.zSortButtonList.length > 0 && param1 && param1 is MovieClip)
         {
            _loc2_ = int(this.zSortButtonList.length - 1);
            while(_loc2_ > 0)
            {
               _loc3_ = this.zSortButtonList[_loc2_];
               param1.setChildIndex(_loc3_.button,param1.numChildren - 1);
               _loc2_--;
            }
         }
      }
      
      private function setCategoryButtonToTop(param1:String, param2:MovieClip) : void
      {
         var _loc3_:BasicButton = null;
         if(Boolean(this.getButtonFromReferenceList(param1)) && Boolean(param2))
         {
            _loc3_ = this.getButtonFromReferenceList(param1);
            param2.setChildIndex(_loc3_,param2.numChildren - 1);
         }
      }
      
      private function getButtonFromReferenceList(param1:String) : BasicButton
      {
         var _loc2_:BasicButton = null;
         var _loc3_:SortButtonVO = null;
         for each(_loc3_ in this.zSortButtonList)
         {
            if(_loc3_.category == param1)
            {
               _loc2_ = _loc3_.button;
            }
         }
         return _loc2_;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dailyCheckinPanel.btn_checkin:
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheckinCheckin());
               this.dailyCheckinPanel.btn_checkin.enableButton = false;
               break;
            case this.dailyCheckinPanel.btn_rewardTab0:
               this.switchTab(REWARD_TAB_1);
               break;
            case this.dailyCheckinPanel.btn_rewardTab1:
               this.switchTab(REWARD_TAB_2);
               break;
            case this.dailyCheckinPanel.btn_rewardTab2:
               this.switchTab(REWARD_TAB_3);
               break;
            case this.dailyCheckinPanel.btn_rewardTab3:
               this.switchTab(REWARD_TAB_4);
               break;
            case this.dailyCheckinPanel.btn_rewardTab4:
               this.switchTab(REWARD_TAB_5);
               break;
            case this.dailyCheckinPanel.btn_collect:
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SCheckinCollect({"ID":this.getDayCountByRewardTabIndex(this.btnIndexMapping[this.currentRewardTab])}));
               this.dailyCheckinPanel.btn_collect.enableButton = false;
         }
      }
      
      private function updateValues() : void
      {
         this.updateDays();
         this.updateRewards();
      }
      
      private function updateDays() : void
      {
         var _loc1_:DailyCheckinDayItem = null;
         this.removeDayItems();
         this.dayItems = new Vector.<DailyCheckinDayItem>();
         var _loc2_:Boolean = true;
         var _loc3_:int = 7;
         var _loc4_:int = 0;
         while(_loc4_ < GalaxyModel.dailyCheckin.dayList.length)
         {
            _loc1_ = new DailyCheckinDayItem(GalaxyModel.dailyCheckin.dayList[_loc4_]);
            _loc1_.x = FIRST_DAY_X + _loc4_ % _loc3_ * (DailyCheckinDayItem.WIDTH + DAY_OFFSET_X);
            _loc1_.y = FIRST_DAY_Y + Math.floor(_loc4_ / _loc3_) * (DailyCheckinDayItem.HEIGHT + DAY_OFFSET_Y);
            this.dailyCheckinPanel.addChild(_loc1_.dayItem);
            this.dayItems.push(_loc1_);
            if(GalaxyModel.dailyCheckin.dayList[_loc4_].isToday && GalaxyModel.dailyCheckin.dayList[_loc4_].isCheckedIn)
            {
               _loc2_ = false;
            }
            _loc4_++;
         }
         this.dailyCheckinCounter.playCheckinAnimation(GalaxyModel.dailyCheckin.amountCheckinDays);
         this.dailyCheckinPanel.btn_checkin.enableButton = _loc2_;
         this.dailyCheckinPanel.btn_checkin.playBlinkAnimation();
         if(_loc2_)
         {
            this.dailyCheckinPanel.btn_checkin.toolTipText = Constants_XML_Ids.DAILYCHECKIN_TT_CHECKIN;
         }
         else
         {
            this.dailyCheckinPanel.btn_checkin.toolTipText = Constants_XML_Ids.DAILYCHECKIN_TT_CHECKIN_LOCKED;
         }
         textfieldManager.saveAndSetText(this.dailyCheckinPanel.txt_month,Constants_XML_Ids.DAILYCHECKIN_COPY_MONTH + GalaxyModel.dailyCheckin.currentMonth.toString());
      }
      
      private function updateRewards() : void
      {
         var _loc1_:int = 0;
         var _loc4_:DailyCheckinRewardItem = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.zSortButtonList.length)
         {
            _loc1_ = this.getDayCountByRewardTabIndex(_loc2_);
            if(GalaxyModel.dailyCheckin.hasSufficientCheckinDays(_loc1_) && !GalaxyModel.dailyCheckin.isRewardAlreadyCollectedByDayCount(_loc1_))
            {
               (this.zSortButtonList[_loc2_].button as BasicStateModifiableButton).modifiedState = true;
            }
            else
            {
               (this.zSortButtonList[_loc2_].button as BasicStateModifiableButton).modifiedState = false;
            }
            _loc2_++;
         }
         var _loc3_:Vector.<RewardVO> = GalaxyModel.dailyCheckin.dailyCheckinRewards[this.btnIndexMapping[this.currentRewardTab]].rewardList;
         var _loc5_:int = 0;
         while(_loc5_ < this.dailyCheckinRewardItems.length)
         {
            this.dailyCheckinRewardItems[_loc5_].visible = false;
            this.dailyCheckinRewardItems[_loc5_].mouseChildren = false;
            _loc5_++;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = this.dailyCheckinRewardItems[_loc6_];
            _loc4_.visible = true;
            textfieldManager.setText(_loc4_.txt_value,String(_loc3_[_loc6_].rewardAmount));
            if(this.isRewardAlreadyCollectedByCurrentRewardTab())
            {
               _loc4_.blend.visible = true;
            }
            else
            {
               _loc4_.blend.visible = false;
            }
            _loc4_.assetHolder.clear();
            _loc4_.assetHolder.addChild(_loc3_[_loc6_].icon);
            _loc4_.assetHolder.scaleX = 1.5;
            _loc4_.assetHolder.scaleY = 1.5;
            _loc4_.toolTipText = _loc3_[_loc6_].toolTipProperty;
            _loc4_.assetHolder.mouseEnabled = false;
            _loc4_.assetHolder.mouseChildren = false;
            _loc6_++;
         }
         if(this.isRewardAlreadyCollectedByCurrentRewardTab())
         {
            this.dailyCheckinPanel.btn_collect.visible = false;
            this.dailyCheckinPanel.icon_collect.visible = true;
            this.dailyCheckinPanel.icon_collect.toolTipText = Constants_XML_Ids.TERMS_TT_COLLECT_REWARD_COLLECTED;
         }
         else
         {
            this.dailyCheckinPanel.btn_collect.visible = true;
            this.dailyCheckinPanel.icon_collect.visible = false;
            _loc1_ = this.getDayCountByRewardTabIndex(this.btnIndexMapping[this.currentRewardTab]);
            if(GalaxyModel.dailyCheckin.hasSufficientCheckinDays(_loc1_))
            {
               this.dailyCheckinPanel.btn_collect.toolTipText = Constants_XML_Ids.TERMS_TT_COLLECT_REWARD;
               this.dailyCheckinPanel.btn_collect.enableButton = true;
               this.dailyCheckinPanel.btn_collect.playBlinkAnimation();
            }
            else
            {
               this.dailyCheckinPanel.btn_collect.enableButton = false;
               this.dailyCheckinPanel.btn_collect.toolTipText = Constants_XML_Ids.DAILYCHECKIN_TT_COLLECT_LOCKED + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc1_;
            }
         }
      }
      
      private function getDayCountByRewardTabIndex(param1:int) : int
      {
         return GalaxyModel.dailyCheckin.dailyCheckinRewards[param1].dayCount;
      }
      
      private function isRewardAlreadyCollectedByCurrentRewardTab() : Boolean
      {
         var _loc1_:int = GalaxyModel.dailyCheckin.dailyCheckinRewards[this.btnIndexMapping[this.currentRewardTab]].dayCount;
         return GalaxyModel.dailyCheckin.isRewardAlreadyCollectedByDayCount(_loc1_);
      }
      
      private function removeDayItems() : void
      {
         if(this.dayItems != null)
         {
            while(this.dayItems.length > 0)
            {
               this.dayItems[0].destroy();
               this.dayItems.splice(0,1);
            }
         }
      }
      
      private function get dailyCheckinPanel() : DailyCheckinPanel
      {
         return disp as DailyCheckinPanel;
      }
   }
}

