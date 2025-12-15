package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyWOValueAmmoCompareComponent extends GalaxyWOValueAmmoComponent
   {
      
      private var _valueAmount:int;
      
      public function GalaxyWOValueAmmoCompareComponent(param1:MovieClip)
      {
         super(param1);
      }
      
      public function addCompareValues(param1:GalaxyWorldObjectVO, param2:GalaxyWOValueVO, param3:GalaxyWorldObjectVO, param4:GalaxyWOValueVO) : void
      {
         var _loc6_:GalaxyIconAdvancedToolTipProperties = null;
         var _loc8_:Vector.<GalaxyWOValueVO> = null;
         var _loc9_:WOValueCompareComponentItem = null;
         var _loc10_:Number = NaN;
         this.clearValues();
         var _loc5_:Vector.<GalaxyWOValueVO> = collectValues(param1,param2);
         if(param3)
         {
            _loc8_ = collectValues(param3,param4);
            this._valueAmount = _loc8_.length;
         }
         else
         {
            this._valueAmount = _loc5_.length;
         }
         var _loc7_:int = 0;
         while(_loc7_ < this._valueAmount)
         {
            _loc9_ = component.getChildByName("v" + _loc7_) as WOValueCompareComponentItem;
            _loc9_.mouseChildren = true;
            _loc9_.mouseEnabled = true;
            if(_loc5_[_loc7_].icon)
            {
               (_loc9_.iconHolder as GoodgameMovieClip).scaleX = (_loc9_.iconHolder as GoodgameMovieClip).scaleY = 1;
               _loc6_ = new GalaxyIconAdvancedToolTipProperties(_loc5_[_loc7_]);
               _loc6_.level = getLevelOfVO(param1);
               _loc9_.rollOverCurrent.toolTipProperties = _loc6_;
               _loc9_.rollOverCurrent.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
               _loc9_.rollOverCurrent.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
               _loc9_.iconHolder.replaceIcon(_loc5_[_loc7_].icon);
               _loc10_ = ICON_MAX_WIDTH / (_loc9_.iconHolder as GoodgameMovieClip).width;
               (_loc9_.iconHolder as GoodgameMovieClip).scaleX = (_loc9_.iconHolder as GoodgameMovieClip).scaleY = _loc10_;
            }
            setValueText(_loc9_.txt_value,_loc5_[_loc7_]);
            if(param3)
            {
               setValueText(_loc9_.txt_valueCompare,_loc8_[_loc7_]);
               _loc6_ = new GalaxyIconAdvancedToolTipProperties(_loc8_[_loc7_]);
               _loc6_.level = getLevelOfVO(param3);
               _loc9_.rollOverCompare.toolTipProperties = _loc6_;
               _loc9_.rollOverCompare.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
               _loc9_.rollOverCompare.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
               _loc9_.compareArrow.visible = true;
               if(_loc8_[_loc7_].value > _loc5_[_loc7_].value)
               {
                  _loc9_.compareArrow.gotoAndStop(2);
               }
               else
               {
                  _loc9_.compareArrow.gotoAndStop(1);
               }
            }
            else
            {
               _loc9_.compareArrow.visible = false;
            }
            _loc9_.visible = true;
            _loc7_++;
         }
      }
      
      private function onRollOverValue(param1:MouseEvent) : void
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
      
      private function onRollOutValue(param1:MouseEvent) : void
      {
         if(param1.target is MovieClip)
         {
            layoutManager.tooltipManager.hideAdvancedTooltip();
         }
         super.onMouseOut(param1);
      }
      
      private function clearValues() : void
      {
         var _loc3_:WOValueCompareComponentItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < MAXVALUES)
         {
            _loc3_ = component.getChildByName("v" + _loc1_) as WOValueCompareComponentItem;
            _loc3_.rollOverCompare.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
            _loc3_.rollOverCompare.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
            _loc3_.rollOverCurrent.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
            _loc3_.rollOverCurrent.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
            _loc3_.iconHolder.clear();
            textfieldManager.setText(component.txt_currentLevel,"");
            textfieldManager.setText(component.txt_compareLevel,"");
            textfieldManager.setText(_loc3_.txt_value,"");
            textfieldManager.setText(_loc3_.txt_valueCompare,"");
            _loc3_.visible = false;
            _loc1_++;
         }
         var _loc2_:WOValueXPComponentItem = component.xp;
         if(_loc2_)
         {
            textfieldManager.setText(_loc2_.txt_value,"");
            _loc2_.visible = false;
            _loc2_.toolTipProperties = null;
         }
      }
   }
}

