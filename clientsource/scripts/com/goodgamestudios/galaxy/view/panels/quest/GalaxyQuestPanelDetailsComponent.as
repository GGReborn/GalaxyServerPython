package com.goodgamestudios.galaxy.view.panels.quest
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.QuestConditionScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.GalaxyRewardComponent;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyMissionTipInfoComponent;
   import com.goodgamestudios.signal.ObjectSignal;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import flash.display.DisplayObject;
   
   public class GalaxyQuestPanelDetailsComponent extends GalaxyFlashUIComponent
   {
      
      public var spendbtnClickedSignal:ObjectSignal = new ObjectSignal();
      
      private var rewardComponent:GalaxyRewardComponent;
      
      private var conditionList:ItemScrollList;
      
      private var infoComponent:GalaxyMissionTipInfoComponent;
      
      private const MISSIONDETAILSSCROLLSTEP:int = 3;
      
      public function GalaxyQuestPanelDetailsComponent(param1:DisplayObject)
      {
         super(param1);
         this.rewardComponent = new GalaxyRewardComponent(this.missionDetailsComponent.rewardComponent);
         this.infoComponent = new GalaxyMissionTipInfoComponent(param1);
         this.infoComponent.scaleWidth = 500;
         this.infoComponent.scaleHeight = 192;
      }
      
      override protected function init() : void
      {
         super.init();
         this.conditionList = new ItemScrollList(this.missionDetailsComponent.conditionList.mc_itemContainer,this.missionDetailsComponent.conditionList);
         this.conditionList.scrollItemClass = GalaxyQuestPanelConditionScrollItem;
         this.conditionList.scrollStep = this.MISSIONDETAILSSCROLLSTEP;
         this.missionDetailsComponent.txt_infoDesc.mouseEnabled = false;
         this.missionDetailsComponent.txt_infoTitle.mouseEnabled = false;
      }
      
      override public function show() : void
      {
         super.show();
         this.infoComponent.show();
      }
      
      override public function addEventsOnShow() : void
      {
         this.conditionList.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         super.addEventsOnShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.infoComponent.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.conditionList.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.conditionList.remove();
         super.destroy();
      }
      
      protected function onScrollItemClick(param1:ScrollItemEvent) : void
      {
         var _loc2_:QuestConditionScrollItemVO = null;
         var _loc3_:AbstractCondition = null;
         switch(param1.originTarget)
         {
            case this.missionDetailsComponent.conditionList.mc_itemContainer.item0.icon_holder.btn_donate:
            case this.missionDetailsComponent.conditionList.mc_itemContainer.item1.icon_holder.btn_donate:
            case this.missionDetailsComponent.conditionList.mc_itemContainer.item2.icon_holder.btn_donate:
               _loc2_ = param1.scrollItem.scrollItemVO as QuestConditionScrollItemVO;
               _loc3_ = _loc2_.condition;
               if(!_loc3_.isDone)
               {
                  this.spendbtnClickedSignal.signal(_loc3_);
               }
         }
      }
      
      public function setMissionDetails(param1:IQuestProxy) : void
      {
         var _loc3_:AbstractCondition = null;
         var _loc4_:QuestConditionScrollItemVO = null;
         this.clearFields();
         textfieldManager.saveAndSetText(this.missionDetailsComponent.txt_title_conditions,Constants_XML_Ids.QUESTMENU_COPY_TASK);
         textfieldManager.saveAndSetText(this.missionDetailsComponent.txt_title,param1.questTextStrategy.titleText);
         textfieldManager.saveAndSetText(this.missionDetailsComponent.txt_storyline,param1.questTextStrategy.infoText);
         if(GalaxyModel.languageData.getTextById(param1.questTextStrategy.tipText).length > 0)
         {
            this.infoComponent.setInfoTitle(Constants_XML_Ids.QUESTMENU_COPY_TIP);
            this.infoComponent.setInfoText(param1.questTextStrategy.tipText);
            this.missionDetailsComponent.btn_info.visible = true;
            this.missionDetailsComponent.hit_info.visible = true;
         }
         this.conditionList.clear();
         var _loc2_:Vector.<AbstractCondition> = param1.conditions;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new QuestConditionScrollItemVO();
            _loc4_.condition = _loc3_;
            this.conditionList.pushContent(_loc4_);
         }
         this.conditionList.initList(0);
         this.rewardComponent.iconScaleFac = 1;
         this.rewardComponent.setRewards(param1.rewards);
      }
      
      public function rewardItem(param1:int) : QuestPanelRewardItem
      {
         return this.missionDetailsComponent.rewardComponent["item" + param1] as QuestPanelRewardItem;
      }
      
      public function refresh() : void
      {
         this.conditionList.initList(0);
      }
      
      public function clearFields() : void
      {
         this.missionDetailsComponent.txt_storyline.text = "";
         this.missionDetailsComponent.txt_title.text = "";
         this.missionDetailsComponent.txt_title_conditions.text = "";
         this.missionDetailsComponent.txt_infoTitle.text = "";
         this.missionDetailsComponent.txt_infoDesc.text = "";
         this.missionDetailsComponent.btn_info.visible = false;
         this.missionDetailsComponent.hit_info.visible = false;
         this.conditionList.clear();
         this.rewardComponent.setRewards(null);
      }
      
      public function get missionDetailsComponent() : QuestPanelMissionDetailsComponent
      {
         return disp as QuestPanelMissionDetailsComponent;
      }
   }
}

