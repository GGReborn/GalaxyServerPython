package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyTextLineAdvancedTooltipProperties;
   import flash.display.DisplayObject;
   
   public class GalaxySingleLineAdvancedTooltip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxySingleLineAdvancedTooltip";
      
      public function GalaxySingleLineAdvancedTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         this.advancedTooltip.bg.width = 230;
         textFieldManager.saveAndSetText(this.advancedTooltip.txt_copy,this.advancedTooltipProperties.copy,this.advancedTooltipProperties.copyParams);
         this.advancedTooltip.bg.width = this.advancedTooltip.txt_copy.textWidth + 12;
      }
      
      protected function get advancedTooltip() : SingleLineTooltip
      {
         return disp as SingleLineTooltip;
      }
      
      protected function get advancedTooltipProperties() : GalaxyTextLineAdvancedTooltipProperties
      {
         return properties as GalaxyTextLineAdvancedTooltipProperties;
      }
   }
}

