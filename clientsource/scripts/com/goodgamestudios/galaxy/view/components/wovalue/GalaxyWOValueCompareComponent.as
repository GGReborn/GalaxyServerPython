package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.XPComponent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyWOValueCompareComponent extends GalaxyWOValueComponent
   {
      
      public function GalaxyWOValueCompareComponent(param1:MovieClip)
      {
         super(param1);
      }
      
      public function addCompareValues(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : void
      {
         var _loc4_:Vector.<GalaxyWOValueVO> = null;
         var _loc5_:GalaxyIconAdvancedToolTipProperties = null;
         var _loc6_:int = 0;
         var _loc7_:XPComponent = null;
         var _loc8_:LevelComponent = null;
         var _loc9_:Vector.<GalaxyWOValueVO> = null;
         var _loc10_:WOValueCompareComponentItem = null;
         var _loc11_:Number = NaN;
         var _loc12_:int = 0;
         var _loc13_:WOValueXPComponentItem = null;
         var _loc14_:int = 0;
         this.hasModules = param1.getComponent(ModulesComponent.TYPE) != null;
         this.clearValues();
         var _loc3_:LevelComponent = param1.getComponent(LevelComponent.TYPE) as LevelComponent;
         _loc4_ = collectValues(param1);
         textfieldManager.saveAndSetText(this.component.txt_currentLevel,Constants_XML_Ids.TERMS_TT_STAGE,[_loc3_.level.toString()]);
         if(param2)
         {
            _loc8_ = param2.getComponent(LevelComponent.TYPE) as LevelComponent;
            param2.objectID = param1.objectID;
            _loc9_ = collectValues(param2);
            textfieldManager.saveAndSetText(this.component.txt_compareLevel,Constants_XML_Ids.TERMS_TT_STAGE,[_loc8_.level.toString()]);
            _valueAmount = _loc9_.length;
         }
         else
         {
            _valueAmount = _loc4_.length;
         }
         _loc6_ = 0;
         while(_loc6_ < _valueAmount)
         {
            _loc10_ = this.component.getChildByName("v" + _loc6_) as WOValueCompareComponentItem;
            _loc10_.mouseChildren = true;
            _loc10_.mouseEnabled = true;
            if(_loc4_[_loc6_].icon)
            {
               (_loc10_.iconHolder as GoodgameMovieClip).scaleX = (_loc10_.iconHolder as GoodgameMovieClip).scaleY = 1;
               _loc10_.iconHolder.toolTipText = _loc4_[_loc6_].type;
               _loc5_ = new GalaxyIconAdvancedToolTipProperties(_loc4_[_loc6_]);
               _loc5_.level = getLevelOfVO(param1);
               _loc10_.rollOverCurrent.toolTipProperties = _loc5_;
               _loc10_.rollOverCurrent.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
               _loc10_.rollOverCurrent.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
               _loc10_.iconHolder.replaceIcon(_loc4_[_loc6_].icon);
               _loc11_ = ICON_MAX_WIDTH / (_loc10_.iconHolder as GoodgameMovieClip).width;
               (_loc10_.iconHolder as GoodgameMovieClip).scaleX = (_loc10_.iconHolder as GoodgameMovieClip).scaleY = _loc11_;
            }
            setValueText(_loc10_.txt_value,_loc4_[_loc6_]);
            if(param2)
            {
               setValueText(_loc10_.txt_valueCompare,_loc9_[_loc6_]);
               _loc5_ = new GalaxyIconAdvancedToolTipProperties(_loc9_[_loc6_]);
               _loc5_.level = getLevelOfVO(param2);
               _loc10_.rollOverCompare.toolTipProperties = _loc5_;
               _loc10_.rollOverCompare.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
               _loc10_.rollOverCompare.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
               _loc10_.compareArrow.visible = true;
               if(_loc9_[_loc6_].value > _loc4_[_loc6_].value)
               {
                  _loc10_.compareArrow.gotoAndStop(2);
               }
               else
               {
                  _loc10_.compareArrow.gotoAndStop(1);
               }
            }
            else
            {
               _loc10_.compareArrow.visible = false;
            }
            _loc10_.visible = true;
            _loc6_++;
         }
         if(param2)
         {
            _loc7_ = param2.getComponent(XPComponent.TYPE) as XPComponent;
         }
         else
         {
            _loc7_ = param1.getComponent(XPComponent.TYPE) as XPComponent;
         }
         if(_loc7_)
         {
            _loc12_ = _loc7_.xp;
            _loc13_ = this.component.xp;
            _loc14_ = 18;
            if(_loc13_)
            {
               _loc13_.visible = true;
               textfieldManager.setText(_loc13_.txt_value,_loc12_.toString());
               (_loc13_.iconHolder as GoodgameMovieClip).replaceIcon(Icon_XP);
               _loc13_.iconHolder.mouseChildren = false;
               _loc13_.iconHolder.toolTipText = Constants_XML_Ids.VALUES_TT_XP_REWARD;
               _loc13_.y = _valueAmount * (_loc10_.height + 1) + _loc14_;
            }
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
            layoutManager.tooltipManager.showAdvancedTooltip(_loc3_,_loc2_);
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
            _loc3_ = this.component.getChildByName("v" + _loc1_) as WOValueCompareComponentItem;
            _loc3_.iconHolder.clear();
            _loc3_.rollOverCompare.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
            _loc3_.rollOverCompare.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
            _loc3_.rollOverCurrent.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverValue);
            _loc3_.rollOverCurrent.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutValue);
            textfieldManager.setText(this.component.txt_currentLevel,"");
            textfieldManager.setText(this.component.txt_compareLevel,"");
            textfieldManager.setText(_loc3_.txt_value,"");
            textfieldManager.setText(_loc3_.txt_valueCompare,"");
            _loc3_.visible = false;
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
      
      override protected function get component() : MovieClip
      {
         return disp as WOValueCompareComponent;
      }
   }
}

