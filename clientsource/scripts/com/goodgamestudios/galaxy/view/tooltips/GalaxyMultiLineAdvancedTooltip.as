package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyTextLineAdvancedTooltipProperties;
   import flash.display.DisplayObject;
   
   public class GalaxyMultiLineAdvancedTooltip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyMultiLineAdvancedTooltip";
      
      public function GalaxyMultiLineAdvancedTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         this.advancedTooltip.txt_copy.y = 5;
         this.advancedTooltip.bg.height = 30;
         textFieldManager.saveAndSetText(this.advancedTooltip.txt_copy,this.advancedTooltipProperties.copy,this.advancedTooltipProperties.copyParams);
         this.advancedTooltip.txt_copy.height = this.advancedTooltip.txt_copy.numLines * 17;
         if(this.advancedTooltip.txt_copy.numLines == 1)
         {
            this.advancedTooltip.bg.height += 2;
            this.advancedTooltip.txt_copy.y -= 3;
         }
         if(this.advancedTooltip.txt_copy.numLines > 1)
         {
            this.advancedTooltip.bg.height = this.advancedTooltip.txt_copy.numLines * (useDefaultFont ? 20.5 : 26);
            this.advancedTooltip.txt_copy.height += 22;
         }
      }
      
      protected function get advancedTooltip() : MultiLineTooltip
      {
         return disp as MultiLineTooltip;
      }
      
      protected function get advancedTooltipProperties() : GalaxyTextLineAdvancedTooltipProperties
      {
         return properties as GalaxyTextLineAdvancedTooltipProperties;
      }
   }
}

