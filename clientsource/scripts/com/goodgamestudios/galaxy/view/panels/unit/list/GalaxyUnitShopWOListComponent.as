package com.goodgamestudios.galaxy.view.panels.unit.list
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicWOListComponent;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightTextRed;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AvailabilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.misc.VectorSortHelper;
   import com.goodgamestudios.signal.IntSignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyUnitShopWOListComponent extends BasicWOListComponent
   {
      
      private const MAX_WIDTH:int = 50;
      
      private const MAX_HEIGHT:int = 40;
      
      public var fillUnitSignal:IntSignal = new IntSignal();
      
      private const ITEMSPERPAGE:int = 10;
      
      private var unitVODelegators:Dictionary;
      
      private var selectedUnitindex:int;
      
      private const ITEMLABEL_INIT:int = 1;
      
      private const ITEMLABEL_OVER:int = 2;
      
      private const ITEMLABEL_SELECT:int = 3;
      
      private const ITEMLABEL_LOCKED:int = 4;
      
      public function GalaxyUnitShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
         this.unitVODelegators = new Dictionary(true);
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return list["i" + param1] as UnitShopItem;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         var _loc3_:AvailabilityComponent = param2.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
         var _loc4_:BaseDefinitionComponent = param2.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         param1.buttonMode = param1.useHandCursor = true;
         var _loc5_:* = param2.name + "_" + param2.type + "_Preview";
         WodPicHelper.addWodPicWithClassName(_loc5_,param1.mc_contentHolder.mc_content,this.maxWidth,this.maxHeight);
         param1.toolTipText = null;
         param1.mouseChildren = false;
         this.unitVODelegators[param2.wodId] = param2;
         param1.gotoAndStop(this.ITEMLABEL_INIT);
         if(_loc3_.hasToBeResearched)
         {
            param1.gotoAndStop(this.ITEMLABEL_LOCKED);
            var _loc6_:Number = GalaxyModel.stationData.stationResource.unitStorage;
            if(_loc6_ == 0)
            {
               param1.gotoAndStop(this.ITEMLABEL_LOCKED);
            }
            return;
         }
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc1_:String = currentCategory.toLowerCase();
         if(!GalaxyModel.unitShopData[_loc1_])
         {
            return null;
         }
         var _loc2_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.worldObjectData.getAvailableItems(GalaxyModel.researchData.researchedUnits,GalaxyModel.unitShopData[_loc1_]);
         VectorSortHelper.sort(_loc2_,sortShopItems);
         return _loc2_;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:UnitShopItem = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:AvailabilityComponent = null;
         var _loc6_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc7_:int = 0;
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         if(param1.target is UnitShopItem)
         {
            _loc2_ = param1.target as UnitShopItem;
            _loc3_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc2_.wodId) as GalaxyWorldObjectVO;
            _loc4_ = this.unitVODelegators[_loc2_.wodId];
            _loc5_ = _loc4_.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
            if(!_loc5_.hasToBeResearched)
            {
               _loc6_ = this.getFilteredShopList();
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  if(_loc6_[_loc7_].wodId == _loc3_.wodId)
                  {
                     this.fillUnitSignal.signal(_loc7_);
                     this.selectedUnitindex = _loc7_;
                     break;
                  }
                  _loc7_++;
               }
            }
            _loc3_.destroy();
         }
      }
      
      public function selectItem(param1:GalaxyWorldObjectVO) : void
      {
         var _loc3_:MovieClip = null;
         fillItemsByGroup();
         var _loc2_:int = 0;
         while(_loc2_ < this.itemsPerPage)
         {
            _loc3_ = this.getItem(_loc2_);
            if(_loc3_.wodId == param1.wodId && _loc3_.currentFrame != this.ITEMLABEL_LOCKED)
            {
               _loc3_.gotoAndStop(this.ITEMLABEL_SELECT);
            }
            _loc2_++;
         }
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
         var _loc2_:UnitShopItem = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:AvailabilityComponent = null;
         var _loc5_:BaseDefinitionComponent = null;
         var _loc6_:GalaxyTooltipVO = null;
         var _loc7_:Vector.<IDynamicToolTipElement> = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         if(param1.target is UnitShopItem)
         {
            _loc2_ = param1.target as UnitShopItem;
            _loc3_ = this.unitVODelegators[_loc2_.wodId];
            if(!_loc3_)
            {
               return;
            }
            _loc4_ = _loc3_.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
            _loc5_ = _loc3_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc6_ = new GalaxyTooltipVO();
            _loc6_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
            _loc7_ = new Vector.<IDynamicToolTipElement>();
            _loc8_ = _loc5_.baseID + Constants_XML_Ids.UNIT_NAME;
            _loc7_.push(new DynamicToolTipElementHeader(_loc8_));
            _loc9_ = _loc5_.baseID + Constants_XML_Ids.UNIT_SHORT_INFO;
            _loc7_.push(new DynamicToolTipElementRightText(_loc9_));
            if(_loc4_.hasToBeResearched)
            {
               _loc7_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING,[GalaxyModel.researchData.getRequiredTechLevelToUnlock(_loc3_.type.toUpperCase(),_loc3_.wodId)]));
               _loc6_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
            }
            else
            {
               _loc6_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
            }
            _loc6_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc7_);
            if(!this.selectedUnitindex == _loc2_.wodId && !_loc4_.hasToBeResearched)
            {
               _loc2_.gotoAndStop(this.ITEMLABEL_OVER);
            }
            layoutManager.tooltipManager.showAdvancedTooltip(_loc6_,_loc2_);
         }
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
         var _loc2_:UnitShopItem = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:AvailabilityComponent = null;
         if(param1.target is UnitShopItem)
         {
            _loc2_ = param1.target as UnitShopItem;
            _loc3_ = this.unitVODelegators[_loc2_.wodId];
            layoutManager.tooltipManager.hideAdvancedTooltip();
            if(!_loc3_)
            {
               return;
            }
            _loc4_ = _loc3_.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
            if(!this.selectedUnitindex == _loc2_.wodId && !_loc4_.hasToBeResearched)
            {
               _loc2_.gotoAndStop(this.ITEMLABEL_INIT);
            }
         }
      }
      
      override protected function get maxWidth() : int
      {
         return this.MAX_WIDTH;
      }
      
      override protected function get maxHeight() : int
      {
         return this.MAX_HEIGHT;
      }
      
      override protected function get itemsPerPage() : int
      {
         return this.ITEMSPERPAGE;
      }
   }
}

