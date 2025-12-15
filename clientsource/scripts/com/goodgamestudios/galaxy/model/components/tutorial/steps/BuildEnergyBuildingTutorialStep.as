package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.EBUCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.FWOCommand;
   import com.goodgamestudios.galaxy.view.panels.deco.list.GalaxyDecoShopWOListComponent;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.galaxy.world.objects.tutorialmarker.BasicTutorialmarker;
   import com.goodgamestudios.galaxy.world.vo.tutorialmarker.BasicTutorialmarkerVO;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BuildEnergyBuildingTutorialStep extends AbstractTutorialStep
   {
      
      public static const BUILDING_WOD_ID:int = 10030;
      
      public static const OPEN_BUILDMENU:String = "OPEN_BUILDMENU";
      
      public static const SELECT_BUILDING:String = "SELECT_BUILDING";
      
      public static const PLACE_BUILDING:String = "PLACE_BUILDING";
      
      public static const BUILDING_COMPLETE:String = "BUILDING_COMPLETE";
      
      private var markerRect:Rectangle = new Rectangle(201,204,4,4);
      
      private var _tutorialMarkerVE:BasicTutorialmarker;
      
      public function BuildEnergyBuildingTutorialStep()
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
         setSubStep(OPEN_BUILDMENU,decoShopPanel.show,this.processDecoShop,true);
         setSubStep(SELECT_BUILDING,decoShopPanel.addDragItem,this.onDragBuilding,false);
         setSubStep(PLACE_BUILDING,EBUCommand.checkTutorial,this.onPlaceBuilding,false);
         setSubStep(BUILDING_COMPLETE,FWOCommand.checkTutorial,this.onBuildingComplete,false);
      }
      
      override public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         return super.setTipCharacter(param1);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         this.initButtonsOnCloseStart();
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_buildmenu);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_buildmenu);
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
         layoutManager.tutorialLayoutElementsManager.spotOnElement(this._tutorialMarkerVE.disp,1.8,0,-10);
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
         showArrorOnFirstQuest();
         showHighliteOnFirstQuest();
      }
      
      override public function destroy() : void
      {
         this.onRemoveTutorialMarker();
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         super.destroy();
      }
   }
}

