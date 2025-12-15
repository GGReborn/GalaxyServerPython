package com.goodgamestudios.galaxy.view.components.wolist
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueResourceComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightTextRed;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpecialAbilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   
   public class GalaxyModuleWOListComponent extends BasicWOListComponent
   {
      
      private const ITEMSPERPAGE:int = 6;
      
      private const COSTS_LAYER_SINGLE_TWEEN_BASIC:int = 1;
      
      private const COSTS_LAYER_SINGLE_TWEEN_STEP:int = 23;
      
      private const COSTS_LAYER_DEFAULT_POS_Y:int = 20;
      
      private const MODULEITEMFILTER:GlowFilter = new GlowFilter(0,1,9,9,1);
      
      private var itemFilter:ColorMatrix = new ColorMatrix();
      
      public var onItemClickSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public function GalaxyModuleWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.costsData.primeOfferStartedSignal.add(fillItemsByGroup);
         GalaxyModel.costsData.primeOfferEndedSignal.add(fillItemsByGroup);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.costsData.primeOfferStartedSignal.remove(fillItemsByGroup);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(fillItemsByGroup);
         super.removeEventsOnHide();
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc3_:String = null;
         var _loc12_:ShopComponent = null;
         var _loc13_:BoostComponent = null;
         var _loc14_:ResearchComponent = null;
         var _loc15_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc16_:GalaxyWorldObjectVO = null;
         var _loc17_:LevelComponent = null;
         var _loc18_:int = 0;
         var _loc19_:GalaxyWorldObjectVO = null;
         var _loc20_:BaseDefinitionComponent = null;
         super.initItem(param1,param2);
         var _loc4_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc4_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc4_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc5_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         param1.enabled = true;
         var _loc6_:StringComponent = param2.getComponent(StringComponent.TYPE) as StringComponent;
         _loc3_ = _loc6_.objectName;
         var _loc7_:GalaxyWOValueVO = GalaxyModel.moduleData.getModuleValues(param2);
         _loc5_.push(new DynamicToolTipElementHeader(_loc6_.textId + Constants_XML_Ids.MODULE_NAME));
         _loc5_.push(new DynamicToolTipElementRightText(_loc6_.textId + Constants_XML_Ids.MODULE_SHORT_INFO,[_loc7_.value]));
         param1.mouseChildren = false;
         param1.buttonMode = param1.useHandCursor = true;
         this.itemFilter.reset();
         var _loc8_:Boolean = GalaxyModel.moduleData.moduleIsBought(param2.wodId);
         var _loc9_:Boolean = GalaxyModel.researchData.isModuleResearched(param2.type,param2.wodId);
         param1.iconHolder.replaceIcon(_loc7_.icon);
         param1.iconHolder.scaleX = param1.iconHolder.scaleY = 3.6;
         param1.bought.visible = _loc8_;
         param1.icon_Lock.visible = !_loc9_;
         var _loc10_:GalaxyWOValueResourceComponent = new GalaxyWOValueResourceComponent(param1.costLayer.costs,3);
         _loc10_.addValues(param2,1);
         param1.costLayer.tweenYValue = _loc10_.countValues * this.COSTS_LAYER_SINGLE_TWEEN_STEP;
         param1.costLayer.y = this.COSTS_LAYER_DEFAULT_POS_Y;
         var _loc11_:SpecialAbilityComponent = param2.getComponent(SpecialAbilityComponent.TYPE) as SpecialAbilityComponent;
         if(_loc11_)
         {
            param1.band.visible = false;
            textfieldManager.registerTextField(param1.txt_value,new TextVO(""));
         }
         else
         {
            _loc13_ = param2.getComponent(BoostComponent.TYPE) as BoostComponent;
            this.setValueText(param1,_loc7_.value,_loc13_);
         }
         if(_loc8_)
         {
            param1.enabled = false;
            _loc5_.push(new DynamicToolTipElementRightText(Constants_XML_Ids.PREMIUMSHOP_COPY_BOUGHT));
            _loc4_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
            param1.toolTipVO = _loc4_;
         }
         else if(_loc9_)
         {
            _loc5_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.MODULE_TT_ACTIVATE));
            _loc4_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
            param1.toolTipVO = _loc4_;
         }
         else
         {
            this.itemFilter.adjustSaturation(0.3);
            _loc15_ = GalaxyModel.researchData.getResearchItems(param2.type.toLowerCase());
            for each(_loc16_ in _loc15_)
            {
               _loc14_ = _loc16_.getComponent(ResearchComponent.TYPE) as ResearchComponent;
               if(_loc14_.unlocksModuleID == param2.wodId)
               {
                  _loc17_ = _loc16_.getComponent(LevelComponent.TYPE) as LevelComponent;
                  _loc18_ = _loc17_.level;
                  _loc19_ = GalaxyModel.worldObjectData.createVObyWOD(_loc14_.unlocksWodID) as GalaxyWorldObjectVO;
                  _loc20_ = _loc19_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
                  if(_loc19_.group == GalaxyWorldObjectCreator.GROUP_BUILDING)
                  {
                     _loc3_ = _loc20_.baseID + Constants_XML_Ids.BUILDING_NAME;
                  }
                  else
                  {
                     _loc3_ = _loc20_.baseID + Constants_XML_Ids.UNIT_NAME;
                  }
                  _loc19_.destroy();
                  _loc5_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.MODULE_TT_INACTIVATE,[_loc3_,String(_loc18_)]));
                  _loc4_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
                  param1.toolTipVO = _loc4_;
                  param1.enabled = false;
                  break;
               }
            }
         }
         param1.iconHolder.filters = [this.itemFilter.filter];
         param1.specialIconHolder.clear();
         _loc12_ = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc12_.isPremiumOnly && GalaxyModel.costsData.primeOffer && !_loc8_ && !GalaxyModel.tutorialData.active)
         {
            param1.specialIconHolder.addChild(new GalaxyModel.costsData.primeOfferIcon() as MovieClip);
         }
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
         var _loc2_:ModuleItem = param1.target as ModuleItem;
         _loc2_.filters = [];
         _loc2_.bg.gotoAndStop(1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
         var _loc3_:Boolean = GalaxyModel.moduleData.moduleIsBought(_loc2_.wodId);
         if(!_loc3_)
         {
            GTweener.removeTweens(_loc2_.costLayer);
            GTweener.to(_loc2_.costLayer,0.3,{"y":this.COSTS_LAYER_DEFAULT_POS_Y});
         }
         super.onRollOutItem(param1);
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ModuleItem = param1.target as ModuleItem;
         _loc2_.filters = [this.MODULEITEMFILTER];
         _loc2_.bg.gotoAndStop(2);
         this.showTooltip(_loc2_.toolTipVO,param1.target as MovieClip);
         var _loc3_:Boolean = GalaxyModel.moduleData.moduleIsBought(_loc2_.wodId);
         if(!_loc3_)
         {
            GTweener.removeTweens(_loc2_.costLayer);
            _loc4_ = (this.COSTS_LAYER_SINGLE_TWEEN_BASIC + _loc2_.costLayer.tweenYValue) * -1;
            GTweener.to(_loc2_.costLayer,0.3,{"y":_loc4_});
         }
         super.onRollOverItem(param1);
      }
      
      private function showTooltip(param1:GalaxyTooltipVO, param2:MovieClip) : void
      {
         layoutManager.tooltipManager.showAdvancedTooltip(param1,param2);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.moduleList.txt_module_title,Constants_XML_Ids.MODULE_TITLE_MODULES);
      }
      
      private function setValueText(param1:MovieClip, param2:int, param3:BoostComponent = null) : void
      {
         param1.band.visible = true;
         if(Boolean(param3) && param3.boostValue > 0)
         {
            textfieldManager.saveAndSetText(param1.txt_value,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[Math.round(param2).toString()]);
         }
         else
         {
            textfieldManager.saveAndSetText(param1.txt_value,Constants_XML_Ids.VALUES_ADD_NUMERIC_VALUE,[Math.round(param2).toString()]);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleItem = null;
         var _loc3_:int = 0;
         var _loc4_:GalaxyWorldObjectVO = null;
         super.onClick(param1);
         if(param1.target is ModuleItem && (param1.target as ModuleItem).enabled == false)
         {
            return;
         }
         if(param1.target is ModuleItem)
         {
            _loc2_ = param1.target as ModuleItem;
            _loc3_ = int(_loc2_.wodId);
            _loc4_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.MODULES,_loc3_) as GalaxyWorldObjectVO;
            this.onItemClickSignal.signal(_loc4_);
         }
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return list["v" + param1] as ModuleItem;
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc1_:int = parseInt(currentCategory);
         return GalaxyModel.moduleData.findModulesForBaseId(_loc1_);
      }
      
      public function changeBaseId(param1:int) : void
      {
         currentCategory = param1.toString();
      }
      
      override protected function get maxAvailablePage() : int
      {
         return int(this.getFilteredShopList.length / this.itemsPerPage);
      }
      
      protected function get moduleList() : GalaxyWorldObjectInfoModuleList
      {
         return disp as GalaxyWorldObjectInfoModuleList;
      }
      
      override protected function get itemsPerPage() : int
      {
         return this.ITEMSPERPAGE;
      }
   }
}

