package com.goodgamestudios.galaxy.view.panels
{
   public interface IGalaxyIconPanelWithDynamicPositionInTopHud
   {
      
      function set offsetX(param1:Number) : void;
      
      function get offsetX() : Number;
      
      function get priority() : int;
      
      function updatePosition() : void;
   }
}

