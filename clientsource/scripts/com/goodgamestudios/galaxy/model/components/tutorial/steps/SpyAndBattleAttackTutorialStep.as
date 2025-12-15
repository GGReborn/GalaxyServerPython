package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.serverCommands.outerspace.JAACommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BLOBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.PLUBattleActionCommand;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.GalaxyAttackerBattleReportDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace.OuterSpaceSectorObjectInfoMenu;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleUnitLifeStatusPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleUnitSelectionPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyScoutPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.list.GalaxyBattleUnitSelectionWOListComponent;
   import com.goodgamestudios.galaxy.view.screens.GalaxyOuterSpaceSectorScreen;
   import com.goodgamestudios.galaxy.view.states.PveStationState;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import flash.geom.Point;
   
   public class SpyAndBattleAttackTutorialStep extends AbstractTutorialStep
   {
      
      public static const UNIT_WOD_ID:int = 30000;
      
      public static const OPEN_START:String = "OPEN_START";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public static const OPEN_OUTERSPACE:String = "OPEN_OUTERSPACE";
      
      public static const OPEN_RINGMENU:String = "OPEN_RINGMENU";
      
      public static const SPY:String = "SPY";
      
      public static const ATTACK:String = "ATTACK";
      
      public static const SELECT_ONE_UNIT:String = "SELECT_ONE_UNIT";
      
      public static const PLACE_ONE_UNIT:String = "PLACE_ONE_UNIT";
      
      public static const SELECT_REST_UNITS:String = "SELECT_REST_UNITS";
      
      public static const PLACE_REST_UNITS:String = "PLACE_REST_UNITS";
      
      public static const SHOW_WINMESSAGE:String = "SHOW_WINMESSAGE";
      
      public static const SHOW_BATTLELOG:String = "SHOW_BATTLELOG";
      
      public static const COMEBACK_TO_OWN_STATION:String = "COMEBACK_TO_OWN_STATION";
      
      public static const ON_CLOSE_WIN_MESSAGE:String = "ON_CLOSE_WIN_MESSAGE";
      
      public function SpyAndBattleAttackTutorialStep()
      {
         super();
         layoutManager.initPanel(GalaxyBattleUnitSelectionPanel.NAME);
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_START,questPanel.onTutorialOpenQuest,this.onOpenStart,false);
         setSubStep(CLOSE_START,onCloseStepStart,this.onCloseStart,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
         setSubStep(OPEN_OUTERSPACE,[GalaxyOuterSpaceSectorScreen.onTutorialOpen,OuterSpaceSectorObjectInfoMenu.onTutorialHide],this.processOpenMap,true);
         setSubStep(OPEN_RINGMENU,OuterSpaceSectorObjectInfoMenu.onTutorialOpen,this.onOpenRingmenu,false);
         setSubStep(SPY,PveStationState.onTutorial,this.onSpy,true);
         setSubStep(ATTACK,this.unitSelectionPanel.show,this.onAttack,true);
         setSubStep(SELECT_ONE_UNIT,this.unitSelectionPanel.onSelectOneUnitInTutorial,this.onSelectUnits,true);
         setSubStep(PLACE_ONE_UNIT,PLUBattleActionCommand.onPlaceOneUnitInTutorial,this.onPlaceOneUnit,true);
         setSubStep(SELECT_REST_UNITS,this.unitSelectionPanel.onSelectRestUnitsInTutorial,this.onSelectUnits,false);
         setSubStep(PLACE_REST_UNITS,PLUBattleActionCommand.onPlaceRestUnitsInTutorial,this.onPlaceRestUnits,false);
         setSubStep(SHOW_WINMESSAGE,BLOBattleActionCommand.onTutorialBLO,this.onBattleLog,false);
         setSubStep(SHOW_BATTLELOG,this.onCloseWinMessage,this.onShowBattleLog,false);
         setSubStep(COMEBACK_TO_OWN_STATION,JAACommand.tutorialCheck,this.onComeBack,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         showArrorOnFirstQuest();
      }
      
      private function onOpenStart() : void
      {
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(tutorialGuidePanel.guidePanel.btnLayer.btn_accept,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.Use,-20);
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties(this.getTutorialCopyText(),null,onCloseStepStart));
      }
      
      private function onCloseStart() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         showQuestDetail();
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
         actionPanel.panel.btn_outerspace.enableButton = true;
         actionPanel.panel.btn_outerspace.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_SECTORMAP;
      }
      
      override public function getTutorialCopyText(param1:int = 1) : String
      {
         return getQuestStarterText(26);
      }
      
      private function onCloseQuest() : void
      {
         this.initButtonsOnCloseStart();
         actionPanel.panel.btn_outerspace.enableButton = true;
         actionPanel.panel.btn_outerspace.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_SECTORMAP;
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_outerspace,TutorialArrowMirrowEnum.Use);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_outerspace,0.7);
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function processOpenMap() : void
      {
         actionPanel.panel.btn_outerspace.enableButton = false;
         actionPanel.panel.btn_outerspace.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onOpenRingmenu() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onSpy() : void
      {
         this.scoutPanel.panel.btn_outerspace.enableButton = false;
         this.scoutPanel.panel.btn_outerspace.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         this.scoutPanel.panel.btn_cancel.enableButton = false;
         this.scoutPanel.panel.btn_cancel.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         this.scoutPanel.panel.btn_outerspace.enableButton = this.scoutPanel.panel.btn_cancel.enableButton = this.scoutPanel.panel.btn_shop.enableButton = this.scoutPanel.panel.btn_mail.enableButton = this.scoutPanel.panel.btn_alliance.enableButton = false;
         this.scoutPanel.panel.btn_alliance.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.scoutPanel.panel.btn_attack);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(this.scoutPanel.panel.btn_attack);
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onAttack() : void
      {
         var _loc2_:BattleUnitSelectionPanelItem = null;
         if(missionConditionFinished)
         {
            return;
         }
         _missionConditionFinished = true;
         layoutManager.hidePanel(GalaxyBattleUnitLifeStatusPanel.NAME);
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         var _loc1_:Point = (layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).getCenteredPosition();
         _loc1_.x -= 300;
         _loc1_.y -= 200;
         tweenMap(null,_loc1_,2);
         var _loc3_:int = 0;
         while(_loc3_ < GalaxyBattleUnitSelectionWOListComponent.ITEMSPERPAGE)
         {
            _loc2_ = this.unitSelectionPanel.unitSelectionList.list["i" + _loc3_] as BattleUnitSelectionPanelItem;
            if(_loc2_.wodId == this.toCreateElementWodId)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(_loc2_,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,60,50,TutorialArrowUseBoundsEnum.DontUse);
               layoutManager.tutorialLayoutElementsManager.spotOnElement(_loc2_);
               return;
            }
            _loc3_++;
         }
      }
      
      override public function get toCreateElementWodId() : int
      {
         return UNIT_WOD_ID;
      }
      
      private function onSelectUnits() : void
      {
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(layoutManager.mouseLayer,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,layoutManager.mouseLayer.stage.stageWidth / 2 + 150,layoutManager.mouseLayer.stage.stageHeight / 2 + 100,TutorialArrowUseBoundsEnum.DontUse);
      }
      
      private function onPlaceOneUnit() : void
      {
         var _loc1_:BattleUnitSelectionPanelItem = null;
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         var _loc2_:int = 0;
         while(_loc2_ < GalaxyBattleUnitSelectionWOListComponent.ITEMSPERPAGE)
         {
            _loc1_ = this.unitSelectionPanel.unitSelectionList.list["i" + _loc2_] as BattleUnitSelectionPanelItem;
            if(_loc1_.wodId == this.toCreateElementWodId)
            {
               _loc1_.btn_max.enableButton = true;
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(_loc1_.btn_max,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.DontUse,5,-5,TutorialArrowUseBoundsEnum.DontUse);
               return;
            }
            _loc2_++;
         }
      }
      
      private function onPlaceRestUnits() : void
      {
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onBattleLog() : void
      {
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties(super.getTutorialCopyText(1),null,this.onCloseWinMessage));
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onCloseWinMessage() : void
      {
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         GalaxyDialogHandler.getInstance().forceShowDialog(GalaxyAttackerBattleReportDialog.NAME);
         processUserInteraction(this.onCloseWinMessage);
      }
      
      private function onShowBattleLog() : void
      {
      }
      
      private function onComeBack() : void
      {
         var _loc1_:InteractiveOuterSpaceObjectVO = GalaxyModel.outerSpaceSectorData.getOuterSpaceObjectVO(SharedConstants.TUTORIAL_PVE_BASE);
         if(_loc1_)
         {
            _loc1_.isVisibleOnMap = false;
         }
         initButtons();
         showArrorOnFirstQuest();
      }
      
      private function get unitSelectionPanel() : GalaxyBattleUnitSelectionPanel
      {
         return layoutManager.getPanel(GalaxyBattleUnitSelectionPanel.NAME) as GalaxyBattleUnitSelectionPanel;
      }
      
      private function get scoutPanel() : GalaxyScoutPanel
      {
         return layoutManager.getPanel(GalaxyScoutPanel.NAME) as GalaxyScoutPanel;
      }
   }
}

