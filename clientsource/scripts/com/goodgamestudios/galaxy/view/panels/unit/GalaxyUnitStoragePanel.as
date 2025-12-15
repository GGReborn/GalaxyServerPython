package com.goodgamestudios.galaxy.view.panels.unit
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.unit.C2SShowAllUnitsVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.unit.list.GalaxyUnitStorageWOListComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyUnitStoragePanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyUnitStoragePanel";
      
      private const STATUSBAR_WIDTH:Number = 199;
      
      private var storageList:GalaxyUnitStorageWOListComponent;
      
      public function GalaxyUnitStoragePanel(param1:Sprite)
      {
         super(param1);
         index = PANEL_INDEX_UNIT_STORAGE;
         this.panel.mc_statusbar.mouseChildren = false;
         this.storageList = new GalaxyUnitStorageWOListComponent(this.panel.unitStorageList);
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         this.panel.icon_unit_transfer.visible = false;
         this.panel.btn_unit_transfer.visible = false;
         this.storageList.show();
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowAllUnitsVO(GalaxyModel.stationData.stationID));
         layoutManager.lockScreens();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.constructedUnitsData.changeConstructedUnitsSignal.add(this.onUnitData);
      }
      
      override public function hide() : void
      {
         this.storageList.hide();
         GalaxyDialogHandler.getInstance().blockDialogs = false;
         layoutManager.unlockScreens();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.constructedUnitsData.changeConstructedUnitsSignal.remove(this.onUnitData);
      }
      
      private function onUnitData() : void
      {
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.UNITSTORGAE_TITLE_UNITSTORAGE);
         textFieldManager.saveAndSetText(this.panel.txt_inConstruction,Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_INCONSTRUCTION);
         this.panel.icon_units.toolTipText = Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_QUANTITY;
         textFieldManager.setText(this.panel.txt_capacity,GalaxyModel.constructedUnitsData.allAmountUnits.toString());
         this.panel.mc_statusbar.bar.width = this.STATUSBAR_WIDTH * Math.max(0,Math.min(1,GalaxyModel.constructedUnitsData.allAmountUnitsSize / GalaxyModel.stationData.stationResource.unitStorage));
         this.storageList.fillItemsByGroup();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.btn_close:
               this.hide();
               break;
            case this.panel.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:Vector.<IDynamicToolTipElement> = null;
         var _loc4_:String = null;
         super.onMouseOver(param1);
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc2_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         switch(param1.target)
         {
            case this.panel.mc_statusbar:
               _loc3_ = new Vector.<IDynamicToolTipElement>();
               _loc3_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY));
               _loc3_.push(new DynamicToolTipElementFull(Constants_XML_Ids.VALUES_TT_TOTAL_UNIT_CAPACITY,null,GalaxyModel.stationData.stationResource.unitStorage));
               if(GalaxyModel.constructedUnitsData.allAmountUnitsSize <= GalaxyModel.stationData.stationResource.unitStorage)
               {
                  _loc4_ = String(GalaxyModel.constructedUnitsData.allAmountUnitsSize);
               }
               else
               {
                  _loc4_ = String(GalaxyModel.stationData.stationResource.unitStorage + " (+ " + (GalaxyModel.constructedUnitsData.allAmountUnitsSize - GalaxyModel.stationData.stationResource.unitStorage) + ")");
               }
               _loc3_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_STORAGE_OCCUPIED,null,_loc4_));
               _loc3_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_STORAGE_AVAILABLE,null,Math.max(0,GalaxyModel.stationData.stationResource.unitStorage - GalaxyModel.constructedUnitsData.sizeOfAllUnits)));
               _loc3_.push(new DynamicToolTipElementPlaceHolder());
               _loc3_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_INCONSTRUCTION,null,GalaxyModel.unitConstructionList.unitAmountInConstruction));
               _loc2_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc3_);
               layoutManager.tooltipManager.showAdvancedTooltip(_loc2_,param1.target as MovieClip);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      protected function get panel() : GalaxyUnitStorage
      {
         return disp as GalaxyUnitStorage;
      }
   }
}

