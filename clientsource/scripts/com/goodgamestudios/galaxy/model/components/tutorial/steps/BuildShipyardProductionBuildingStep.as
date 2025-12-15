package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.EBUCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.FWOCommand;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.levelup.GalaxyLevelUpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.panels.deco.list.GalaxyDecoShopWOListComponent;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.objects.tutorialmarker.BasicTutorialmarker;
   import com.goodgamestudios.galaxy.world.vo.tutorialmarker.BasicTutorialmarkerVO;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BuildShipyardProductionBuildingStep extends AbstractTutorialStep
   {
      
      public static const BUILDING_WOD_ID:int = 16000;
      
      public static const CLOSE_LEVEL_UP:String = "CLOSE_LEVEL_UP";
      
      public static const OPEN_START:String = "OPEN_START";
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const CLOSE_QUEST:String = "CLOSE_QUEST";
      
      public static const OPEN_BUILDMENU:String = "OPEN_BUILDMENU";
      
      public static const SELECT_BUILDING:String = "SELECT_BUILDING";
      
      public static const PLACE_BUILDING:String = "PLACE_BUILDING";
      
      public static const BUILDING_COMPLETE:String = "BUILDING_COMPLETE";
      
      private var markerRect:Rectangle = new Rectangle(206,217,4,4);
      
      private var _tutorialMarkerVE:BasicTutorialmarker;
      
      public function BuildShipyardProductionBuildingStep()
      {
         super();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(CLOSE_LEVEL_UP,GalaxyLevelUpDialog.onTutorialHide,this.onCloseLevelUp,false);
         setSubStep(OPEN_START,questPanel.onTutorialOpenQuest,this.onOpenStart,false);
         setSubStep(CLOSE_START,onCloseStepStart,this.onCloseStart,false);
         setSubStep(CLOSE_QUEST,GalaxyQuestDetailsDialog.onTutorialHide,this.onCloseQuest,false);
         setSubStep(OPEN_BUILDMENU,decoShopPanel.show,this.processDecoShop,true);
         setSubStep(SELECT_BUILDING,decoShopPanel.addDragItem,this.onDragBuilding,false);
         setSubStep(PLACE_BUILDING,EBUCommand.checkTutorial,this.onPlaceBuilding,false);
         setSubStep(BUILDING_COMPLETE,FWOCommand.checkTutorial,this.onBuildingComplete,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         if(!GalaxyDialogHandler.getInstance().isDialogRegistered(GalaxyLevelUpDialog.NAME) && (!layoutManager.getDialog(GalaxyLevelUpDialog) || layoutManager.getDialog(GalaxyLevelUpDialog) && !layoutManager.getDialog(GalaxyLevelUpDialog).isVisible()))
         {
            showArrorOnFirstQuest();
         }
      }
      
      private function onCloseLevelUp() : void
      {
         showArrorOnFirstQuest();
      }
      
      private function onOpenStart() : void
      {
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
         actionPanel.panel.btn_buildmenu.enableButton = true;
         actionPanel.panel.btn_buildmenu.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_BUILDMENU;
      }
      
      override public function getTutorialCopyText(param1:int = 1) : String
      {
         return getQuestStarterText(22);
      }
      
      private function onCloseQuest() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         if(layoutManager.isMyStationViewMode)
         {
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_buildmenu,TutorialArrowMirrowEnum.Use);
            this.initButtonsOnCloseStart();
            return;
         }
         processUserInteraction(decoShopPanel.show);
      }
      
      private function processDecoShop() : void
      {
         var _loc1_:DecoShopPanelItem = null;
         decoShopPanel.changeCategory(Constants_Basic.BUILDING_CATEGORY_MILITARY);
         (isoWorld.camera as GalaxyIsoCamera).tweenToIsoPos(new Point(this.markerRect.x,this.markerRect.y));
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         this.onRemoveTutorialMarker();
         var _loc2_:int = 0;
         while(_loc2_ < GalaxyDecoShopWOListComponent.ITEMSPERPAGE)
         {
            _loc1_ = decoShopPanel.shopList.list["i" + _loc2_] as DecoShopPanelItem;
            if(_loc1_.wodId == this.toCreateElementWodId)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(_loc1_,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-45,20,TutorialArrowUseBoundsEnum.DontUse);
               return;
            }
            _loc2_++;
         }
      }
      
      override public function get toCreateElementWodId() : int
      {
         return BUILDING_WOD_ID;
      }
      
      private function onDragBuilding() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         this.onRemoveTutorialMarker();
         var _loc1_:BasicTutorialmarkerVO = new BasicTutorialmarkerVO();
         var _loc2_:Object = new Object();
         _loc2_.X = this.markerRect.x;
         _loc2_.Y = this.markerRect.y;
         _loc2_.W = this.markerRect.width;
         _loc2_.H = this.markerRect.height;
         _loc1_.loadFromParamObject(_loc2_);
         this._tutorialMarkerVE = layoutManager.isoScreen.isoWorld.addLevelElement(_loc1_) as BasicTutorialmarker;
         this._tutorialMarkerVE.show();
      }
      
      private function onPlaceBuilding() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         _missionConditionFinished = true;
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.switchBuildModeInUserStation(false);
         super.initButtonsOnCloseStart();
         this.onRemoveTutorialMarker();
      }
      
      private function onRemoveTutorialMarker() : void
      {
         if(this._tutorialMarkerVE)
         {
            layoutManager.isoScreen.isoWorld.removeVisualElement(this._tutorialMarkerVE);
            this._tutorialMarkerVE = null;
         }
      }
      
      override public function validateUserAction(param1:Object) : Boolean
      {
         var _loc2_:int = int(param1.X);
         var _loc3_:int = int(param1.Y);
         var _loc4_:Rectangle = new Rectangle(_loc2_ + 1,_loc3_,4,4);
         var _loc5_:IsoObject = layoutManager.isoScreen.isoWorld.objectCollection.getObjectsByGroup("Tutorialmarker")[0];
         if(Boolean(this._tutorialMarkerVE) && this.markerRect.equals(_loc4_))
         {
            _loc5_.hide();
            return true;
         }
         if(Boolean(_loc5_) && _loc5_.isHidden)
         {
            _loc5_.show();
         }
         return false;
      }
      
      private function onBuildingComplete() : void
      {
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         showArrorOnFirstQuest();
      }
      
      override public function destroy() : void
      {
         this.onRemoveTutorialMarker();
         super.destroy();
      }
   }
}

