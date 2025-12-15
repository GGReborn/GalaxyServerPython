package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.model.components.quest.QuestConditionScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanelTooltipConditionScrollItem;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyAdvancedQuestToolTipProperties;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   
   public class GalaxyAdvancedQuestToolTip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyAdvancedQuestToolTip";
      
      private const MISSIONDETAILSSCROLLSTEP:int = 1;
      
      private var conditionList:ItemScrollList;
      
      public function GalaxyAdvancedQuestToolTip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.conditionList = new ItemScrollList(this.advancedTooltip.conditionList.mc_itemContainer,this.advancedTooltip.conditionList);
         this.conditionList.scrollItemClass = GalaxyQuestPanelTooltipConditionScrollItem;
         this.conditionList.scrollStep = this.MISSIONDETAILSSCROLLSTEP;
      }
      
      override protected function applyProperties() : void
      {
         var _loc3_:AbstractCondition = null;
         var _loc4_:QuestConditionScrollItemVO = null;
         var _loc1_:IQuestProxy = this.advancedTooltipProperties.questProxy;
         textFieldManager.saveAndSetText(this.advancedTooltip.txt_title_missions,_loc1_.questTextStrategy.titleText);
         this.conditionList.clear();
         var _loc2_:Vector.<AbstractCondition> = _loc1_.conditions;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new QuestConditionScrollItemVO();
            _loc4_.condition = _loc3_;
            this.conditionList.pushContent(_loc4_);
         }
         this.conditionList.initList(0);
         this.advancedTooltip.bg.height = 50 + this.advancedTooltip.conditionList.mc_itemContainer.item0.height * _loc2_.length;
      }
      
      override public function destroy() : void
      {
         this.conditionList.remove();
         super.destroy();
      }
      
      protected function get advancedTooltip() : QuestPanelItemToolTip
      {
         return disp as QuestPanelItemToolTip;
      }
      
      protected function get advancedTooltipProperties() : GalaxyAdvancedQuestToolTipProperties
      {
         return properties as GalaxyAdvancedQuestToolTipProperties;
      }
   }
}

