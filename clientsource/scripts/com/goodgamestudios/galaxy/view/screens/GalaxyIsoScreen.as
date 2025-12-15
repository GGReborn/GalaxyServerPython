package com.goodgamestudios.galaxy.view.screens
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.commandVO.battle.C2SBattleUseWeaponVO;
   import com.goodgamestudios.galaxy.controller.commandVO.battle.C2SPlaceUnitsVO;
   import com.goodgamestudios.galaxy.controller.commandVO.constructionlist.C2SUnlockConstructionSlotVO;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryPlaceDeco;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SBuyExpansionVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SBuyObjectVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SMoveObjectVO;
   import com.goodgamestudios.galaxy.controller.serverCommands.station.EBUCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyBuySlotDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyToManyBuildingsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesWithVEDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBuySlotDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumWithVEDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.RingMenuBuilding;
   import com.goodgamestudios.galaxy.view.panels.deco.GalaxyDecoShopPanel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoMouse;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.states.CompleteBuildingState;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.galaxy.world.vo.tube.BasicTubeVO;
   import com.goodgamestudios.isocore.IIsoWorld;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.isocore.objects.FloorObject;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyIsoScreen extends GalaxyScreen
   {
      
      public static const NAME:String = "GalaxyIsoScreen";
      
      private var _isoWorld:IIsoWorld;
      
      protected var bg:Sprite;
      
      private var tempBuildVO:GalaxyWorldObjectVO;
      
      public function GalaxyIsoScreen(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         if(isVisible())
         {
            this.destroyIsoWorld();
         }
         this.buildIsoWorld();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         this.destroyIsoWorld();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         this.destroyIsoWorld();
      }
      
      override protected function init() : void
      {
         super.init();
         this.initBackground();
      }
      
      protected function initBackground() : void
      {
         this.bg = new Sprite();
         this.bg.graphics.beginFill(Constants_Basic.SPACECOLOR);
         this.bg.graphics.drawRect(0,0,1,1);
         this.bg.graphics.endFill();
         (disp as Sprite).addChildAt(this.bg,0);
      }
      
      override protected function onResize(param1:Event) : void
      {
         super.onResize(param1);
         if(!this.bg || !this.bg.stage)
         {
            return;
         }
         this.bg.width = this.bg.stage.stageWidth / disp.scaleX;
         this.bg.height = this.bg.stage.stageHeight / disp.scaleY;
         this.bg.x = -disp.x / disp.scaleX;
         this.bg.y = -disp.y / disp.scaleY;
      }
      
      private function buildIsoWorld() : void
      {
         this._isoWorld = new GalaxyIsoWorld();
         layoutManager.mouseOnPanelSignal.add(this.onMouseOutOfIsoworld);
         layoutManager.mouseOnDialogSignal.add(this.onMouseOutOfIsoworld);
         layoutManager.zoomSignal.add(this.onZoom);
         GalaxyModel.stationData.isoWorldDataBuildingGroundChanged.add(this.onBuildinggroundChanged);
         GalaxyModel.stationData.isoWorldDataRemoveObject.add(this.onRemoveObject);
         GalaxyModel.stationData.isoWorldRemoveObjectFromMouseSignal.add(this.onRemoveObjectFromMousewhenDeleted);
         GalaxyModel.stationData.isoWorldDataAddObject.add(this.onAddObject);
         GalaxyModel.stationData.stationDataUpdateSignal.add(this.onStationUpdated);
         GalaxyModel.ingameEventData.eventStartedSignal.add(this.onEventStarted);
         GalaxyModel.battleData.battleStartSignal.addOnce(this.onBattleStart);
         this.isoWorld.isoWorldMouseUpSignal.add(this.onIsoWorldMouseUp);
         this.isoWorld.isoWorldClickSignal.add(this.onIsoWorldClick);
         this.isoWorld.isoBuyExpansionSignal.add(this.onRequestBuyExpansion);
         this.isoWorld.isoWorldPlaceUnitsSignal.add(this.onIsoWorldPlaceUnits);
         this.isoWorld.isoWorldUseWeaponSignal.add(this.onIsoWorldUseWeapon);
         this.isoWorld.showMenuSignal.add(this.onShowMenu);
         this.isoWorld.hideMenuSignal.add(this.onHideMenu);
         this.isoWorld.infoToolTipSignal.add(this.onShowInfoToolTip);
         this.isoWorld.isoObjectMouseOverSignal.add(this.onIsoObjectMouseOver);
         this.isoWorld.isoObjectMouseOutSignale.add(this.onIsoObjectMouseOut);
         this.isoWorld.isoObjectStopDragSignal.add(this.onRequestMoveObject);
         this.isoWorld.isoObjectRotateSignal.add(this.onRequestMoveObject);
         this.isoWorld.isoObjectNewObjectOnMapSignal.add(this.onNewObjectIsOnMap);
         this.isoWorld.isoObjectBuyObjectSignal.add(this.onRequestBuyObject);
         this.worldContainer.addChild(this.isoWorld);
         this.isoWorld.buildWorldFromLevelVO(GalaxyModel.stationData.worldVO);
      }
      
      override protected function anChangeLayoutState(param1:int) : void
      {
         if(this.isoWorld)
         {
            if(layoutManager.isMyStationViewMode)
            {
               this.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_RUN);
            }
            else if(layoutManager.isMyStationBuildMode)
            {
               this.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_DECOMODE);
            }
         }
      }
      
      private function destroyIsoWorld() : void
      {
         layoutManager.mouseOnPanelSignal.remove(this.onMouseOutOfIsoworld);
         layoutManager.mouseOnDialogSignal.remove(this.onMouseOutOfIsoworld);
         layoutManager.zoomSignal.remove(this.onZoom);
         GalaxyModel.stationData.isoWorldDataBuildingGroundChanged.remove(this.onBuildinggroundChanged);
         GalaxyModel.stationData.isoWorldDataRemoveObject.remove(this.onRemoveObject);
         GalaxyModel.stationData.isoWorldRemoveObjectFromMouseSignal.remove(this.onRemoveObjectFromMousewhenDeleted);
         GalaxyModel.stationData.isoWorldDataAddObject.remove(this.onAddObject);
         GalaxyModel.stationData.stationDataUpdateSignal.remove(this.onStationUpdated);
         GalaxyModel.ingameEventData.eventStartedSignal.remove(this.onEventStarted);
         GalaxyModel.battleData.battleStartSignal.remove(this.onBattleStart);
         GalaxyModel.battleData.destroy();
         if(!this.isoWorld)
         {
            return;
         }
         this.isoWorld.isoWorldMouseUpSignal.remove(this.onIsoWorldMouseUp);
         this.isoWorld.isoWorldClickSignal.remove(this.onIsoWorldClick);
         this.isoWorld.isoBuyExpansionSignal.remove(this.onRequestBuyExpansion);
         this.isoWorld.isoWorldPlaceUnitsSignal.remove(this.onIsoWorldPlaceUnits);
         this.isoWorld.isoWorldUseWeaponSignal.remove(this.onIsoWorldUseWeapon);
         this.isoWorld.showMenuSignal.remove(this.onShowMenu);
         this.isoWorld.hideMenuSignal.remove(this.onHideMenu);
         this.isoWorld.infoToolTipSignal.remove(this.onShowInfoToolTip);
         this.isoWorld.isoObjectMouseOverSignal.remove(this.onIsoObjectMouseOver);
         this.isoWorld.isoObjectMouseOutSignale.remove(this.onIsoObjectMouseOut);
         this.isoWorld.isoObjectStopDragSignal.remove(this.onRequestMoveObject);
         this.isoWorld.isoObjectRotateSignal.remove(this.onRequestMoveObject);
         this.isoWorld.isoObjectNewObjectOnMapSignal.remove(this.onNewObjectIsOnMap);
         this.isoWorld.isoObjectBuyObjectSignal.remove(this.onRequestBuyObject);
         this.isoWorld.destroyWorld();
         if(this.worldContainer.contains(this.isoWorld))
         {
            this.worldContainer.removeChild(this.isoWorld);
         }
         removeBackground(this.worldContainer);
         this._isoWorld = null;
      }
      
      private function onZoom(param1:String) : void
      {
         switch(param1)
         {
            case GalaxyLayoutManager.ZOOM_IN:
               this._isoWorld.camera.stepZoomIn();
               break;
            case GalaxyLayoutManager.ZOOM_OUT:
               this._isoWorld.camera.stepZoomOut();
         }
      }
      
      private function onIsoWorldClick() : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      private function onIsoWorldPlaceUnits(param1:Point) : void
      {
         var _loc2_:Array = GalaxyModel.battleData.getSelectedPlacedUnits(param1);
         if(_loc2_.length == 0)
         {
            return;
         }
         var _loc3_:Object = {"UL":_loc2_};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SPlaceUnitsVO(_loc3_.UL));
      }
      
      private function onIsoWorldUseWeapon(param1:Point) : void
      {
         if(!GalaxyModel.battleData.hasDistanceWeaponSelected)
         {
            return;
         }
         var _loc2_:int = GalaxyModel.battleData.selectedDistanceWeapon;
         var _loc3_:Object = {
            "WID":_loc2_,
            "X":param1.x,
            "Y":param1.y
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBattleUseWeaponVO(_loc3_));
      }
      
      private function onBattleStart() : void
      {
      }
      
      private function onIsoWorldMouseUp() : void
      {
         this.isoWorld.setBuildingTransparencyToFalse();
      }
      
      private function onIsoObjectMouseOver(param1:IsoObject) : void
      {
         if(!this.isoWorld.mouse.isWorldDragging)
         {
            if(layoutManager.isMyStationViewMode || layoutManager.isMyStationBuildMode)
            {
               param1.disp.useHandCursor = param1.disp.buttonMode = true;
            }
         }
      }
      
      private function onIsoObjectMouseOut(param1:IsoObject) : void
      {
         if(!this.isoWorld.mouse.isWorldDragging)
         {
            if(layoutManager.isMyStationViewMode || layoutManager.isMyStationBuildMode)
            {
               param1.disp.useHandCursor = param1.disp.buttonMode = false;
            }
         }
      }
      
      private function onShowMenu(param1:BasicBuilding) : void
      {
         if(GalaxyModel.battleData.attackerData.battleInStation)
         {
            return;
         }
         if(!layoutManager.isConflictedPanelVisibleAndBlocksRingMenu && (layoutManager.isMyStationBuildMode || layoutManager.isMyStationViewMode))
         {
            param1.hasRingMenu = true;
            layoutManager.ingameUIComponentManager.showIngameUIComponent(RingMenuBuilding.NAME,param1);
         }
      }
      
      private function onHideMenu(param1:BasicBuilding) : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      private function onShowInfoToolTip(param1:Array) : void
      {
         var _loc4_:BuildingStringComponent = null;
         var _loc2_:Boolean = Boolean(param1.shift());
         var _loc3_:BasicBuilding = param1.shift() as BasicBuilding;
         if(_loc3_ == null)
         {
            layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         }
         else
         {
            _loc4_ = _loc3_.buildingVO.getComponent(StringComponent.TYPE) as BuildingStringComponent;
            if(_loc2_)
            {
               layoutManager.ingameUIComponentManager.showIngameUIComponent(_loc4_.getInfoToolTipName,_loc3_,true);
            }
            else
            {
               layoutManager.ingameUIComponentManager.hideIngameUIComponent(_loc4_.getInfoToolTipName);
            }
         }
      }
      
      private function onMouseOutOfIsoworld() : void
      {
         (this.isoWorld.mouse as GalaxyIsoMouse).resetMouseInteractions();
      }
      
      private function onStationUpdated() : void
      {
         this.isoWorld.updateBuildingTubes();
         this.isoWorld.zSortWorld();
      }
      
      private function onEventStarted(param1:int) : void
      {
         this.isoWorld.addEventObjects();
      }
      
      private function onAddObject(param1:VisualVO) : void
      {
         var _loc2_:BasicBuilding = null;
         _loc2_ = this.isoWorld.addLevelElement(param1) as BasicBuilding;
         if(Boolean(_loc2_) && _loc2_.state is CompleteBuildingState)
         {
            _loc2_.showFinishFrameWork();
         }
         layoutManager.showBuildingInfo.signal(param1);
         this.isoWorld.mouse.objectUnderMouse = null;
      }
      
      private function onRemoveObjectFromMousewhenDeleted(param1:VisualVO) : void
      {
         var _loc3_:BasicBuilding = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         if(Boolean(this.isoWorld.mouse.iDragObject) && Boolean(param1))
         {
            _loc3_ = this.isoWorld.mouse.iDragObject as BasicBuilding;
            _loc4_ = _loc3_.getVisualVO() as GalaxyWorldObjectVO;
            if(_loc4_ == param1)
            {
               this.isoWorld.mouse.removeIDragObject();
            }
         }
         var _loc2_:GalaxyInteractiveFloorObject = this.isoWorld.getConcreteClassForVO(param1);
         if(_loc2_)
         {
            _loc2_.disableEvents();
         }
      }
      
      private function onRemoveObject(param1:int) : void
      {
         this.isoWorld.removeObjectByID(param1);
         this.isoWorld.map.updateCollisionMap();
      }
      
      private function onBuildinggroundChanged() : void
      {
         this.isoWorld.updateBuilddingground();
      }
      
      private function onNewObjectIsOnMap(param1:IsoObject) : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      private function onRequestMoveObject(param1:IsoObject) : void
      {
         var _loc4_:Object = null;
         if(param1.objectID == int.MIN_VALUE)
         {
            return;
         }
         if(!(param1 as FloorObject).draggedAtLeastOneTile)
         {
            return;
         }
         var _loc2_:IsoObjectVO = (param1 as VisualElement).getVisualVO() as IsoObjectVO;
         var _loc3_:Rectangle = new Rectangle(param1.x,param1.y,_loc2_.getRotatedWidth(),_loc2_.getRotatedHeight());
         if(this.isoWorld.map.collisionMap.isAreaFree(_loc3_))
         {
            _loc4_ = {
               "OID":param1.objectID,
               "X":param1.x,
               "Y":param1.y,
               "R":param1.isoRotation
            };
         }
         else
         {
            _loc4_ = {
               "OID":param1.objectID,
               "X":int.MAX_VALUE,
               "Y":int.MAX_VALUE,
               "R":param1.isoRotation
            };
         }
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SMoveObjectVO(_loc4_));
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      private function onRequestBuyObject(param1:IsoObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc6_:Rectangle = null;
         var _loc7_:BaseDefinitionComponent = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:ShopComponent = null;
         var _loc11_:GalaxyBuildingRepairAllDialogProperties = null;
         var _loc12_:int = 0;
         var _loc13_:GalaxyUseAdditionalPremiumWithVEDialogProperties = null;
         var _loc4_:GalaxyWorldObjectVO = param1.getVisualVO() as GalaxyWorldObjectVO;
         var _loc5_:InventoryComponent = _loc4_.getComponent(InventoryComponent.TYPE) as InventoryComponent;
         if((Boolean(_loc5_)) && _loc5_.isStored)
         {
            _loc2_ = true;
            _loc3_ = _loc5_.slotIndex;
         }
         this.tempBuildVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,param1.wodId) as GalaxyWorldObjectVO;
         this.tempBuildVO.x = param1.x;
         this.tempBuildVO.y = param1.y;
         layoutManager.isoScreen.isoWorld.isoObjectStopDragSignal.signal(param1);
         if(!this.isoWorld.mouse.mouseIsOnWorld)
         {
            this.isoWorld.mouse.unLockDragObject();
            this.isoWorld.mouse.removeIDragObject();
         }
         else
         {
            this.onRemoveDragObject();
            if(this.tempBuildVO.composite == null)
            {
               return;
            }
            if(GalaxyModel.tutorialData.active)
            {
               if(!GalaxyModel.tutorialData.currentStep.validateUserAction({
                  "X":this.tempBuildVO.x,
                  "Y":this.tempBuildVO.y
               }))
               {
                  GalaxyModel.tutorialData.currentStep.processUserInteraction(layoutManager.getPanel(GalaxyDecoShopPanel.NAME).show);
                  return;
               }
            }
            _loc6_ = new Rectangle(this.tempBuildVO.x,this.tempBuildVO.y,this.tempBuildVO.getRotatedWidth(),this.tempBuildVO.getRotatedHeight());
            if(!this.isoWorld.map.collisionMap.isAreaFree(_loc6_))
            {
               return;
            }
            if(_loc2_)
            {
               this.onPlaceInventoryObject(this.tempBuildVO,_loc3_);
               return;
            }
            if(GalaxyModel.stationData.isHQInRepairProgress && GalaxyModel.stationData.isPopulationBuildinginRepairProgress)
            {
               _loc11_ = new GalaxyBuildingRepairAllDialogProperties();
               _loc11_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
               _loc11_.isUpgradeRequest = true;
               layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc11_);
               return;
            }
            _loc7_ = this.tempBuildVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc8_ = GalaxyModel.stationData.getBuildingAmountInStationByBaseID(_loc7_.baseID);
            _loc9_ = _loc7_.getMaxBuildings(GalaxyModel.stationData.hqWodID);
            if(_loc7_.isBuildingLimited(GalaxyModel.stationData.hqWodID) && _loc8_ + 1 > _loc9_)
            {
               layoutManager.showDialog(GalaxyToManyBuildingsDialog.NAME,new GalaxyWorldObjectDialogProperties(this.tempBuildVO));
               return;
            }
            if(!GalaxyModel.buildConstructionList.hasFreeSlots && GalaxyModel.buildConstructionList.allSlotsBought())
            {
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BUILDSLOTS_OCCUPIED,null,"",[SharedConstants.MAX_BUILDING_SLOTS]));
               return;
            }
            if(!GalaxyModel.buildConstructionList.hasFreeSlots && !GalaxyModel.buildConstructionList.allSlotsBought())
            {
               _loc12_ = SharedBalancing.CONSTRUCTION_SLOT_RENT_TIME * Constants_Time.SEC2DAYS;
               layoutManager.showDialog(GalaxyBuySlotDialog.NAME,new GalaxyBuySlotDialogProperties(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM),this.onBuySlotCommand,Constants_XML_Ids.REQUEST_TITLE_BUILDSLOT,Constants_XML_Ids.REQUEST_COPY_BUILDSLOT_ALERT,_loc12_.toString(),this.onAbortBuySlot));
               return;
            }
            _loc10_ = this.tempBuildVO.getComponent(ShopComponent.TYPE) as ShopComponent;
            if(GalaxyModel.userData.premium < Math.ceil(_loc10_.modifiedCostPremium))
            {
               layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
               return;
            }
            if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc10_))
            {
               _loc13_ = new GalaxyUseAdditionalPremiumWithVEDialogProperties();
               _loc13_.shopComponent = _loc10_;
               _loc13_.instant = UseInstantEnum.DontUse;
               _loc13_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
               _loc13_.functionConfirm = this.onBuyObjectCommand;
               _loc13_.basePremium = 0;
               _loc13_.vo = this.tempBuildVO;
               layoutManager.showDialog(GalaxyNotEnoughResourcesWithVEDialog.NAME,_loc13_);
               return;
            }
            if(GalaxyModel.stationData.stationResource.freePopulation < _loc10_.costPopulation)
            {
               layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_REQUIRED_POPULATION,Constants_XML_Ids.ALERT_COPY_REQUIRED_POPULATION));
               return;
            }
            EBUCommand.tempBuildVO = this.tempBuildVO;
            this.onBuyObjectCommand(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.DontUse,this.tempBuildVO);
         }
      }
      
      private function onAbortBuySlot(param1:Object = null) : void
      {
         this.onRemoveDragObject();
      }
      
      private function onBuySlotCommand(param1:Object = null) : void
      {
         var _loc3_:GalaxyUseAdditionalPremiumWithVEDialogProperties = null;
         if(this.tempBuildVO.composite == null)
         {
            return;
         }
         if(GalaxyModel.userData.premium < GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM))
         {
            layoutManager.hideAllDialogs();
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
            return;
         }
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SUnlockConstructionSlotVO());
         var _loc2_:ShopComponent = this.tempBuildVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(GalaxyModel.userData.premium < Math.ceil(_loc2_.modifiedCostPremium))
         {
            layoutManager.hideAllDialogs();
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
            return;
         }
         if(!GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc2_))
         {
            _loc3_ = new GalaxyUseAdditionalPremiumWithVEDialogProperties();
            _loc3_.shopComponent = _loc2_;
            _loc3_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
            _loc3_.instant = UseInstantEnum.DontUse;
            _loc3_.functionConfirm = this.onBuyObjectCommand;
            _loc3_.basePremium = 0;
            _loc3_.vo = this.tempBuildVO;
            layoutManager.hideAllDialogs();
            layoutManager.showDialog(GalaxyNotEnoughResourcesWithVEDialog.NAME,_loc3_);
            return;
         }
         if(GalaxyModel.stationData.stationResource.freePopulation < _loc2_.costPopulation)
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(Constants_XML_Ids.ALERT_TITLE_REQUIRED_POPULATION,Constants_XML_Ids.ALERT_COPY_REQUIRED_POPULATION));
            return;
         }
         EBUCommand.tempBuildVO = this.tempBuildVO;
         this.onBuyObjectCommand(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.DontUse,this.tempBuildVO);
      }
      
      private function onPlaceInventoryObject(param1:GalaxyWorldObjectVO, param2:int) : void
      {
         var _loc3_:Object = null;
         _loc3_ = {
            "SI":param2,
            "X":param1.x,
            "Y":param1.y,
            "R":param1.isoRotation
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryPlaceDeco(_loc3_));
      }
      
      private function onBuyObjectCommand(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum, param3:GalaxyWorldObjectVO) : void
      {
         var _loc4_:Object = null;
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.waitForServerValidation = true;
         }
         _loc4_ = {
            "WID":param3.wodId,
            "X":param3.x,
            "Y":param3.y,
            "R":param3.isoRotation,
            "UAP":param1.bool
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyObjectVO(_loc4_));
      }
      
      private function onRemoveDragObject() : void
      {
         this.isoWorld.mouse.unLockDragObject();
         this.isoWorld.mouse.removeIDragObject();
      }
      
      private function onRequestBuyExpansion(param1:VisualVO) : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         var _loc2_:BasicTubeVO = param1 as BasicTubeVO;
         var _loc3_:Object = {
            "ID":_loc2_.id,
            "CT":_loc2_.currencyType,
            "UAP":_loc2_.useAdditionalPremium.bool
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyExpansionVO(_loc3_));
      }
      
      public function get isoWorld() : GalaxyIsoWorld
      {
         return this._isoWorld as GalaxyIsoWorld;
      }
      
      private function get worldContainer() : Sprite
      {
         return disp as Sprite;
      }
   }
}

