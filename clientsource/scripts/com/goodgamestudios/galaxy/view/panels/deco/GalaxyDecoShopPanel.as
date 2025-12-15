package com.goodgamestudios.galaxy.view.panels.deco
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicShopWOListComponent;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.deco.list.GalaxyDecoShopWOListComponent;
   import com.goodgamestudios.galaxy.world.GalaxyIsoMouse;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyDecoShopPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyDecoShopPanel";
      
      public var currentCategory:String;
      
      private var selectedItemWodId:int = -1;
      
      public var selectedItemMc:MovieClip;
      
      private var newObjectWasOnMap:Boolean = false;
      
      public var shopList:BasicShopWOListComponent;
      
      public function GalaxyDecoShopPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_DECO;
         this.initButtonList();
         this.currentCategory = "";
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_CIVIL,this.panel.shop.btn_civil));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_MILITARY,this.panel.shop.btn_military));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_DEFENSE,this.panel.shop.btn_defence));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_BOOSTER,this.panel.shop.btn_boost));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.BUILDING_CATEGORY_DECO,this.panel.shop.btn_deco));
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.shop.btn_boost.toolTipText = Constants_XML_Ids.BUILDMENU_TT_TAB_BOOSTER;
         this.panel.shop.btn_civil.toolTipText = Constants_XML_Ids.BUILDMENU_TT_TAB_CIVIL;
         this.panel.shop.btn_military.toolTipText = Constants_XML_Ids.BUILDMENU_TT_TAB_MILITARY;
         this.panel.shop.btn_defence.toolTipText = Constants_XML_Ids.BUILDMENU_TT_TAB_DEFENCE;
         this.panel.shop.btn_deco.toolTipText = Constants_XML_Ids.BUILDMENU_TT_TAB_DECORATION;
         this.panel.abort.visible = false;
         textFieldManager.saveAndSetText(this.panel.abort.rollOutLayer.txt_abort,Constants_XML_Ids.BUILDMENU_COPY_CANCEL);
         this.panel.shop.decoShopList.visible = false;
      }
      
      private function initButtons() : void
      {
         this.panel.shop.btn_boost.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_BOOSTER;
         this.panel.shop.btn_civil.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_CIVIL;
         this.panel.shop.btn_military.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_MILITARY;
         this.panel.shop.btn_defence.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_DEFENSE;
         this.panel.shop.btn_deco.isSelected = this.currentCategory == Constants_Basic.BUILDING_CATEGORY_DECO;
         if(GalaxyModel.tutorialData.active)
         {
            this.panel.shop.btn_close.enableButton = false;
            this.panel.shop.btn_close.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.panel.shop.decoShopList.mc_stepper.visible = false;
         }
         else
         {
            this.panel.shop.btn_close.enableButton = true;
            this.panel.shop.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
            this.panel.shop.decoShopList.mc_stepper.visible = true;
         }
      }
      
      override public function show() : void
      {
         super.show();
         this.changeCategory(Constants_Basic.BUILDING_CATEGORY_CIVIL);
         this.shopList.show();
         this.onRefreshShopItems();
         GalaxyModel.buildConstructionList.openListSignal.signal();
         if(GalaxyModel.tutorialData.active)
         {
            this.panel.shop.btn_boost.enableButton = false;
            this.panel.shop.btn_civil.enableButton = false;
            this.panel.shop.btn_military.enableButton = false;
            this.panel.shop.btn_defence.enableButton = false;
            this.panel.shop.btn_deco.enableButton = false;
            this.panel.shop.btn_help.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.panel.shop.btn_help.enableButton = false;
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
         }
         else
         {
            this.panel.shop.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
            this.panel.shop.btn_help.enableButton = true;
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(this.shopList)
         {
            this.shopList.hide();
         }
         this.panel.shop.btn_boost.enableButton = true;
         this.panel.shop.btn_civil.enableButton = true;
         this.panel.shop.btn_military.enableButton = true;
         this.panel.shop.btn_defence.enableButton = true;
         this.panel.shop.btn_deco.enableButton = true;
      }
      
      override public function addEventsOnShow() : void
      {
         layoutManager.isoScreen.isoWorld.isoObjectStopDragSignal.add(this.onObjectStopDrag);
         layoutManager.isoScreen.isoWorld.isoWorldMouseUpSignal.add(this.onWorldMouseUpLeave);
         layoutManager.isoScreen.isoWorld.isoObjectNewObjectOnMapSignal.add(this.onNewObjectIsOnMap);
         GalaxyModel.stationData.stationDataUpdateSignal.add(this.onRefreshShopItems);
         GalaxyModel.stationData.isoWorldDataRemoveObject.add(this.onRemoveObject);
         GalaxyModel.stationData.isoWorldDataAddObject.add(this.onAddObject);
         GalaxyModel.premiumShopData.selectBuildingToBuySignal.add(this.onAddBuildingFromPremiumShop);
         GalaxyModel.stationData.stationResource.resourceChangeSignal.add(this.onRefreshShopItems);
         GalaxyModel.userData.levelUpChangeSignal.add(this.onChangeLevelUp);
         GalaxyModel.researchData.changeResearchedItemsSignal.add(this.onResearchedChanged);
         this.panel.abort.rollOutLayer.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutAbort);
         this.panel.abort.rollOutLayer.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverAbort);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         if(layoutManager.isoScreen.isoWorld)
         {
            layoutManager.isoScreen.isoWorld.isoObjectStopDragSignal.remove(this.onObjectStopDrag);
            layoutManager.isoScreen.isoWorld.isoWorldMouseUpSignal.remove(this.onWorldMouseUpLeave);
            layoutManager.isoScreen.isoWorld.isoObjectNewObjectOnMapSignal.remove(this.onNewObjectIsOnMap);
         }
         GalaxyModel.stationData.stationDataUpdateSignal.remove(this.onRefreshShopItems);
         GalaxyModel.stationData.isoWorldDataRemoveObject.remove(this.onRemoveObject);
         GalaxyModel.stationData.isoWorldDataAddObject.remove(this.onAddObject);
         GalaxyModel.premiumShopData.selectBuildingToBuySignal.remove(this.onAddBuildingFromPremiumShop);
         GalaxyModel.stationData.stationResource.resourceChangeSignal.remove(this.onRefreshShopItems);
         GalaxyModel.userData.levelUpChangeSignal.remove(this.onChangeLevelUp);
         GalaxyModel.researchData.changeResearchedItemsSignal.remove(this.onResearchedChanged);
         this.panel.abort.rollOutLayer.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutAbort);
         this.panel.abort.rollOutLayer.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverAbort);
         if(this.shopList)
         {
            this.shopList.onSelectShopItemSignal.remove(this.anSelectShopItem);
         }
         super.removeEventsOnHide();
      }
      
      private function anSelectShopItem(param1:Array) : void
      {
         var _loc2_:int = param1[0] as int;
         var _loc3_:MovieClip = param1[1] as MovieClip;
         if(this.selectedItemWodId == _loc2_)
         {
            this.removeDragItem();
         }
         else if(this.selectedItemWodId == -1 || this.selectedItemWodId != _loc2_)
         {
            this.removeDragItem();
            this.selectBuildingForBuy(_loc3_);
         }
      }
      
      private function onChangeLevelUp(param1:int) : void
      {
         this.onRefreshShopItems();
      }
      
      private function onRemoveObject(param1:int) : void
      {
         this.onRefreshShopItems();
      }
      
      private function onAddObject(param1:VisualVO) : void
      {
         this.onRefreshShopItems();
      }
      
      private function onAddBuildingFromPremiumShop(param1:int) : void
      {
         this.addDragItemFromDialog(param1);
      }
      
      private function onResearchedChanged(param1:Boolean) : void
      {
         this.onRefreshShopItems();
      }
      
      public function onRefreshShopItems() : void
      {
         this.shopList.fillItemsByGroup();
      }
      
      private function addDragItemFromShop(param1:MovieClip) : void
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:ShopComponent = null;
         if(this.selectedItemWodId == -1)
         {
            _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,param1.wodId) as GalaxyWorldObjectVO;
            _loc3_ = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
            if(_loc3_.hasUserLevelToBuy && !param1.mc_contentHolder.icon_lock.visible)
            {
               this.addDragItem(param1.wodId);
               this.newObjectWasOnMap = false;
               param1.bg.alpha = 0.4;
            }
            _loc2_.destroy();
         }
      }
      
      private function selectBuildingForBuy(param1:MovieClip) : void
      {
         this.addDragItemFromShop(param1);
      }
      
      public function addDragItem(param1:int) : void
      {
         if(this.selectedItemMc)
         {
            return;
         }
         this.selectedItemWodId = param1;
         this.selectedItemMc = new MovieClip();
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.addDragItem);
         }
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,this.selectedItemWodId) as GalaxyWorldObjectVO;
         var _loc3_:StringComponent = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,this.selectedItemMc,0,0,0.5);
         layoutManager.dragLayer.addChild(this.selectedItemMc);
         this.selectedItemMc.x = layoutManager.dragLayer.mouseX - 50;
         this.selectedItemMc.y = layoutManager.dragLayer.mouseY - 50;
         this.selectedItemMc.mouseEnabled = false;
         this.selectedItemMc.mouseChildren = false;
         this.selectedItemMc.startDrag();
         this.panel.abort.visible = true;
         this.panel.shop.visible = false;
         _loc2_.destroy();
      }
      
      private function addDragItemFromDialog(param1:int) : void
      {
         this.panel.abort.visible = true;
         this.panel.shop.visible = false;
         this.selectedItemWodId = param1;
         this.addDragIsoObject();
      }
      
      private function removeDragItem() : void
      {
         if(this.selectedItemMc)
         {
            this.selectedItemMc.stopDrag();
            layoutManager.dragLayer.removeChild(this.selectedItemMc);
            this.selectedItemMc = null;
            this.selectedItemWodId = -1;
         }
         this.shopList.onRemoveDragItem();
      }
      
      private function onPlaceBuildingInTutorial() : void
      {
         if(GalaxyModel.tutorialData.active && Boolean(this.selectedItemMc))
         {
            if(!GalaxyModel.tutorialData.waitForServerValidation)
            {
               GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
            }
         }
      }
      
      private function onObjectStopDrag(param1:IsoObject) : void
      {
         this.removeDragItem();
         this.panel.abort.visible = false;
         this.panel.shop.visible = true;
      }
      
      private function onWorldMouseUpLeave() : void
      {
         this.onPlaceBuildingInTutorial();
         this.removeDragItem();
         this.panel.abort.visible = false;
         this.panel.shop.visible = true;
      }
      
      private function onNewObjectIsOnMap(param1:IsoObject) : void
      {
         this.removeDragItem();
      }
      
      public function changeCategory(param1:String) : void
      {
         if(param1 == "")
         {
            param1 = Constants_Basic.BUILDING_CATEGORY_CIVIL;
         }
         this.currentCategory = param1;
         this.switchCategory(param1);
         this.removeDragItem();
      }
      
      private function switchCategory(param1:String) : void
      {
         if(this.shopList)
         {
            this.shopList.onSelectShopItemSignal.removeAll();
         }
         else
         {
            this.shopList = new GalaxyDecoShopWOListComponent(this.panel.shop.decoShopList);
            this.shopList.show();
         }
         this.shopList.onSelectShopItemSignal.add(this.anSelectShopItem);
         this.initButtons();
         this.shopList.changeCategory(param1);
         zSortButtons(this.panel.shop);
         setCategoryButtonToTop(param1,this.panel.shop);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.shop.btn_close:
               layoutManager.switchBuildModeInUserStation(false);
               break;
            case this.panel.shop.btn_civil:
               this.changeCategory(Constants_Basic.BUILDING_CATEGORY_CIVIL);
               break;
            case this.panel.shop.btn_military:
               this.changeCategory(Constants_Basic.BUILDING_CATEGORY_MILITARY);
               break;
            case this.panel.shop.btn_defence:
               this.changeCategory(Constants_Basic.BUILDING_CATEGORY_DEFENSE);
               break;
            case this.panel.shop.btn_deco:
               this.changeCategory(Constants_Basic.BUILDING_CATEGORY_DECO);
               break;
            case this.panel.shop.btn_boost:
               this.changeCategory(Constants_Basic.BUILDING_CATEGORY_BOOSTER);
               break;
            case this.panel.shop.btn_help:
               showSimpleHelpDialog(NAME,this.currentCategory);
         }
      }
      
      override protected function onMouseUp(param1:MouseEvent) : void
      {
         if(this.selectedItemMc)
         {
            this.panel.abort.visible = false;
            this.panel.shop.visible = true;
            this.isoMouse.mouseDown = false;
            this.onPlaceBuildingInTutorial();
            this.removeDragItem();
         }
      }
      
      override protected function signalOnPanel() : void
      {
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
         super.onRollOver(param1);
         this.onRollOverAbort(param1);
      }
      
      private function onRollOverAbort(param1:MouseEvent) : void
      {
         this.isoMouse.hideIsoCursor();
         if(this.isoMouse.iDragObjectIsLocked)
         {
            return;
         }
         if(this.isoMouse.isWorldDragging)
         {
            this.isoMouse.onMouseUp(null);
         }
         if(this.isoMouse.iDragObject)
         {
            if(!this.isoMouse.iDragObject.wasOnMap)
            {
               this.selectedItemWodId = this.isoMouse.iDragObject.wodId;
               this.addDragItem(this.selectedItemWodId);
               this.isoMouse.removeIDragObject();
            }
            else
            {
               this.isoMouse.resetDragObject();
            }
         }
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         onCursorOut(param1);
         this.onRollOutAbort(param1);
      }
      
      private function onRollOutAbort(param1:MouseEvent) : void
      {
         if(this.selectedItemWodId == -1)
         {
            return;
         }
         this.addDragIsoObject();
      }
      
      private function addDragIsoObject() : void
      {
         var _loc1_:VisualVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,this.selectedItemWodId);
         layoutManager.isoScreen.isoWorld.addDragIsoObject(_loc1_);
         this.selectedItemWodId = -1;
         this.newObjectWasOnMap = true;
         this.removeDragItem();
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = disp.stage.stageHeight;
            disp.x = disp.stage.stageWidth / 2;
            if(env.hasNetworkBuddies)
            {
               disp.y -= Constants_Basic.BUDDY_PANEL_HEIGHT;
            }
         }
      }
      
      private function get isoMouse() : GalaxyIsoMouse
      {
         return layoutManager.isoScreen.isoWorld.mouse as GalaxyIsoMouse;
      }
      
      public function get panel() : DecoShopPanel
      {
         return disp as DecoShopPanel;
      }
   }
}

