package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import flash.display.DisplayObject;
   
   public class GalaxyIconElementToolTip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyIconElementToolTip";
      
      private static const ICON_MAX_SIZE:Number = 20;
      
      private const DEFAULT_HEIGHT:int = 52;
      
      public function GalaxyIconElementToolTip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:IDynamicToolTipElement = null;
         var _loc5_:DynamicToolTipElementFull = null;
         var _loc6_:IDynamicToolTipElement = null;
         var _loc7_:DynamicToolTipElementFull = null;
         var _loc8_:String = null;
         var _loc9_:DynamicToolTipElementFull = null;
         super.applyProperties();
         this.advancedToolTip.holder.clear();
         var _loc1_:int = 0;
         var _loc3_:GalaxyWOValueVO = this.valueProperties.woValue;
         _loc2_ = _loc3_.sourceValue;
         textFieldManager.saveAndSetText(this.advancedToolTip.txt_title,_loc3_.type);
         (this.advancedToolTip.value.iconHolder as GoodgameMovieClip).scaleX = (this.advancedToolTip.value.iconHolder as GoodgameMovieClip).scaleY = 1;
         this.advancedToolTip.value.iconHolder.replaceIcon(_loc3_.icon);
         (this.advancedToolTip.value.iconHolder as GoodgameMovieClip).scaleX = (this.advancedToolTip.value.iconHolder as GoodgameMovieClip).scaleY = ICON_MAX_SIZE / (this.advancedToolTip.value.iconHolder as GoodgameMovieClip).width;
         textFieldManager.saveAndSetText(this.advancedToolTip.value.txt_type,Constants_XML_Ids.TERMS_TT_STAGE,[this.valueProperties.level]);
         if(_loc3_.isPercentageValue)
         {
            textFieldManager.saveAndSetText(this.advancedToolTip.value.txt_value,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc2_.toString()]);
         }
         else if(_loc3_.isHourlyValue)
         {
            textFieldManager.saveAndSetText(this.advancedToolTip.value.txt_value,Constants_XML_Ids.VALUES_TT_PRODUCTION_RESOURCE_VALUE,[_loc2_.toString()]);
         }
         else
         {
            textFieldManager.setText(this.advancedToolTip.value.txt_value,_loc2_.toString());
         }
         if(_loc3_.moduleCount > 0)
         {
            for each(_loc6_ in _loc3_.moduleElements)
            {
               _loc6_.initElement(this.advancedToolTip.holder);
               _loc6_.elementMC.y = _loc1_;
               _loc1_ += _loc6_.elementHeight + 1;
            }
         }
         if(_loc3_.boosterBuildingBoostElement)
         {
            _loc3_.boosterBuildingBoostElement.initElement(this.advancedToolTip.holder);
            _loc3_.boosterBuildingBoostElement.elementMC.y = _loc1_;
            _loc1_ += _loc3_.boosterBuildingBoostElement.elementHeight + 1;
         }
         if(Boolean(_loc3_.decorationBuildingBoost) && _loc3_.decorationBuildingBoost > 0)
         {
            _loc7_ = new DynamicToolTipElementFull(Constants_XML_Ids.BUILDMENU_TT_TAB_DECORATION,null,"+ " + _loc3_.decorationBuildingBoost + "%");
            _loc7_.initElement(this.advancedToolTip.holder);
            _loc7_.elementMC.y = _loc1_;
            _loc1_ += _loc7_.elementHeight + 1;
         }
         if(_loc3_.allianceEffect > 0)
         {
            _loc8_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc3_.allianceEffect]);
            _loc9_ = new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_ALLIANCE_EFFECT,null,_loc8_);
            _loc9_.initElement(this.advancedToolTip.holder);
            _loc9_.elementMC.y = _loc1_;
            _loc1_ += _loc9_.elementHeight + 1;
         }
         for each(_loc4_ in _loc3_.premiumBoostElements)
         {
            _loc4_.initElement(this.advancedToolTip.holder);
            _loc4_.elementMC.y = _loc1_;
            _loc1_ += _loc4_.elementHeight + 1;
         }
         this.advancedToolTip.totalValueLine.y = _loc1_ + this.DEFAULT_HEIGHT;
         if(_loc3_.isPercentageValue)
         {
            _loc5_ = new DynamicToolTipElementFull(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,_loc3_.value + "%");
         }
         else if(_loc3_.isHourlyValue)
         {
            _loc5_ = new DynamicToolTipElementFull(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,_loc3_.value + "/h");
         }
         else
         {
            _loc5_ = new DynamicToolTipElementFull(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,_loc3_.value);
         }
         _loc5_.initElement(this.advancedToolTip.holder);
         _loc5_.elementMC.y = _loc1_;
         _loc1_ += _loc5_.elementHeight + 1;
         this.advancedToolTip.bg.height = _loc1_ + this.DEFAULT_HEIGHT;
      }
      
      private function get valueProperties() : GalaxyIconAdvancedToolTipProperties
      {
         return properties as GalaxyIconAdvancedToolTipProperties;
      }
      
      private function get advancedToolTip() : IconToolTip
      {
         return disp as IconToolTip;
      }
   }
}

