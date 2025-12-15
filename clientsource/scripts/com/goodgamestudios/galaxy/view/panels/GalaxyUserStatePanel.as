package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.panels.management.GalaxyManagementPanel;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyUserAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyUserStatePanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyUserStatePanel";
      
      public function GalaxyUserStatePanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_USERSTATE;
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
         super.onMouseOut(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.onXpChange();
         this.panel.xp_Bar.mouseChildren = false;
         this.panel.txt_username.mouseEnabled = false;
      }
      
      override public function show() : void
      {
         super.show();
         this.onPlayerIdentityChange();
         this.enableAllButtons();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.userData.xpChangeSignal.add(this.onXpChange);
         GalaxyModel.userData.playerIdentityChangeSignal.add(this.onPlayerIdentityChange);
         GalaxyModel.battleData.battleXpChangeSignal.add(this.onBattleXpChange);
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.tutorialFinishedSignal.addOnce(this.enableAllButtons);
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.xpChangeSignal.remove(this.onXpChange);
         GalaxyModel.userData.playerIdentityChangeSignal.remove(this.onPlayerIdentityChange);
         GalaxyModel.battleData.battleXpChangeSignal.remove(this.onBattleXpChange);
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.enableAllButtons);
         super.removeEventsOnHide();
      }
      
      private function onPlayerIdentityChange() : void
      {
         if(GalaxyModel.userData.userName.length > 0)
         {
            textFieldManager.setText(this.panel.txt_username,GalaxyModel.userData.userName,false);
         }
         else
         {
            textFieldManager.saveAndSetText(this.panel.txt_username,Constants_XML_Ids.TUTORIAL_COPY_BASENAME_DEFAULT);
         }
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_SELECT_NAME_STATIONNAME_AND_FACTION)
         {
            this.panel.icon_faction.visible = false;
         }
         else
         {
            this.panel.icon_faction.visible = true;
         }
         this.panel.icon_faction.gotoAndStop(GalaxyModel.ownerData.getOwnInfoVO().factionId);
      }
      
      private function enableAllButtons() : void
      {
         if(!GalaxyModel.tutorialData.active)
         {
            this.panel.btn_management.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_MANAGEMENU;
            this.panel.btn_management.enableButton = true;
         }
      }
      
      private function onXpChange() : void
      {
         textFieldManager.setText(this.panel.txt_level,GalaxyModel.userData.userLevel.toString());
         this.panel.xp_Bar.xp_Bar_Mask.scaleX = Math.min(1,GalaxyModel.userData.xpPercentToNextLevel);
      }
      
      private function onBattleXpChange(param1:Array) : void
      {
         this.panel.xp_Bar.xp_Bar_Mask.scaleX = Math.min(1,GalaxyModel.userData.xpPercentToNextLevel);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_management:
               layoutManager.showPanel(GalaxyManagementPanel.NAME,null);
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyTooltipVO = null;
         super.onMouseOver(param1);
         if(param1.target == this.panel.xp_Bar)
         {
            _loc2_ = new GalaxyTooltipVO();
            _loc2_.advancedTooltipID = GalaxyUserAdvancedTooltip.NAME;
            _loc2_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
            _loc2_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(new Vector.<IDynamicToolTipElement>());
            this.showInfoToolTip(_loc2_,this.panel.xp_Bar);
         }
      }
      
      private function showInfoToolTip(param1:GalaxyTooltipVO, param2:DisplayObject) : void
      {
         layoutManager.tooltipManager.showAdvancedTooltip(param1,param2);
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      public function get panel() : UserStatePanel
      {
         return disp as UserStatePanel;
      }
   }
}

