package com.goodgamestudios.galaxy.view.panels.unit.list
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicWOListComponent;
   import com.goodgamestudios.galaxy.view.dialogs.unit.GalaxyUnitInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitStoragePanel;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyUnitAdvancedToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyUnitAdvancedToolTipPropertie;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AvailabilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import com.goodgamestudios.misc.VectorSortHelper;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyUnitStorageWOListComponent extends BasicWOListComponent
   {
      
      private var MAX_WIDTH:int = 80;
      
      private var MAX_HEIGHT:int = 80;
      
      private const ITEMSPERPAGE:int = 12;
      
      public function GalaxyUnitStorageWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         var _loc3_:AvailabilityComponent = param2.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
         var _loc4_:* = param2.name + "_" + param2.type + "_Preview";
         WodPicHelper.addWodPicWithClassName(_loc4_,param1.mc_contentHolder.mc_content,this.MAX_WIDTH,this.MAX_HEIGHT);
         var _loc5_:BaseDefinitionComponent = param2.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc6_:LevelComponent = param2.getComponent(LevelComponent.TYPE) as LevelComponent;
         textfieldManager.saveAndSetText(param1.txt_type,_loc5_.baseID + Constants_XML_Ids.UNIT_NAME);
         if(!_loc3_.hasToBeResearched)
         {
            textfieldManager.saveAndSetText(param1.txt_level,Constants_XML_Ids.TERMS_TT_STAGE,[String(_loc6_.level)]);
            param1.icon_Lock.visible = false;
            param1.toolTipText = null;
            param1.buttonMode = param1.useHandCursor = true;
         }
         else
         {
            textfieldManager.saveAndSetText(param1.txt_level,Constants_XML_Ids.UNITSTORAGE_COPY_UNIT_NAME_UNDEVELOPED);
            param1.icon_Lock.visible = true;
            param1.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING + GalaxyToolTipManager.ID_PARAM_SEPERATOR + GalaxyModel.researchData.getRequiredTechLevelToUnlock(param2.type.toUpperCase(),param2.wodId);
            param1.buttonMode = param1.useHandCursor = false;
         }
         var _loc7_:SizeComponent = param2.getComponent(SizeComponent.TYPE) as SizeComponent;
         var _loc8_:int = GalaxyModel.constructedUnitsData.getAmountByWodID(param2.wodId);
         var _loc9_:Number = _loc7_.size * _loc8_;
         textfieldManager.saveAndSetText(param1.txt_copy_inPossession,Constants_XML_Ids.TERMS_TT_TOTAL_ELEMENT_PROPERTY);
         textfieldManager.saveAndSetText(param1.txt_copy_useStorage,Constants_XML_Ids.UNITSTORAGE_COPY_UNITSTORAGE_OCCUPANCY);
         textfieldManager.setText(param1.txt_inPossession,String(_loc8_));
         textfieldManager.setText(param1.txt_useStorage,String(_loc9_));
         param1.mouseChildren = false;
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return list["v" + param1] as UnitStorageItem;
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc1_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.worldObjectData.getAvailableItems(GalaxyModel.researchData.researchedUnits,GalaxyModel.unitShopData[Constants_Basic.UNIT_CATEGORY_UNIT.toLowerCase()]);
         VectorSortHelper.sort(_loc1_,sortShopItems);
         return _loc1_;
      }
      
      override protected function get maxAvailablePage() : int
      {
         return int(this.getFilteredShopList.length / this.itemsPerPage);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:UnitStorageItem = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:AvailabilityComponent = null;
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         if(param1.target is UnitStorageItem)
         {
            _loc2_ = param1.target as UnitStorageItem;
            if(_loc2_.toolTipText != null)
            {
               return;
            }
            _loc3_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc2_.wodId) as GalaxyWorldObjectVO;
            _loc4_ = _loc3_.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
            if(!_loc4_.hasToBeResearched)
            {
               layoutManager.hidePanel(GalaxyUnitStoragePanel.NAME);
               layoutManager.showDialog(GalaxyUnitInfoDialog.NAME,new GalaxyWorldObjectDialogProperties(_loc3_));
            }
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:UnitStorageItem = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:GalaxyTooltipVO = null;
         var _loc5_:GalaxyUnitAdvancedToolTipPropertie = null;
         super.onMouseOver(param1);
         if(param1.target is UnitStorageItem)
         {
            _loc2_ = param1.target as UnitStorageItem;
            _loc3_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc2_.wodId) as GalaxyWorldObjectVO;
            _loc4_ = new GalaxyTooltipVO();
            _loc4_.advancedTooltipID = GalaxyUnitAdvancedToolTip.NAME;
            _loc5_ = new GalaxyUnitAdvancedToolTipPropertie(_loc3_);
            _loc4_.advancedTooltipProperties = _loc5_;
            layoutManager.tooltipManager.showAdvancedTooltip(_loc4_,_loc2_);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      protected function get storageList() : GalaxyUnitStorageList
      {
         return disp as GalaxyUnitStorageList;
      }
      
      override protected function get itemsPerPage() : int
      {
         return this.ITEMSPERPAGE;
      }
   }
}

