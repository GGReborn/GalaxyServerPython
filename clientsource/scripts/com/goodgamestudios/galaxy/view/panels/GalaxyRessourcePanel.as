package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.station.GalaxyStationRessources;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyRessourcePanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyRessourcePanel";
      
      public function GalaxyRessourcePanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_RESOURCE;
      }
      
      override protected function init() : void
      {
         super.init();
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         this.onResourcesChanged();
         this.onUnitsAmountChanged();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.stationData.stationResource.resourceChangeSignal.add(this.onResourcesChanged);
         GalaxyModel.constructedUnitsData.changeConstructedUnitsSignal.add(this.onUnitsAmountChanged);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.stationData.stationResource.resourceChangeSignal.remove(this.onResourcesChanged);
         GalaxyModel.constructedUnitsData.changeConstructedUnitsSignal.remove(this.onUnitsAmountChanged);
         super.removeEventsOnHide();
      }
      
      private function onResourcesChanged() : void
      {
         var _loc1_:GalaxyStationRessources = GalaxyModel.stationData.stationResource;
         textFieldManager.setText(this.ressourcePanel.itemEnergy.txt_amount,_loc1_.energy.toString());
         this.ressourcePanel.itemEnergy.progress.progress_mask.scaleX = Math.min(_loc1_.energyFilling,1);
         textFieldManager.setText(this.ressourcePanel.itemTitan.txt_amount,_loc1_.titan.toString());
         this.ressourcePanel.itemTitan.progress.progress_mask.scaleX = Math.min(_loc1_.titanFilling,1);
         textFieldManager.setText(this.ressourcePanel.itemSilicon.txt_amount,_loc1_.silicon.toString());
         this.ressourcePanel.itemSilicon.progress.progress_mask.scaleX = Math.min(_loc1_.siliconFilling,1);
         textFieldManager.setText(this.ressourcePanel.itemPopulation.txt_amountPopulation,_loc1_.freePopulation.toString());
      }
      
      private function onUnitsAmountChanged() : void
      {
         textFieldManager.setText(this.ressourcePanel.itemUnits.txt_amountUnits,GalaxyModel.constructedUnitsData.allAmountUnits.toString());
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         super.onClick(param1);
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         super.onMouseOver(param1);
         var _loc2_:GalaxyStationRessources = GalaxyModel.stationData.stationResource;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         switch(param1.target)
         {
            case this.ressourcePanel.itemEnergy.hit:
               _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_RESOURCE_ENERGY));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_PROPERTY,null,_loc2_.energy.toString()));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_RESOURCE_PRODUCTIONSPEED,null,GalaxyModel.stationData.stationResource.energyProductionPerHour));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.VALUES_TT_CAPACITY_RESOURCE,null,GalaxyModel.stationData.stationResource.allStorage));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               this.showResourceInfoToolTip(_loc3_,this.ressourcePanel.itemEnergy);
               break;
            case this.ressourcePanel.itemTitan.hit:
               _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_RESOURCE_TITAN));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_PROPERTY,null,_loc2_.titan.toString()));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_RESOURCE_PRODUCTIONSPEED,null,GalaxyModel.stationData.stationResource.titanProductionPerHour));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.VALUES_TT_CAPACITY_RESOURCE,null,GalaxyModel.stationData.stationResource.allStorage));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               this.showResourceInfoToolTip(_loc3_,this.ressourcePanel.itemTitan);
               break;
            case this.ressourcePanel.itemSilicon.hit:
               _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_RESOURCE_SILICON));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_PROPERTY,null,_loc2_.silicon.toString()));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_RESOURCE_PRODUCTIONSPEED,null,GalaxyModel.stationData.stationResource.siliconProductionPerHour));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.VALUES_TT_CAPACITY_RESOURCE,null,GalaxyModel.stationData.stationResource.allStorage));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               this.showResourceInfoToolTip(_loc3_,this.ressourcePanel.itemSilicon);
               break;
            case this.ressourcePanel.itemPopulation.hit:
               _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.VALUES_TT_POPULATION));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_POPULATION,null,GalaxyModel.stationData.stationResource.population));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_POPULATION_BUSY,null,GalaxyModel.stationData.stationResource.populationInUse));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_AVAILABLE,null,GalaxyModel.stationData.stationResource.freePopulation));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               this.showResourceInfoToolTip(_loc3_,this.ressourcePanel.itemPopulation);
               break;
            case this.ressourcePanel.itemUnits.hit:
               _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.BUILDMENU_TT_TAB_MILITARY));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.VALUES_TT_TOTAL_UNIT_CAPACITY,null,GalaxyModel.stationData.stationResource.unitStorage));
               if(GalaxyModel.constructedUnitsData.allAmountUnitsSize <= GalaxyModel.stationData.stationResource.unitStorage)
               {
                  _loc5_ = String(GalaxyModel.constructedUnitsData.allAmountUnitsSize);
               }
               else
               {
                  _loc5_ = String(GalaxyModel.stationData.stationResource.unitStorage + " (+ " + (GalaxyModel.constructedUnitsData.allAmountUnitsSize - GalaxyModel.stationData.stationResource.unitStorage) + ")");
               }
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_STORAGE_OCCUPIED,null,_loc5_));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_STORAGE_AVAILABLE,null,Math.max(0,GalaxyModel.stationData.stationResource.unitStorage - GalaxyModel.constructedUnitsData.sizeOfAllUnits)));
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_INCONSTRUCTION,null,GalaxyModel.unitConstructionList.unitAmountInConstruction));
               _loc4_.push(new DynamicToolTipElementPlaceHolder());
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_MILITARY_QUANTITY,null,GalaxyModel.constructedUnitsData.allAmountUnits));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               this.showResourceInfoToolTip(_loc3_,this.ressourcePanel.itemUnits);
         }
      }
      
      private function showResourceInfoToolTip(param1:GalaxyTooltipVO, param2:DisplayObject) : void
      {
         layoutManager.tooltipManager.showAdvancedTooltip(param1,param2);
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      protected function get ressourcePanel() : ResourcePanel
      {
         return disp as ResourcePanel;
      }
   }
}

