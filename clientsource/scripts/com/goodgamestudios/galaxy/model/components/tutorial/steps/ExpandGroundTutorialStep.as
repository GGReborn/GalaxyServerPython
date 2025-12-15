package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.EBECommand;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.gskinner.motion.GTween;
   import flash.geom.Point;
   
   public class ExpandGroundTutorialStep extends AbstractTutorialStep
   {
      
      public static const OPEN_START:String = "OPEN_START";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public static const OPEN_BUILDMENU:String = "OPEN_BUILDMENU";
      
      public static const EXPAND:String = "EXPAND";
      
      public function ExpandGroundTutorialStep()
      {
         super();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_START,questPanel.onTutorialOpenQuest,this.onOpenStart,false);
         setSubStep(CLOSE_START,onCloseStepStart,this.onCloseStart,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
         setSubStep(OPEN_BUILDMENU,decoShopPanel.show,this.processDecoShop,true);
         setSubStep(EXPAND,EBECommand.checkTutorial,this.onExpand,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         this.initButtons();
         showArrorOnFirstQuest();
      }
      
      override protected function initButtons() : void
      {
         super.initButtons();
      }
      
      private function onOpenStart() : void
      {
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties(this.getTutorialCopyText(),null,onCloseStepStart));
      }
      
      override public function getTutorialCopyText(param1:int = 1) : String
      {
         return getQuestStarterText(38);
      }
      
      private function onCloseStart() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         showQuestDetail();
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
         actionPanel.panel.btn_buildmenu.enableButton = true;
         actionPanel.panel.btn_buildmenu.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_BUILDMENU;
      }
      
      private function onCloseQuest() : void
      {
         this.initButtonsOnCloseStart();
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.hidePanel(GalaxyTutorialStepStartPanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_buildmenu,TutorialArrowMirrowEnum.Use);
      }
      
      private function processDecoShop() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         var _loc1_:Point = (layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).getCenteredPosition();
         _loc1_.x -= 300;
         _loc1_.y -= 200;
         tweenMap(null,_loc1_,2);
         layoutManager.tutorialLayoutElementsManager.hide();
      }
      
      override protected function onCompleteMapTween(param1:GTween) : void
      {
         super.onCompleteMapTween(param1);
         layoutManager.tutorialLayoutElementsManager.show();
      }
      
      private function onExpand() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.switchBuildModeInUserStation(false);
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.isoScreen.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_RUN);
         this.initButtons();
         showArrorOnFirstQuest();
      }
   }
}

