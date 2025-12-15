package com.goodgamestudios.galaxy.model.components.wovalues
{
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   
   public class GalaxyWOValueVO
   {
      
      public var type:String;
      
      public var sourceValue:Number = 0;
      
      public var value:* = 0;
      
      public var enough:Boolean;
      
      public var icon:Class;
      
      public var isPercentageValue:Boolean = false;
      
      public var isHourlyValue:Boolean = false;
      
      public var moduleBoost:Number = 0;
      
      public var moduleCount:Number = 0;
      
      public var moduleElements:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
      
      public var decorationBuildingBoost:Number = 0;
      
      public var boosterBuildingBoostElement:IDynamicToolTipElement;
      
      public var premiumBoostElements:Vector.<IDynamicToolTipElement>;
      
      public var allianceEffect:Number = 0;
      
      public function GalaxyWOValueVO()
      {
         super();
      }
   }
}

