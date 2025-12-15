package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.EBUCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.FWOCommand;
   import com.goodgamestudios.galaxy.view.panels.deco.list.GalaxyDecoShopWOListComponent;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.objects.tutorialmarker.BasicTutorialmarker;
   import com.goodgamestudios.galaxy.world.vo.tutorialmarker.BasicTutorialmarkerVO;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BuildPopulationBuildingTutorialStep extends AbstractTutorialStep
   {
      
      public static const BUILDING_WOD_ID:int = 11000;
      
      public static const CLOSE_STEPSTART:String = "CLOSE_STEPSTART";
      
      public static const OPEN_BUILDMENU:String = "OPEN_BUILDMENU";
      
      public static const SELECT_BUILDING:String = "SELECT_BUILDING";
      
      public static const PLACE_BUILDING:String = "PLACE_BUILDING";
      
      public static const BUILDING_COMPLETE:String = "BUILDING_COMPLETE";
      
      private var markerRect:Rectangle = new Rectangle(201,213,2,2);
      
      private var _tutorialMarkerVE:BasicTutorialmarker;
      
      public function BuildPopulationBuildingTutorialStep()
      {
         super();
      }
      
      override public function init() : void
      {
         super.init();
         startThisStep();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(CLOSE_STEPSTART,this.onCloseStart,null,false);
         setSubStep(OPEN_BUILDMENU,decoShopPanel.show,this.processDecoShop,true);
         setSubStep(SELECT_BUILDING,decoShopPanel.addDragItem,this.onDragBuilding,true);
         setSubStep(PLACE_BUILDING,EBUCommand.checkTutorial,this.onPlaceBuilding,false);
         setSubStep(BUILDING_COMPLETE,FWOCommand.checkTutorial,this.onBuildingComplete,false);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         layoutManager.state = Constants_LayoutStates.STATE_USER_STATION;
         initButtons();
         layoutManager.showPanel(GalaxyTutorialStepStartPanel.NAME,new GalaxyTutorialStepStartPanelProperties("1_1" + Constants_XML_Ids.TUTORIAL_COPY,"3" + Constants_XML_Ids.QUEST_TITLE,this.onCloseStart));
      }
      
      override public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         return super.setTipCharacter(param1);
      }
      
      protected function onCloseStart() : void
      {
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_buildmenu,TutorialArrowMirrowEnum.Use);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_buildmenu);
         this.initButtonsOnCloseStart();
         setDoneSubStep(1);
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
         actionPanel.panel.btn_buildmenu.enableButton = true;
         actionPanel.panel.btn_buildmenu.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_BUILDMENU;
      }
      
      private function processDecoShop() : void
      {
         var _loc1_:DecoShopPanelItem = null;
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         (isoWorld.camera as GalaxyIsoCamera).tweenToIsoPos(new Point(this.markerRect.x,this.markerRect.y));
         this.onRemoveTutorialMarker();
         var _loc2_:int = 0;
         while(_loc2_ < GalaxyDecoShopWOListComponent.ITEMSPERPAGE)
         {
            _loc1_ = decoShopPanel.shopList.list["i" + _loc2_] as DecoShopPanelItem;
            if(_loc1_.wodId == this.toCreateElementWodId)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(_loc1_,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-45,20,TutorialArrowUseBoundsEnum.DontUse);
               layoutManager.tutorialLayoutElementsManager.spotOnElement(_loc1_,1);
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
         layoutManager.tutorialLayoutElementsManager.spotOnElement(this._tutorialMarkerVE.disp,1.8,0,-10);
      }
      
      private function onPlaceBuilding() : void
      {
         layoutManager.hidePanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         layoutManager.switchBuildModeInUserStation(false);
         questPanel.hide();
         super.initButtonsOnCloseStart();
         this.onRemoveTutorialMarker();
      }
      
      private function onBuildingComplete() : void
      {
         questPanel.hide();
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
         var _loc4_:Rectangle = new Rectangle(_loc2_ + 1,_loc3_,2,2);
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
      
      override public function destroy() : void
      {
         this.onRemoveTutorialMarker();
         super.destroy();
      }
   }
}

