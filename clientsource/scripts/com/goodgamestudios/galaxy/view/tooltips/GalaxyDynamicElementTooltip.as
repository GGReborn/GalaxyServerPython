package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.DisplayObject;
   
   public class GalaxyDynamicElementTooltip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyDynamicElementTooltip";
      
      public function GalaxyDynamicElementTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc2_:IDynamicToolTipElement = null;
         this.deleteOldElements();
         var _loc1_:int = 0;
         for each(_loc2_ in this.advancedTooltipProperties.elements)
         {
            _loc2_.initElement(this.advancedToolTip.holder);
            _loc2_.elementMC.y = _loc1_;
            _loc1_ += _loc2_.elementHeight + 1;
         }
         this.advancedToolTip.bg.height = _loc1_;
         this.advancedToolTip.bg.width = this.advancedToolTip.holder.width;
      }
      
      protected function deleteOldElements() : void
      {
         this.advancedToolTip.holder.clear();
      }
      
      protected function get advancedToolTip() : DynamicElementTooltip
      {
         return disp as DynamicElementTooltip;
      }
      
      protected function get advancedTooltipProperties() : GalaxyDynamicElementTooltipProperties
      {
         return properties as GalaxyDynamicElementTooltipProperties;
      }
   }
}

