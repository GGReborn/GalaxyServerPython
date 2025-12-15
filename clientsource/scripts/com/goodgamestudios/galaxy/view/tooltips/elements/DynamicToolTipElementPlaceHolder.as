package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class DynamicToolTipElementPlaceHolder implements IDynamicToolTipElement
   {
      
      private const HEIGHT:int = 15;
      
      private var holder:DisplayObjectContainer;
      
      private var _elementMC:MovieClip;
      
      public function DynamicToolTipElementPlaceHolder()
      {
         super();
      }
      
      public function get elementHeight() : Number
      {
         return this.HEIGHT;
      }
      
      public function initElement(param1:DisplayObjectContainer) : void
      {
         this.holder = param1;
         this.createElement();
      }
      
      public function createElement() : void
      {
         this._elementMC = new MovieClip();
         this.holder.addChild(this.elementMC);
      }
      
      public function get elementMC() : MovieClip
      {
         return this._elementMC;
      }
      
      public function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

