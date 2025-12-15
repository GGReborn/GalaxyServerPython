package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.BoostWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.HealthWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.IGalaxyWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.ProductionWoValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.SpeedWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.StorageWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.TransportWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.WeaponFireRateComponent;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.XPComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyWOValueComponent extends GalaxyFlashUIComponent
   {
      
      protected const MAXVALUES:int = 6;
      
      protected const ICON_MAX_WIDTH:Number = 18;
      
      protected var _valueAmount:int;
      
      private var _hasModules:Boolean;
      
      private var _highLiteModuleBoostValues:Boolean;
      
      private var _values:Vector.<GalaxyWOValueVO>;
      
      public function GalaxyWOValueComponent(param1:MovieClip)
      {
         super(param1);
         param1.mouseChildren = true;
         param1.mouseEnabled = true;
      }
      
      public function set highLiteModuleBoostValues(param1:Boolean) : void
      {
         this._highLiteModuleBoostValues = param1;
      }
      
      public function get values() : Vector.<GalaxyWOValueVO>
      {
         return this._values;
      }
      
      public function get hasModules() : Boolean
      {
         return this._hasModules;
      }
      
      public function set hasModules(param1:Boolean) : void
      {
         this._hasModules = param1;
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:GalaxyTooltipVO = null;
         super.onMouseOver(param1);
         if(param1.target is WOValueComponentItem && Boolean(param1.target.toolTipProperties))
         {
            _loc2_ = param1.target as MovieClip;
            _loc3_ = new GalaxyTooltipVO();
            _loc3_.advancedTooltipProperties = _loc2_.toolTipProperties;
            _loc3_.advancedTooltipID = GalaxyIconElementToolTip.NAME;
            layoutManager.tooltipManager.showAdvancedTooltip(_loc3_,param1.target as DisplayObject);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         if(param1.target is WOValueComponentItem)
         {
            layoutManager.tooltipManager.hideAdvancedTooltip();
         }
         super.onMouseOut(param1);
      }
      
      public function addSeperateValue(param1:GalaxyWorldObjectVO, param2:GalaxyWOValueVO) : void
      {
         this._values.push(param2);
         this.setValues(param1);
      }
      
      public function setValues(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:GalaxyIconAdvancedToolTipProperties = null;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc8_:WOValueXPComponentItem = null;
         this._valueAmount = this.values.length;
         _loc2_ = 0;
         while(_loc2_ < this._valueAmount)
         {
            _loc4_ = this.component.getChildByName("v" + _loc2_) as MovieClip;
            _loc4_.mouseChildren = false;
            _loc4_.mouseEnabled = true;
            if(this.values[_loc2_].icon)
            {
               (_loc4_.iconHolder as GoodgameMovieClip).scaleX = (_loc4_.iconHolder as GoodgameMovieClip).scaleY = 1;
               (_loc4_.iconHolder as GoodgameMovieClip).replaceIcon(this.values[_loc2_].icon);
               _loc4_.iconHolder.toolTipText = this.values[_loc2_].type;
               _loc4_.iconHolder.mouseChildren = false;
               _loc4_.iconHolder.mouseEnabled = true;
               _loc6_ = this.ICON_MAX_WIDTH / (_loc4_.iconHolder as GoodgameMovieClip).width;
               (_loc4_.iconHolder as GoodgameMovieClip).scaleX = (_loc4_.iconHolder as GoodgameMovieClip).scaleY = _loc6_;
            }
            if(param1.type != GalaxyWorldObjectCreator.TYPE_DECORATION)
            {
               this.values[_loc2_].value = Math.round(this.values[_loc2_].value);
            }
            this.setValueText(_loc4_.txt_value,this.values[_loc2_]);
            if(this._highLiteModuleBoostValues && this.values[_loc2_].moduleBoost > 0)
            {
               _loc4_.txt_value.textColor = Constants_Basic.POS_VALUE_COLOR;
            }
            if(_loc4_.txt_type)
            {
               textfieldManager.saveAndSetText(_loc4_.txt_type,this.values[_loc2_].type);
            }
            _loc4_.visible = true;
            _loc5_ = new GalaxyIconAdvancedToolTipProperties(this.values[_loc2_]);
            _loc5_.level = this.getLevelOfVO(param1);
            _loc4_.toolTipProperties = _loc5_;
            _loc2_++;
         }
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:XPComponent = param1.getComponent(XPComponent.TYPE) as XPComponent;
         if(_loc3_)
         {
            _loc7_ = _loc3_.xp;
            _loc8_ = this.component.xp;
            if(_loc8_)
            {
               _loc8_.visible = true;
               textfieldManager.setText(_loc8_.txt_value,_loc7_.toString());
               (_loc8_.iconHolder as GoodgameMovieClip).replaceIcon(Icon_XP);
               _loc8_.iconHolder.mouseChildren = false;
               _loc8_.iconHolder.toolTipText = Constants_XML_Ids.VALUES_TT_XP_REWARD;
               _loc8_.y = this._valueAmount * (_loc4_.height + 1);
            }
         }
      }
      
      public function set gainXPValue(param1:int) : void
      {
         var _loc2_:WOValueXPComponentItem = this.component.xp;
         if(_loc2_)
         {
            if(param1 > 0)
            {
               _loc2_.visible = true;
               textfieldManager.setText(_loc2_.txt_value,param1.toString());
            }
            else
            {
               _loc2_.visible = false;
            }
         }
      }
      
      protected function setValueText(param1:TextField, param2:GalaxyWOValueVO) : void
      {
         if(param2.isPercentageValue)
         {
            textfieldManager.saveAndSetText(param1,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[Math.round(param2.value)]);
         }
         else if(param2.isHourlyValue)
         {
            textfieldManager.saveAndSetText(param1,Constants_XML_Ids.VALUES_TT_PRODUCTION_RESOURCE_VALUE,[Math.round(param2.value)]);
         }
         else
         {
            textfieldManager.setText(param1,Math.round(param2.value).toString());
         }
      }
      
      public function addValues(param1:GalaxyWorldObjectVO) : void
      {
         this.hasModules = param1.getComponent(ModulesComponent.TYPE) != null;
         this.clearValues();
         this._values = this.collectValues(param1);
         this.setValues(param1);
      }
      
      protected function getLevelOfVO(param1:GalaxyWorldObjectVO) : int
      {
         var _loc2_:LevelComponent = param1.getComponent(LevelComponent.TYPE) as LevelComponent;
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return -1;
      }
      
      protected function collectValues(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWOValueVO>
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc4_:IGalaxyWOValueVOCreator = null;
         var _loc2_:Vector.<GalaxyWOValueVO> = new Vector.<GalaxyWOValueVO>();
         _loc4_ = new HealthWOValueVOCreator();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         _loc4_ = new ProductionWoValueVOCreator();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         _loc4_ = new StorageWOValueVOCreator();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         _loc4_ = new WeaponFireRateComponent();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         _loc4_ = new SpeedWOValueVOCreator();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         _loc4_ = new BoostWOValueVOCreator();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         _loc4_ = new TransportWOValueVOCreator();
         _loc3_ = _loc4_.createWOValueVO(param1);
         this.addValue(_loc3_,_loc2_);
         return _loc2_;
      }
      
      private function addValue(param1:GalaxyWOValueVO, param2:Vector.<GalaxyWOValueVO>) : void
      {
         if(param1)
         {
            param2.push(param1);
         }
      }
      
      private function clearValues() : void
      {
         var _loc3_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.MAXVALUES)
         {
            _loc3_ = this.component.getChildByName("v" + _loc1_) as MovieClip;
            textfieldManager.setText(_loc3_.txt_value,"");
            if(_loc3_.txt_type)
            {
               textfieldManager.setText(_loc3_.txt_type,"");
            }
            _loc3_.visible = false;
            _loc3_.toolTipProperties = null;
            _loc1_++;
         }
         var _loc2_:WOValueXPComponentItem = this.component.xp;
         if(_loc2_)
         {
            textfieldManager.setText(_loc2_.txt_value,"");
            _loc2_.visible = false;
            _loc2_.toolTipProperties = null;
         }
      }
      
      protected function get component() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function get valueAmount() : int
      {
         return this._valueAmount;
      }
   }
}

