package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public interface IDynamicToolTipElement
   {
      
      function initElement(param1:DisplayObjectContainer) : void;
      
      function createElement() : void;
      
      function get elementMC() : MovieClip;
      
      function get textFieldManager() : ITextFieldManager;
      
      function get elementHeight() : Number;
   }
}

