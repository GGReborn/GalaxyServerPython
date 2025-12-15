package com.goodgamestudios.galaxy.view.panels.quest
{
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.quest.QuestScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyAdvancedQuestToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyAdvancedQuestToolTipProperties;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   
   public class GalaxyQuestPanelScrollItem extends GalaxyScrollItem
   {
      
      private const NEW_MISSION:int = 1;
      
      private const MISSION_IN_PROGRESS:int = 2;
      
      private const MISSION_DONE:int = 3;
      
      private const ARROW_BG_MIN_WIDTH:Number = 110.2;
      
      private const DIST_TO_ENDPART:Number = 4;
      
      private const TEXTFIELD_MIN_X_POS:Number = 10.4;
      
      private var hasProgressArrow:Boolean;
      
      public function GalaxyQuestPanelScrollItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function customFillItem() : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc1_:QuestScrollItemVO = scrollItemVO as QuestScrollItemVO;
         _loc2_ = _loc1_.questProxy;
         this.item.arrow.mouseEnabled = false;
         this.item.arrow.mouseChildren = false;
         this.hasProgressArrow = false;
         this.setIcons(_loc2_);
         this.setBtnBackGround(_loc2_);
         this.setArrowIcon(_loc2_);
         GalaxyModel.questData.newConditionDoneSignal.add(this.onProgressedQuest);
      }
      
      private function setBtnBackGround(param1:IQuestProxy) : void
      {
         var _loc2_:Class = null;
         if(!param1.isActivated)
         {
            _loc2_ = Btn_Orange_Quest;
         }
         else if(param1.isDone)
         {
            _loc2_ = Btn_Green_Quest;
         }
         else
         {
            _loc2_ = Btn_Blue_Quest;
         }
         GoodgameMovieClip(this.item.bg_holder).clear();
         GoodgameMovieClip(this.item.bg_holder).replaceIcon(_loc2_);
         this.item.icon_quest_type.mouseEnabled = false;
         this.item.icon_quest_type.mouseChildren = false;
         this.item.bg_holder.addEventListener(MouseEvent.ROLL_OVER,this.onBtnRollOver);
         this.item.bg_holder.addEventListener(MouseEvent.ROLL_OUT,this.onBtnRollOut);
      }
      
      private function setIcons(param1:IQuestProxy) : void
      {
         GoodgameMovieClip(this.item.icon_quest_type).clear();
         GoodgameMovieClip(this.item.npcHolder).clear();
         GoodgameMovieClip(this.item.icon_quest_condition).clear();
         if(!param1.isActivated)
         {
            this.setInactiveQuestIcons(param1);
         }
         else
         {
            this.setActiveQuestIcons(param1);
         }
      }
      
      private function setActiveQuestIcons(param1:IQuestProxy) : void
      {
         var _loc2_:Class = null;
         WodPicHelper.addWodPicWithClassName(param1.npcClassNames()[param1.npcClassNames().length - 1] + "_Preview",this.item.npcHolder,0,0,0.5,true);
         this.item.npcHolder.mouseEnabled = false;
         this.item.npcHolder.mouseChildren = false;
         var _loc3_:AbstractCondition = param1.conditions[0];
         _loc2_ = _loc3_.symbol;
         GoodgameMovieClip(this.item.icon_quest_condition).replaceIcon(_loc2_);
         this.item.icon_quest_condition.mouseEnabled = false;
         this.item.icon_quest_condition.mouseChildren = false;
      }
      
      private function setInactiveQuestIcons(param1:IQuestProxy) : void
      {
         if(param1.questType == Constants_Quest.MISSIONTYPE_STORY || param1.questType == Constants_Quest.MISSIONTYPE_STARTER)
         {
            GoodgameMovieClip(this.item.icon_quest_type).replaceIcon(Icon_Story_Quest);
         }
         else
         {
            GoodgameMovieClip(this.item.icon_quest_type).replaceIcon(Icon_Standard_Quest);
         }
      }
      
      private function setArrow(param1:int) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:Number = NaN;
         this.hasProgressArrow = false;
         this.item.arrow.visible = false;
         GoodgameMovieClip(this.item.arrow.bg_holder).clear();
         var _loc5_:MovieClip = this.item.arrow.bg_holder as MovieClip;
         _loc5_.graphics.clear();
         this.item.arrow.gotoAndStop(1);
         this.item.arrow.visible = true;
         this.item.arrow.txt_status.autoSize = TextFieldAutoSize.CENTER;
         switch(param1)
         {
            case this.NEW_MISSION:
               textfieldManager.saveAndSetText(this.item.arrow.txt_status,Constants_XML_Ids.QUESTMENU_ARROW_NEW);
               _loc3_ = 15253827;
               _loc2_ = 16352033;
               break;
            case this.MISSION_IN_PROGRESS:
               this.hasProgressArrow = true;
               textfieldManager.saveAndSetText(this.item.arrow.txt_status,Constants_XML_Ids.QUESTMENU_ARROW_PROGRESS);
               _loc3_ = 294047;
               _loc2_ = 7071225;
               break;
            case this.MISSION_DONE:
               textfieldManager.saveAndSetText(this.item.arrow.txt_status,Constants_XML_Ids.QUESTMENU_ARROW_DONE);
               _loc3_ = 4966171;
               _loc2_ = 9367458;
         }
         if(this.item.arrow.txt_status.x < this.TEXTFIELD_MIN_X_POS)
         {
            this.item.arrow.txt_status.x = this.TEXTFIELD_MIN_X_POS;
         }
         this.item.arrow.gotoAndPlay(1);
         _loc4_ = Math.max(this.item.arrow.txt_status.textWidth + 7,this.ARROW_BG_MIN_WIDTH);
         _loc5_.graphics.beginFill(_loc3_,0.65);
         _loc5_.graphics.drawRoundRect(0,0,_loc4_,22,3,3);
         this.item.arrow.filters = [new GlowFilter(_loc2_,1,6,6)];
         this.item.arrow.end_part.x = _loc5_.width + _loc5_.x + this.DIST_TO_ENDPART;
      }
      
      private function setArrowIcon(param1:IQuestProxy) : void
      {
         this.item.arrow.visible = false;
         if(!param1.isActivated)
         {
            this.setArrow(this.NEW_MISSION);
         }
         else if(param1.isDone)
         {
            this.setArrow(this.MISSION_DONE);
         }
      }
      
      override protected function onActiveStateChange() : void
      {
         this.item.gotoAndStop(_isActive ? 3 : 1);
      }
      
      public function get item() : QuestPanelOverviewListItem
      {
         return disp as QuestPanelOverviewListItem;
      }
      
      private function onBtnRollOut(param1:MouseEvent) : void
      {
         this.removeToolTip();
      }
      
      private function onBtnRollOver(param1:MouseEvent) : void
      {
         this.showToolTip();
         if(this.hasProgressArrow)
         {
            this.item.arrow.visible = false;
            this.hasProgressArrow = false;
         }
      }
      
      private function showToolTip() : void
      {
         var _loc4_:GalaxyAdvancedQuestToolTipProperties = null;
         var _loc5_:Vector.<IDynamicToolTipElement> = null;
         var _loc1_:QuestScrollItemVO = scrollItemVO as QuestScrollItemVO;
         var _loc2_:IQuestProxy = _loc1_.questProxy;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         if(_loc2_.isActivated)
         {
            _loc4_ = new GalaxyAdvancedQuestToolTipProperties(_loc2_);
            _loc3_.advancedTooltipProperties = _loc4_;
            _loc3_.advancedTooltipID = GalaxyAdvancedQuestToolTip.NAME;
            _loc3_.staticOffset = new Point(this.item.bg_holder.width + 4,-68.5 + this.item.bg_holder.height / 2);
            layoutManager.tooltipManager.showAdvancedTooltip(_loc3_,this.item);
         }
         else if(GalaxyModel.languageData.getTextById(_loc2_.questTextStrategy.titleText).length > 0)
         {
            _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
            _loc5_ = new Vector.<IDynamicToolTipElement>();
            _loc5_.push(new DynamicToolTipElementHeader(_loc2_.questTextStrategy.titleText));
            _loc3_.staticOffset = new Point(this.item.bg_holder.width + 4,-68.5 + this.item.bg_holder.height + this.item.bg_holder.height / 2);
            _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
            layoutManager.tooltipManager.showAdvancedTooltip(_loc3_,this.item);
         }
      }
      
      override public function reset() : void
      {
         super.reset();
         this.removeToolTip();
         GalaxyModel.questData.newConditionDoneSignal.remove(this.onProgressedQuest);
         this.item.bg_holder.removeEventListener(MouseEvent.ROLL_OVER,this.onBtnRollOver);
         this.item.bg_holder.removeEventListener(MouseEvent.ROLL_OUT,this.onBtnRollOut);
      }
      
      private function onProgressedQuest(param1:int) : void
      {
         var _loc2_:QuestScrollItemVO = scrollItemVO as QuestScrollItemVO;
         var _loc3_:IQuestProxy = _loc2_.questProxy;
         if(_loc3_.wodId == param1)
         {
            this.setArrow(this.MISSION_IN_PROGRESS);
         }
      }
      
      override public function remove() : void
      {
         super.remove();
         GalaxyModel.questData.newConditionDoneSignal.remove(this.onProgressedQuest);
         this.item.bg_holder.removeEventListener(MouseEvent.ROLL_OVER,this.onBtnRollOver);
         this.item.bg_holder.removeEventListener(MouseEvent.ROLL_OUT,this.onBtnRollOut);
      }
      
      private function removeToolTip() : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
   }
}

