package com.goodgamestudios.galaxy.view.panels.quest
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.quest.QuestConditionScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.condition.ResourceProduceCondition;
   import com.goodgamestudios.galaxy.model.components.quest.condition.ResourceSendCondition;
   import com.goodgamestudios.galaxy.model.components.quest.condition.ResourceSpendCondition;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyQuestPanelConditionScrollItem extends GalaxyScrollItem
   {
      
      private const ICON_WIDTH:int = 25;
      
      public function GalaxyQuestPanelConditionScrollItem(param1:MovieClip)
      {
         super(param1);
         param1.useHandCursor = param1.buttonMode = false;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:AbstractCondition = (scrollItemVO as QuestConditionScrollItemVO).condition;
         textfieldManager.saveAndSetText(this.item.txt_task_name,_loc1_.getConditionTextID(),_loc1_.getConditionTextParams());
         GoodgameMovieClip(this.item.icon_mission_task).clear();
         GoodgameMovieClip(this.item.icon_mission_task).replaceIcon(_loc1_.symbol);
         GoodgameMovieClip(this.item.icon_mission_task).scaleToFit(this.ICON_WIDTH,this.ICON_WIDTH);
         this.item.icon_holder.visible = true;
         this.item.icon_mission_task.visible = true;
         this.item.bg.gotoAndStop(1);
         if(_loc1_.isDone)
         {
            this.item.bg.gotoAndStop(2);
            this.item.icon_mission_task.visible = false;
            if(_loc1_.requiredValue >= 1)
            {
               this.item.icon_holder.gotoAndStop(2);
               textfieldManager.saveAndSetText(this.item.icon_holder.txt_amount,GenericTextIds.VALUE_PROPORTIONAL_VALUE,[_loc1_.progress,_loc1_.requiredValue]);
            }
            return;
         }
         if(_loc1_ is ResourceSendCondition || _loc1_ is ResourceProduceCondition)
         {
            this.item.icon_holder.visible = false;
         }
         if(_loc1_ is ResourceSpendCondition && !this.hideDonationButton)
         {
            this.item.icon_holder.gotoAndStop(1);
            if(_loc1_.requiredValue <= GalaxyModel.stationData.stationResource.getRessourceByType((_loc1_ as ResourceSpendCondition).ressourceType))
            {
               this.item.icon_holder.btn_donate.enableButton = true;
               this.item.icon_holder.btn_donate.toolTipText = Constants_XML_Ids.QUESTMENU_TT_DONATE;
            }
            else
            {
               this.item.icon_holder.btn_donate.enableButton = false;
               this.item.icon_holder.btn_donate.toolTipText = Constants_XML_Ids.QUESTMENU_TT_DONATE_NO_RESOURCES;
            }
            return;
         }
         if(_loc1_.requiredValue >= 1)
         {
            this.item.icon_holder.gotoAndStop(2);
            textfieldManager.saveAndSetText(this.item.icon_holder.txt_amount,GenericTextIds.VALUE_PROPORTIONAL_VALUE,[_loc1_.progress,_loc1_.requiredValue]);
            return;
         }
         this.item.icon_holder.visible = false;
      }
      
      protected function get hideDonationButton() : Boolean
      {
         return false;
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         super.onMouseClick(param1);
         if(param1.target == this.item.icon_holder.btn_donate)
         {
            this.item.icon_holder.btn_donate.enableButton = false;
         }
      }
      
      public function get item() : QuestPanelMissionTaskListItem
      {
         return disp as QuestPanelMissionTaskListItem;
      }
      
      public function hideDonateButton(param1:Boolean) : void
      {
         var _loc2_:AbstractCondition = null;
         if(param1 && this.item.icon_holder.btn_donate != null)
         {
            _loc2_ = (scrollItemVO as QuestConditionScrollItemVO).condition;
            this.item.icon_holder.gotoAndStop(2);
            textfieldManager.saveAndSetText(this.item.icon_holder.txt_amount,GenericTextIds.VALUE_PROPORTIONAL_VALUE,[_loc2_.progress,_loc2_.requiredValue]);
         }
      }
   }
}

