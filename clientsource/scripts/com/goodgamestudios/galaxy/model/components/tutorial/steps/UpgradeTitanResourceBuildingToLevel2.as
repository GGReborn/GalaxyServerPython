package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.EUPCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.FCOCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.FWOCommand;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingUpgradeDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.RingMenuBuilding;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.resource.TitanResourceBuilding;
   import com.goodgamestudios.isocore.objects.IsoObject;
   
   public class UpgradeTitanResourceBuildingToLevel2 extends AbstractTutorialStep
   {
      
      public static const BUILDING_WOD_ID:int = 10000;
      
      public static const OPEN_START:String = "OPEN_START";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public static const SELECT_TITAN:String = "SELECT_TITAN";
      
      public static const OPEN_UPGRADEDIALOG:String = "OPEN_UPGRADEDIALOG";
      
      public static const START_UPGRADE:String = "START_UPGRADE";
      
      public static const UPGRADE_COMPLETE:String = "UPGRADE_COMPLETE";
      
      public function UpgradeTitanResourceBuildingToLevel2()
      {
         super();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_START,questPanel.onTutorialOpenQuest,this.onOpenStart,false);
         setSubStep(CLOSE_START,onCloseStepStart,this.onCloseStart,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
         setSubStep(SELECT_TITAN,RingMenuBuilding.onTutorialOpen,null,true);
         setSubStep(OPEN_UPGRADEDIALOG,GalaxyBuildingUpgradeDialog.onTutorialOpen,null,false);
         setSubStep(START_UPGRADE,EUPCommand.checkTutorial,this.onUpgradeBuilding,false);
         setSubStep(UPGRADE_COMPLETE,[FWOCommand.checkTutorial,FCOCommand.checkTutorial],this.onBuildingComplete,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         showArrorOnFirstQuest();
      }
      
      private function onOpenStart() : void
      {
         layoutManager.hideDialog(GalaxyQuestDetailsDialog);
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties(this.getTutorialCopyText(),null,onCloseStepStart));
      }
      
      private function onCloseStart() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         showQuestDetail();
         (isoWorld.camera as GalaxyIsoCamera).tweenToObject(isoWorld.objectCollection.getObjectByGroupAndWodId(GalaxyWorldObjectCreator.GROUP_BUILDING,BUILDING_WOD_ID) as IsoObject);
      }
      
      override public function getTutorialCopyText(param1:int = 1) : String
      {
         return getQuestStarterText(34);
      }
      
      private function onCloseQuest() : void
      {
         var _loc1_:BasicBuilding = null;
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         initButtonsOnCloseStart();
         for each(_loc1_ in layoutManager.isoScreen.isoWorld.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING))
         {
            if(_loc1_ is TitanResourceBuilding)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(_loc1_.disp,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-100,150,TutorialArrowUseBoundsEnum.DontUse);
            }
         }
      }
      
      private function onUpgradeBuilding() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
      }
      
      private function onBuildingComplete() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         showArrorOnFirstQuest();
      }
      
      override public function get toCreateElementWodId() : int
      {
         return BUILDING_WOD_ID;
      }
   }
}

