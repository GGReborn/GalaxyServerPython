package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.AmmoDamageWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.AmmoRangeWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.AmmoTargetWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.IGalaxyWOValueVOCreator;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyWOValueAmmoComponent extends GalaxyFlashUIComponent
   {
      
      protected const MAXVALUES:int = 3;
      
      protected const ICON_MAX_WIDTH:Number = 18;
      
      private var _valueAmount:int;
      
      private var _values:Vector.<GalaxyWOValueVO>;
      
      public function GalaxyWOValueAmmoComponent(param1:MovieClip)
      {
         super(param1);
         param1.mouseChildren = true;
         param1.mouseEnabled = true;
      }
      
      public function get values() : Vector.<GalaxyWOValueVO>
      {
         return this._values;
      }
      
      public function addValues(param1:GalaxyWorldObjectVO, param2:GalaxyWOValueVO) : void
      {
         this.clearValues();
         this._values = this.collectValues(param1,param2);
         this.setValues(param1);
      }
      
      private function setValues(param1:GalaxyWorldObjectVO) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:GalaxyIconAdvancedToolTipProperties = null;
         var _loc5_:Number = NaN;
         this._valueAmount = this.values.length;
         var _loc2_:int = 0;
         while(_loc2_ < this._valueAmount)
         {
            _loc3_ = this.component.getChildByName("v" + _loc2_) as MovieClip;
            _loc3_.mouseChildren = false;
            _loc3_.mouseEnabled = true;
            if(this.values[_loc2_].icon)
            {
               (_loc3_.iconHolder as GoodgameMovieClip).scaleX = (_loc3_.iconHolder as GoodgameMovieClip).scaleY = 1;
               (_loc3_.iconHolder as GoodgameMovieClip).replaceIcon(this.values[_loc2_].icon);
               _loc3_.iconHolder.toolTipText = this.values[_loc2_].type;
               _loc3_.iconHolder.mouseChildren = false;
               _loc3_.iconHolder.mouseEnabled = true;
               _loc5_ = this.ICON_MAX_WIDTH / (_loc3_.iconHolder as GoodgameMovieClip).width;
               (_loc3_.iconHolder as GoodgameMovieClip).scaleX = (_loc3_.iconHolder as GoodgameMovieClip).scaleY = _loc5_;
            }
            this.setValueText(_loc3_.txt_value,this.values[_loc2_]);
            if(_loc3_.txt_type)
            {
               textfieldManager.saveAndSetText(_loc3_.txt_type,this.values[_loc2_].type);
            }
            _loc3_.visible = true;
            _loc4_ = new GalaxyIconAdvancedToolTipProperties(this.values[_loc2_]);
            _loc4_.level = this.getLevelOfVO(param1);
            _loc3_.toolTipProperties = _loc4_;
            _loc2_++;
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
      
      protected function getLevelOfVO(param1:GalaxyWorldObjectVO) : int
      {
         var _loc2_:LevelComponent = param1.getComponent(LevelComponent.TYPE) as LevelComponent;
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return -1;
      }
      
      protected function collectValues(param1:GalaxyWorldObjectVO, param2:GalaxyWOValueVO) : Vector.<GalaxyWOValueVO>
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc5_:IGalaxyWOValueVOCreator = null;
         var _loc3_:Vector.<GalaxyWOValueVO> = new Vector.<GalaxyWOValueVO>();
         _loc5_ = new AmmoDamageWOValueVOCreator();
         (_loc5_ as AmmoDamageWOValueVOCreator).addModuleDamageWOValueVO(param2);
         _loc4_ = _loc5_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc3_);
         _loc5_ = new AmmoRangeWOValueVOCreator();
         _loc4_ = _loc5_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc3_);
         _loc5_ = new AmmoTargetWOValueVOCreator();
         _loc4_ = _loc5_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc3_);
         return _loc3_;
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
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.MAXVALUES)
         {
            _loc2_ = this.component.getChildByName("v" + _loc1_) as MovieClip;
            textfieldManager.setText(_loc2_.txt_value,"");
            if(_loc2_.txt_type)
            {
               textfieldManager.setText(_loc2_.txt_type,"");
            }
            _loc2_.visible = false;
            _loc2_.toolTipProperties = null;
            _loc1_++;
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:GalaxyTooltipVO = null;
         super.onMouseOver(param1);
         if(param1.target is MovieClip && Boolean(param1.target.toolTipProperties))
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
         if(param1.target is MovieClip && Boolean(param1.target.toolTipProperties))
         {
            layoutManager.tooltipManager.hideAdvancedTooltip();
         }
         super.onMouseOut(param1);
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

