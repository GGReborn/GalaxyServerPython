package com.goodgamestudios.galaxy.view.tooltips.properties
{
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   
   public class GalaxyBuildingAdvancedTooltipProperties extends GalaxyDynamicElementTooltipProperties
   {
      
      public var wodId:int;
      
      public function GalaxyBuildingAdvancedTooltipProperties(param1:int, param2:Vector.<IDynamicToolTipElement>)
      {
         this.wodId = param1;
         super(param2);
      }
   }
}

