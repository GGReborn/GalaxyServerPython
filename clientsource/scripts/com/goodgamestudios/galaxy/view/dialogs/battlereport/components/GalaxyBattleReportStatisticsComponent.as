package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.adobe.utils.DictionaryUtil;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyBattleReportStatisticsComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyBattleReportStatisticsComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(param1.target is MovieClip)
         {
            this.showAdavancedTooltip(param1.target as MovieClip);
         }
      }
      
      private function showAdavancedTooltip(param1:MovieClip) : void
      {
         if(param1.ttvo)
         {
            layoutManager.tooltipManager.showAdvancedTooltip(param1.ttvo,param1);
         }
      }
      
      public function setContent(param1:GalaxyBattleLogData, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         for each(_loc3_ in param1.destroyedUnits)
         {
            _loc4_ += _loc3_;
         }
         _loc5_ = 0;
         for each(_loc3_ in param1.destroyedBuildings)
         {
            _loc5_ += _loc3_;
         }
         if(param2)
         {
            textfieldManager.saveAndSetText(this.statisticsComponent.txt_destryoed_items_top,Constants_XML_Ids.TERMS_DESTROYED_BUILDINGS);
            textfieldManager.setText(this.statisticsComponent.txt_destryoed_value_top,String(_loc5_));
            this.createDestroyedBuildingsToolTipVO(this.statisticsComponent.icon_info_detryoed_items_top,param1.destroyedBuildings,true);
            this.statisticsComponent.iconHolder1.clear();
            this.statisticsComponent.iconHolder1.replaceIcon(IconBuildingDestroyed);
            this.statisticsComponent.iconHolder1.getChildAt(0).scaleX = this.statisticsComponent.iconHolder1.getChildAt(0).scaleY = 1.2;
            textfieldManager.setText(this.statisticsComponent.txt_destryoed_value_down,String(_loc4_));
            textfieldManager.saveAndSetText(this.statisticsComponent.txt_destryoed_items_down,Constants_XML_Ids.TERMS_LOST_UNITS);
            this.createDestroyedUnitsToolTipVO(this.statisticsComponent.icon_info_detryoed_items_down,param1.destroyedUnits,param1.usedUnits,true);
            this.statisticsComponent.iconHolder2.clear();
            this.statisticsComponent.iconHolder2.replaceIcon(IconUnitsLost);
            this.statisticsComponent.iconHolder2.getChildAt(0).scaleX = this.statisticsComponent.iconHolder2.getChildAt(0).scaleY = 1.2;
         }
         else
         {
            textfieldManager.setText(this.statisticsComponent.txt_destryoed_value_top,String(_loc4_));
            textfieldManager.saveAndSetText(this.statisticsComponent.txt_destryoed_items_top,Constants_XML_Ids.TERMS_DESTROYED_UNITS);
            this.createDestroyedUnitsToolTipVO(this.statisticsComponent.icon_info_detryoed_items_top,param1.destroyedUnits,param1.usedUnits,false);
            this.statisticsComponent.iconHolder1.clear();
            this.statisticsComponent.iconHolder1.replaceIcon(IconUnitsDestroyed);
            this.statisticsComponent.iconHolder1.getChildAt(0).scaleX = this.statisticsComponent.iconHolder1.getChildAt(0).scaleY = 1.2;
            textfieldManager.setText(this.statisticsComponent.txt_destryoed_value_down,String(_loc5_));
            textfieldManager.saveAndSetText(this.statisticsComponent.txt_destryoed_items_down,Constants_XML_Ids.TERMS_LOST_BUILDINGS);
            this.createDestroyedBuildingsToolTipVO(this.statisticsComponent.icon_info_detryoed_items_down,param1.destroyedBuildings,false);
            this.statisticsComponent.iconHolder2.clear();
            this.statisticsComponent.iconHolder2.replaceIcon(IconBuildingLost);
            this.statisticsComponent.iconHolder2.getChildAt(0).scaleX = this.statisticsComponent.iconHolder2.getChildAt(0).scaleY = 1.2;
         }
         this.applyColor(this.statisticsComponent.iconHolder1.getChildAt(0));
         this.applyColor(this.statisticsComponent.iconHolder2.getChildAt(0));
      }
      
      private function applyColor(param1:DisplayObject) : void
      {
         var _loc2_:ColorMatrix = new ColorMatrix();
         _loc2_.colorize(8758,1);
         param1.filters = [_loc2_.filter];
      }
      
      protected function createDestroyedUnitsToolTipVO(param1:MovieClip, param2:Dictionary, param3:Dictionary = null, param4:Boolean = false) : void
      {
         var _loc8_:GalaxyWorldObjectVO = null;
         var _loc9_:BaseDefinitionComponent = null;
         var _loc10_:int = 0;
         var _loc11_:* = undefined;
         if(DictionaryUtil.getKeys(param2).length == 0 && DictionaryUtil.getKeys(param3).length == 0)
         {
            param1.toolTipText = this.getNoneUnitToolTip(param4);
            param1.ttvo = null;
            return;
         }
         var _loc5_:Dictionary = new Dictionary();
         var _loc6_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc6_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc7_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc7_.push(new DynamicToolTipElementHeader(this.getUnitsToolTipHeader(param4)));
         for(_loc11_ in param2)
         {
            _loc8_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc11_) as GalaxyWorldObjectVO;
            _loc9_ = _loc8_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc10_ = _loc9_.baseID;
            if(DictionaryUtil.containsKey(_loc5_,_loc10_))
            {
               _loc5_[_loc10_] += param2[_loc11_];
            }
            else
            {
               _loc5_[_loc10_] = param2[_loc11_];
            }
            _loc8_.destroy();
         }
         if(DictionaryUtil.getKeys(param3).length > 0)
         {
            this.addDetaileldElements(_loc7_,_loc5_,param3);
         }
         else
         {
            this.addStandardElements(_loc7_,_loc5_);
         }
         _loc6_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc7_);
         _loc6_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param1.toolTipText = null;
         param1.ttvo = _loc6_;
      }
      
      private function addStandardElements(param1:Vector.<IDynamicToolTipElement>, param2:Dictionary) : void
      {
         var _loc3_:* = undefined;
         for(_loc3_ in param2)
         {
            param1.push(new DynamicToolTipElementFull(_loc3_ + Constants_XML_Ids.UNIT_NAME,null,param2[_loc3_]));
         }
      }
      
      private function addDetaileldElements(param1:Vector.<IDynamicToolTipElement>, param2:Dictionary, param3:Dictionary) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         for(_loc6_ in param3)
         {
            _loc5_ = param2[_loc6_] ? int(param2[_loc6_]) : 0;
            _loc4_ = GalaxyModel.languageData.getTextById(GenericTextIds.VALUE_PROPORTIONAL_VALUE,[_loc5_,param3[_loc6_]]);
            param1.push(new DynamicToolTipElementFull(_loc6_ + Constants_XML_Ids.UNIT_NAME,null,_loc4_));
         }
      }
      
      protected function createDestroyedBuildingsToolTipVO(param1:MovieClip, param2:Dictionary, param3:Boolean) : void
      {
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:BaseDefinitionComponent = null;
         var _loc9_:int = 0;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         if(DictionaryUtil.getKeys(param2).length < 1)
         {
            param1.toolTipText = this.getNoneBuildingToolTip(param3);
            param1.ttvo = null;
            return;
         }
         var _loc4_:Dictionary = new Dictionary();
         var _loc5_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc5_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc6_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc6_.push(new DynamicToolTipElementHeader(this.getBuildingsToolTipHeader(param3)));
         for(_loc10_ in param2)
         {
            _loc7_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc10_) as GalaxyWorldObjectVO;
            if(_loc7_ != null)
            {
               _loc8_ = _loc7_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc9_ = _loc8_.baseID;
               if(DictionaryUtil.containsKey(_loc4_,_loc9_))
               {
                  _loc4_[_loc9_] += param2[_loc10_];
               }
               else
               {
                  _loc4_[_loc9_] = param2[_loc10_];
               }
               _loc7_.destroy();
            }
         }
         for(_loc11_ in _loc4_)
         {
            _loc6_.push(new DynamicToolTipElementFull(_loc11_ + Constants_XML_Ids.BUILDING_NAME,null,_loc4_[_loc11_]));
         }
         _loc5_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc6_);
         _loc5_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param1.toolTipText = null;
         param1.ttvo = _loc5_;
      }
      
      private function getBuildingsToolTipHeader(param1:Boolean) : String
      {
         if(param1)
         {
            return Constants_XML_Ids.TERMS_DESTROYED_BUILDINGS;
         }
         return Constants_XML_Ids.TERMS_LOST_BUILDINGS;
      }
      
      private function getUnitsToolTipHeader(param1:Boolean) : String
      {
         if(param1)
         {
            return Constants_XML_Ids.TERMS_LOST_UNITS;
         }
         return Constants_XML_Ids.TERMS_DESTROYED_UNITS;
      }
      
      private function getNoneBuildingToolTip(param1:Boolean) : String
      {
         if(param1)
         {
            return Constants_XML_Ids.COMBATLOG_TT_DESTROYED_BUILDINGS_NONE;
         }
         return Constants_XML_Ids.COMBATLOG_TT_LOST_BUILDINGS_NONE;
      }
      
      private function getNoneUnitToolTip(param1:Boolean) : String
      {
         if(param1)
         {
            return Constants_XML_Ids.COMBATLOG_TT_LOST_UNITS_NONE;
         }
         return Constants_XML_Ids.COMBATLOG_TT_DESTROYED_UNITS_NONE;
      }
      
      private function get statisticsComponent() : BattleReportStatisticsComponent
      {
         return disp as BattleReportStatisticsComponent;
      }
   }
}

