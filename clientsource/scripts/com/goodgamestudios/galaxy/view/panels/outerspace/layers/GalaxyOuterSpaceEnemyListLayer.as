package com.goodgamestudios.galaxy.view.panels.outerspace.layers
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.StationListType;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SGetSectorStationListVO;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SSearchPlayerStationListVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.outerspace.OuterSpaceStationListScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.outerspace.SectorStationListVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.panels.outerspace.GalaxyOuterSpaceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.outerspace.components.GalaxyOuterSpaceAbstractListComponent;
   import com.goodgamestudios.galaxy.view.panels.outerspace.components.GalaxyOuterSpaceListFilterComponent;
   import com.goodgamestudios.galaxy.view.panels.outerspace.components.GalaxyPVEListComponent;
   import com.goodgamestudios.galaxy.view.panels.outerspace.components.GalaxyRandomListComponent;
   import com.goodgamestudios.galaxy.view.panels.outerspace.components.GalaxyRivalListComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class GalaxyOuterSpaceEnemyListLayer extends AbstractGalaxyOuterSpaceLayer
   {
      
      private var listFilterComponent:GalaxyOuterSpaceListFilterComponent;
      
      private var currentListComponent:GalaxyOuterSpaceAbstractListComponent;
      
      private var listDictionary:Dictionary;
      
      private var _selectedID:int;
      
      public function GalaxyOuterSpaceEnemyListLayer(param1:DisplayObject)
      {
         super(param1);
         layerId = GalaxyOuterSpaceMenuPanel.OUTERSPACE_FILTER_ENEMY_LAYER;
      }
      
      public function set selectedID(param1:int) : void
      {
         this._selectedID = param1;
      }
      
      public function get selectedID() : int
      {
         return this._selectedID;
      }
      
      override protected function init() : void
      {
         this.listFilterComponent = new GalaxyOuterSpaceListFilterComponent(this.panel.filter);
         this.listDictionary = new Dictionary();
         this.listDictionary[StationListType.PVE] = new GalaxyPVEListComponent(this.panel.list_pve);
         this.listDictionary[StationListType.RANDOM] = new GalaxyRandomListComponent(this.panel.list_random);
         this.listDictionary[StationListType.RIVALS] = new GalaxyRivalListComponent(this.panel.list_rivals);
         this.hideAllLists();
         this.currentListComponent = this.listDictionary[StationListType.RANDOM];
         this.selectedID = StationListType.RANDOM;
         super.init();
      }
      
      private function onClose() : void
      {
         closeSignal.signal(layerId);
      }
      
      private function hideAllLists() : void
      {
         var _loc1_:GalaxyFlashUIComponent = null;
         for each(_loc1_ in this.listDictionary)
         {
            _loc1_.hide();
         }
      }
      
      override public function show() : void
      {
         this.currentListComponent = this.listDictionary[StationListType.RANDOM];
         this.onListRequest(this.selectedID);
         this.listFilterComponent.selectIndex(0);
         this.listFilterComponent.show();
         super.show();
      }
      
      override public function hide() : void
      {
         this.selectedID = StationListType.RANDOM;
         this.listFilterComponent.hide();
         this.currentListComponent.hide();
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.outerSpaceSectorStationListData.changeStationListSignal.add(this.onChangeListData);
         this.listFilterComponent.researchRequest.add(this.onResearchRequest);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.outerSpaceSectorStationListData.changeStationListSignal.remove(this.onChangeListData);
         this.listFilterComponent.researchRequest.remove(this.onResearchRequest);
      }
      
      override public function addEventsOnInit() : void
      {
         this.listFilterComponent.listRequestSignal.add(this.onListRequest);
         super.addEventsOnInit();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.listFilterComponent.listRequestSignal.remove(this.onListRequest);
         super.removeEventsOnDestroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         super.onClick(param1);
      }
      
      private function onListRequest(param1:int) : void
      {
         this.selectedID = param1;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetSectorStationListVO(GalaxyModel.userData.stationList.lastViewedOwnStationId,param1));
      }
      
      private function onResearchRequest(param1:String) : void
      {
         BasicController.getInstance().sendCommandVOAndWait(new C2SSearchPlayerStationListVO(param1));
      }
      
      private function onChangeListData(param1:Array) : void
      {
         this.changeListLayer(param1.shift(),param1.shift(),param1.shift());
      }
      
      private function changeListLayer(param1:Vector.<SectorStationListVO>, param2:Boolean = false, param3:int = -1) : void
      {
         var _loc4_:int = param3 != -1 ? param3 : this.selectedID;
         this.currentListComponent.hide();
         this.currentListComponent.closeSignal.remove(this.onClose);
         this.currentListComponent.scrollItemClickSignal.remove(this.onScrollItemClick);
         this.currentListComponent = this.listDictionary[_loc4_];
         if(this.currentListComponent)
         {
            this.currentListComponent.show();
            this.currentListComponent.initList(param1);
            this.currentListComponent.closeSignal.add(this.onClose);
            this.currentListComponent.scrollItemClickSignal.add(this.onScrollItemClick);
         }
         if(param2)
         {
            this.listFilterComponent.selectIndex(0);
            this.selectedID = StationListType.RANDOM;
         }
      }
      
      private function onScrollItemClick(param1:Object) : void
      {
         var _loc2_:OuterSpaceStationListScrollItemVO = param1 as OuterSpaceStationListScrollItemVO;
         this.scrollToFocusItem(_loc2_);
      }
      
      private function scrollToFocusItem(param1:OuterSpaceStationListScrollItemVO) : void
      {
         var _loc3_:Point = null;
         var _loc2_:SectorStationListVO = (param1 as OuterSpaceStationListScrollItemVO).sectorStationListVO;
         var _loc4_:int = -50;
         _loc3_ = new Point(_loc2_.x + _loc4_,_loc2_.y);
         layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.camera.centerObject(_loc3_);
         layoutManager.outerSpaceSectorScreen.onMoveMap(_loc3_);
         layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.centerParallaxLayer();
      }
      
      override public function set slideToolTip(param1:String) : void
      {
         this.panel.list_pve.btn_slide.toolTipText = param1;
         this.panel.list_random.btn_slide.toolTipText = param1;
         this.panel.list_rivals.btn_slide.toolTipText = param1;
         if(param1 == Constants_XML_Ids.SECTORMAP_TT_LIST_EXPAND)
         {
            this.panel.list_pve.btn_slide.icon_arrow.scaleY = -1;
            this.panel.list_random.btn_slide.icon_arrow.scaleY = -1;
            this.panel.list_random.btn_slide.icon_arrow.scaleY = -1;
         }
         else
         {
            this.panel.list_pve.btn_slide.icon_arrow.scaleY = 1;
            this.panel.list_random.btn_slide.icon_arrow.scaleY = 1;
            this.panel.list_random.btn_slide.icon_arrow.scaleY = 1;
         }
      }
      
      private function get panel() : OuterSpaceEnemyListLayer
      {
         return disp as OuterSpaceEnemyListLayer;
      }
   }
}

