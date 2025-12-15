package com.goodgamestudios.galaxy.view.screens
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SLeaveStationVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.ISectorMapIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.SpyAndBattleAttackTutorialStep;
   import com.goodgamestudios.galaxy.outerspace.map.GalaxyOuterSpaceSectorMap;
   import com.goodgamestudios.galaxy.outerspace.objects.BasicOuterSpaceObject;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace.OuterSpaceSectorObjectInfoMenu;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace.OuterSpaceSectorObjectInfoTooltip;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class GalaxyOuterSpaceSectorScreen extends GalaxyScreen
   {
      
      public static const NAME:String = "GalaxyOuterSpaceSectorScreen";
      
      private var _outerSpaceSectorMap:GalaxyOuterSpaceSectorMap;
      
      public function GalaxyOuterSpaceSectorScreen(param1:DisplayObject)
      {
         super(param1);
      }
      
      public static function onTutorialOpen() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialOpen);
      }
      
      override protected function init() : void
      {
         super.init();
         this.saveLastStationCoordinates();
         this._outerSpaceSectorMap = new GalaxyOuterSpaceSectorMap();
         this.mapContainer.addChild(this._outerSpaceSectorMap);
      }
      
      override public function show() : void
      {
         super.show();
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SLeaveStationVO());
         this.saveLastStationCoordinates();
         this.buildMap();
         this.onMoveMap(this.outerSpaceSectorMap.camera.getCenteredMapPosition());
         this.addEventObjects();
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is SpyAndBattleAttackTutorialStep)
         {
            onTutorialOpen();
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.outerSpaceSectorData.sectorMapMoveSignal.add(this.goToMapPosition);
      }
      
      override public function hide() : void
      {
         if(this.outerSpaceSectorMap)
         {
            GalaxyModel.outerSpaceSectorData.saveCameraData();
         }
         super.hide();
         this.disableMap();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.outerSpaceSectorData.sectorMapMoveSignal.remove(this.goToMapPosition);
      }
      
      override public function destroy() : void
      {
         if(this.outerSpaceSectorMap)
         {
            this.outerSpaceSectorMap.removeOuterSpaceMap();
            this.mapContainer.removeChild(this.outerSpaceSectorMap);
            this._outerSpaceSectorMap = null;
         }
         super.destroy();
      }
      
      private function addEventObjects() : void
      {
         var _loc1_:ISectorMapIngameEventProxy = null;
         var _loc2_:Object = null;
         if(GalaxyModel.ingameEventData.activ)
         {
            for each(_loc1_ in GalaxyModel.ingameEventData.getSectorMapEvents())
            {
               if(_loc1_.baseIsVisible)
               {
                  _loc2_ = {
                     "ID":_loc1_.baseID,
                     "OID":_loc1_.baseID,
                     "SN":"!Blaaa",
                     "L":_loc1_.level,
                     "SPS":0,
                     "T":1,
                     "X":GalaxyModel.stationData.stationInfo.x + 25,
                     "Y":GalaxyModel.stationData.stationInfo.y + 25
                  };
                  GalaxyModel.outerSpaceSectorData.parseStationsInfos([_loc2_],BaseType.PVE);
               }
            }
         }
      }
      
      private function saveLastStationCoordinates() : void
      {
         if(GalaxyModel.stationData.stationCoordinates)
         {
            GalaxyModel.outerSpaceSectorData.lastStationCoordinates = GalaxyModel.stationData.stationCoordinates.clone();
         }
      }
      
      public function onMoveMap(param1:Point) : void
      {
         GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.signal([Constants_Outerspace.getSectorNameByStationPosition(param1.x,param1.y),param1]);
      }
      
      private function buildMap() : void
      {
         layoutManager.mouseOnDialogSignal.add(this.onMouseOutOffMap);
         layoutManager.mouseOnPanelSignal.add(this.onMouseOutOffMap);
         this.outerSpaceSectorMap.onMoveSignal.add(this.onMoveMap);
         this.outerSpaceSectorMap.showRingMenuSignal.add(this.onShowMenu);
         this.outerSpaceSectorMap.showInfoToolTipSignal.add(this.onShowInfoToolTip);
         this.outerSpaceSectorMap.mapMapMouseClickSignal.add(this.onMapClick);
         this.outerSpaceSectorMap.startMap();
      }
      
      private function disableMap() : void
      {
         layoutManager.mouseOnDialogSignal.remove(this.onMouseOutOffMap);
         layoutManager.mouseOnPanelSignal.remove(this.onMouseOutOffMap);
         if(this.outerSpaceSectorMap)
         {
            this.outerSpaceSectorMap.onMoveSignal.remove(this.onMoveMap);
            this.outerSpaceSectorMap.showRingMenuSignal.remove(this.onShowMenu);
            this.outerSpaceSectorMap.showInfoToolTipSignal.remove(this.onShowInfoToolTip);
            this.outerSpaceSectorMap.mapMapMouseClickSignal.remove(this.onMapClick);
         }
      }
      
      private function onMouseOutOffMap() : void
      {
         if(this.outerSpaceSectorMap && this.outerSpaceSectorMap.mouse && this.outerSpaceSectorMap.mouse.mouseIsOnWorld)
         {
            this.outerSpaceSectorMap.mouse.onMouseOut();
         }
      }
      
      private function onMapClick() : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         if(this.outerSpaceSectorMap)
         {
            this.outerSpaceSectorMap.clearLines();
         }
      }
      
      private function goToMapPosition(param1:Point) : void
      {
         this.outerSpaceSectorMap.camera.centerObject(param1);
         var _loc2_:Point = Constants_Outerspace.getSectorGridPositionByStationPosition(param1.x,param1.y);
         this.outerSpaceSectorMap.centerParallaxLayer(_loc2_);
      }
      
      private function onShowMenu(param1:Array) : void
      {
         var _loc2_:BasicOuterSpaceObject = param1.shift();
         layoutManager.ingameUIComponentManager.showIngameUIComponent(OuterSpaceSectorObjectInfoMenu.NAME,_loc2_);
      }
      
      private function onShowInfoToolTip(param1:Array) : void
      {
         var _loc3_:IIngameUICapable = null;
         var _loc2_:Boolean = Boolean(param1.shift());
         if(_loc2_)
         {
            _loc3_ = param1.shift();
            layoutManager.ingameUIComponentManager.showIngameUIComponent(OuterSpaceSectorObjectInfoTooltip.NAME,_loc3_);
         }
         else
         {
            layoutManager.ingameUIComponentManager.hideIngameUIComponent(OuterSpaceSectorObjectInfoTooltip.NAME);
         }
      }
      
      public function get outerSpaceSectorMap() : GalaxyOuterSpaceSectorMap
      {
         return this._outerSpaceSectorMap as GalaxyOuterSpaceSectorMap;
      }
      
      protected function get mapContainer() : Sprite
      {
         return disp as Sprite;
      }
   }
}

