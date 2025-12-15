package com.goodgamestudios.galaxy.view.panels.dailyquest.dailymission
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.condition.DailyQuestPointsOwnCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.DailyRewardQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyDailyQuestRewardComponent extends GalaxyFlashUIComponent
   {
      
      private const NUM_OF_ITEMS:int = 4;
      
      private var itemRenderList:Vector.<GalaxyDailyQuestRewardItem>;
      
      public function GalaxyDailyQuestRewardComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.component.txt_maxPoints_copy,Constants_XML_Ids.DAILYMISSION_COPY_POINTS_AMOUNT_MAX);
         textfieldManager.saveAndSetText(this.component.txt_currentPoints_copy,Constants_XML_Ids.DAILYMISSION_COPY_POINTS_AMOUNT_COLLECTED);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.questData.dailyQuestRewardDoneSignal.add(this.onDoneRewardQuest);
         GalaxyModel.questData.dailyQuestConfirmedSignal.add(this.onDailyQuestConfirmed);
         GalaxyModel.questData.dailyQuestPanelThresholdSignal.add(this.fillRewardList);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.questData.dailyQuestRewardDoneSignal.remove(this.onDoneRewardQuest);
         GalaxyModel.questData.dailyQuestConfirmedSignal.remove(this.onDailyQuestConfirmed);
         GalaxyModel.questData.dailyQuestPanelThresholdSignal.remove(this.fillRewardList);
         super.removeEventsOnHide();
      }
      
      private function onDailyQuestConfirmed() : void
      {
         this.fillRewardList();
      }
      
      private function onDoneRewardQuest() : void
      {
         this.fillRewardList();
      }
      
      override public function show() : void
      {
         super.show();
         this.fillRewardList();
      }
      
      override public function hide() : void
      {
         this.resetItems();
         super.hide();
      }
      
      private function fillRewardList() : void
      {
         if(!this.itemRenderList)
         {
            this.createItemList();
         }
         this.setItems();
      }
      
      private function createItemList() : void
      {
         this.itemRenderList = new Vector.<GalaxyDailyQuestRewardItem>();
         var _loc1_:int = 0;
         while(_loc1_ < this.NUM_OF_ITEMS)
         {
            this.itemRenderList.push(new GalaxyDailyQuestRewardItem());
            _loc1_++;
         }
      }
      
      private function setItems() : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:int = 0;
         var _loc6_:GalaxyDailyQuestRewardItem = null;
         var _loc7_:DailyRewardQuestProxy = null;
         var _loc8_:AbstractCondition = null;
         var _loc9_:int = 0;
         var _loc1_:Vector.<IQuestProxy> = GalaxyModel.questData.dailyRewardQuests;
         for each(_loc3_ in this.component.progressContainer.arrows)
         {
            _loc3_.visible = false;
         }
         _loc4_ = 0;
         while(_loc4_ < this.NUM_OF_ITEMS)
         {
            _loc6_ = this.itemRenderList[_loc4_];
            _loc7_ = _loc1_[_loc4_] as DailyRewardQuestProxy;
            for each(_loc8_ in _loc7_.conditions)
            {
               if(_loc8_ is DailyQuestPointsOwnCondition)
               {
                  for each(_loc3_ in this.component.progressContainer.arrows)
                  {
                     _loc9_ = parseInt(_loc3_.name.substr(5));
                     if(_loc8_.requiredValue == (_loc9_ + 1) * 5)
                     {
                        _loc3_.visible = true;
                     }
                  }
               }
            }
            _loc6_.setItem(_loc7_,this.item(_loc4_));
            _loc4_++;
         }
         _loc2_ = GalaxyModel.questData.getCurrentDailyQuestPoints();
         var _loc5_:int = GalaxyModel.questData.getMaxDailyQuestPoints();
         textfieldManager.setText(this.component.txt_maxPoints,_loc5_.toString());
         textfieldManager.setText(this.component.txt_currentPoints,_loc2_.toString());
         this.component.progressContainer.bar.scaleY = _loc2_ / _loc5_;
      }
      
      private function resetItems() : void
      {
         var _loc2_:GalaxyDailyQuestRewardItem = null;
         if(!this.itemRenderList)
         {
            return;
         }
         var _loc1_:int = 0;
         while(_loc1_ < this.NUM_OF_ITEMS)
         {
            _loc2_ = this.itemRenderList[_loc1_];
            _loc2_.reset();
            _loc1_++;
         }
      }
      
      private function item(param1:int) : DailyQuestRewardItemContainer
      {
         return this.component["item" + param1] as DailyQuestRewardItemContainer;
      }
      
      private function get component() : DailyRewardComponent
      {
         return disp as DailyRewardComponent;
      }
   }
}

