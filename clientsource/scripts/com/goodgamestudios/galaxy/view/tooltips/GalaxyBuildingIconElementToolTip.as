package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.DisplayObject;
   
   public class GalaxyBuildingIconElementToolTip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyBuildingIconElementToolTip";
      
      private static const ICON_MAX_SIZE:Number = 20;
      
      private const DEFAULT_HEIGHT:int = 52;
      
      public function GalaxyBuildingIconElementToolTip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc2_:Number = NaN;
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
         var _loc4_:String = TimeStringHelper.getShortTimeString(_loc2_ * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         textFieldManager.saveAndSetText(this.advancedToolTip.value.txt_value,_loc4_);
         var _loc5_:Number = 0;
         if(_loc3_.allianceEffect > 0)
         {
            _loc8_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc3_.allianceEffect]);
            _loc9_ = new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_ALLIANCE_EFFECT,null,_loc8_);
            _loc9_.initElement(this.advancedToolTip.holder);
            _loc9_.elementMC.y = _loc1_;
            _loc1_ += _loc9_.elementHeight + 1;
            _loc5_ = _loc2_ / 100 * _loc3_.allianceEffect;
         }
         for each(_loc6_ in _loc3_.premiumBoostElements)
         {
            _loc6_.initElement(this.advancedToolTip.holder);
            _loc6_.elementMC.y = _loc1_;
            _loc1_ += _loc6_.elementHeight + 1;
         }
         this.advancedToolTip.totalValueLine.y = _loc1_ + this.DEFAULT_HEIGHT;
         _loc7_ = new DynamicToolTipElementFull(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,_loc3_.value);
         _loc7_.initElement(this.advancedToolTip.holder);
         _loc7_.elementMC.y = _loc1_;
         _loc1_ += _loc7_.elementHeight + 1;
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

