package com.goodgamestudios.galaxy.view.panels.outerspace.layers
{
   import com.adobe.utils.StringUtil;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmallBlue;
   import com.goodgamestudios.galaxy.view.panels.outerspace.GalaxyOuterSpaceMenuPanel;
   import com.goodgamestudios.signal.PointSignal;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.ui.Keyboard;
   
   public class GalaxyOuterSpaceStationSelectLayer extends AbstractGalaxyOuterSpaceLayer
   {
      
      private var ownStationsList:GalaxyComboboxComponentSmallBlue;
      
      private var lastReceivedSector:String = "";
      
      public var gotoSectorSignal:PointSignal = new PointSignal();
      
      public function GalaxyOuterSpaceStationSelectLayer(param1:DisplayObject)
      {
         super(param1);
         layerId = GalaxyOuterSpaceMenuPanel.OUTERSPACE_SECTOR_BASE_SELECT_LAYER;
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.add(this.onSectorMapMove);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.remove(this.onSectorMapMove);
         super.removeEventsOnHide();
      }
      
      private function onSectorMapMove(param1:Array) : void
      {
         var _loc2_:String = param1[0] as String;
         this.lastReceivedSector = _loc2_;
         textfieldManager.setText(this.panel.txt_input_sector,_loc2_);
      }
      
      override protected function init() : void
      {
         super.init();
         this.setupCombobox();
      }
      
      override public function show() : void
      {
         super.show();
         this.setTooltipsAndTexts();
      }
      
      private function setTooltipsAndTexts() : void
      {
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.panel.btn_search.toolTipText = GenericTextIds.BUTTON_SEARCH;
         this.panel.txt_input_sector.text = "";
         this.panel.txt_input_sector.maxChars = 4;
         this.panel.txt_input_sector.restrict = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
         this.panel.btn_slide.toolTipText = Constants_XML_Ids.SECTORMAP_TT_LIST_COLLAPSE;
         var _loc1_:Point = layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.camera.getCenteredMapPosition();
         textfieldManager.setText(this.panel.txt_input_sector,Constants_Outerspace.getSectorNameByStationPosition(_loc1_.x,_loc1_.y));
      }
      
      private function setupCombobox() : void
      {
         var _loc1_:IOuterSpaceObjectVO = null;
         var _loc2_:Object = null;
         this.ownStationsList = new GalaxyComboboxComponentSmallBlue(this.panel.dropdown_station_select,"",1,16,16,143,true);
         this.ownStationsList.clearItems();
         for each(_loc1_ in GalaxyModel.userData.stationList.list)
         {
            _loc2_ = {
               "label":_loc1_.stationNameString,
               "data":{
                  "id":_loc1_.objectID,
                  "x":_loc1_.x,
                  "y":_loc1_.y
               }
            };
            this.ownStationsList.addItem(_loc2_);
         }
         this.ownStationsList.selectItemIndex(0);
         this.ownStationsList.comboboxSelectItemSignal.add(this.onSelectStation);
         this.ownStationsList.setTooltip(Constants_XML_Ids.BOTTOMHUD_TT_GOTO_BASE);
      }
      
      private function onSelectStation(param1:int) : void
      {
         var _loc2_:Object = this.ownStationsList.selectedData;
         GalaxyModel.userData.stationList.lastViewedOwnStationId = _loc2_.id;
         var _loc3_:Point = new Point(_loc2_.x,_loc2_.y);
         layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.camera.initViewport(_loc3_);
         GalaxyModel.outerSpaceSectorData.sectorMapWasMovedSignal.signal([Constants_Outerspace.getSectorNameByStationPosition(_loc3_.x,_loc3_.y),_loc3_]);
         GalaxyModel.outerSpaceSectorData.sectorMapMoveSignal.signal(_loc3_);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_close:
            case this.panel.btn_slide:
               closeSignal.signal(layerId);
               break;
            case this.panel.btn_search:
               this.executeSearch();
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         super.onKeyUp(param1);
         if(param1.keyCode == Keyboard.ENTER && param1.target == this.panel.txt_input_sector)
         {
            this.executeSearch();
         }
      }
      
      private function executeSearch() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Point = null;
         var _loc1_:String = StringUtil.trim(this.panel.txt_input_sector.text).replace(" ","");
         var _loc2_:String = _loc1_.charAt(0).toUpperCase();
         var _loc3_:String = _loc1_.substr(1);
         var _loc4_:Number = Constants_Outerspace.LABELS_X.indexOf(_loc2_) + 1;
         var _loc5_:Number = Constants_Outerspace.LABELS_Y.indexOf(_loc3_) + 1;
         if(_loc4_ <= 0 || _loc5_ <= 0)
         {
            textfieldManager.setText(this.panel.txt_input_sector,this.lastReceivedSector);
            return;
         }
         _loc6_ = _loc4_ * Constants_Outerspace.SECTOR_CONTAINER_SIZE_X - Constants_Outerspace.SECTOR_CONTAINER_SIZE_X / 2;
         _loc7_ = _loc5_ * Constants_Outerspace.SECTOR_CONTAINER_SIZE_Y - Constants_Outerspace.SECTOR_CONTAINER_SIZE_Y / 2;
         _loc8_ = new Point(_loc6_,_loc7_);
         textfieldManager.setText(this.panel.txt_input_sector,_loc2_ + _loc3_);
         GalaxyModel.outerSpaceSectorData.saveCameraData(_loc8_);
         GalaxyModel.outerSpaceSectorData.centerCurrentStation = false;
         GalaxyModel.outerSpaceSectorData.sectorMapMoveSignal.signal(_loc8_);
      }
      
      override public function set slideToolTip(param1:String) : void
      {
         this.panel.btn_slide.toolTipText = param1;
         if(param1 == Constants_XML_Ids.SECTORMAP_TT_LIST_EXPAND)
         {
            this.panel.btn_slide.icon_arrow.scaleY = -1;
         }
         else
         {
            this.panel.btn_slide.icon_arrow.scaleY = 1;
         }
      }
      
      private function get panel() : OuterSpaceStationSelectLayer
      {
         return disp as OuterSpaceStationSelectLayer;
      }
   }
}

