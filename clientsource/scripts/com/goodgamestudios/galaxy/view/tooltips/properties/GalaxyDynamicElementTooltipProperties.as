package com.goodgamestudios.galaxy.view.tooltips.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   
   public class GalaxyDynamicElementTooltipProperties extends BasicProperties
   {
      
      public var elements:Vector.<IDynamicToolTipElement>;
      
      public function GalaxyDynamicElementTooltipProperties(param1:Vector.<IDynamicToolTipElement>)
      {
         super();
         this.elements = param1;
      }
   }
}

