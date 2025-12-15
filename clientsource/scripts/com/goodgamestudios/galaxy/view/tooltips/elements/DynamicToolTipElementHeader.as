package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class DynamicToolTipElementHeader implements IDynamicToolTipElement
   {
      
      private const ELEMENT_HEIGHT:int = 27;
      
      private var holder:DisplayObjectContainer;
      
      private var title:String;
      
      private var titleParams:Array;
      
      private var hideDeco:Boolean;
      
      private var _elementMC:DynamicElementToolTipElementHeaderComponent;
      
      public function DynamicToolTipElementHeader(param1:String, param2:Array = null, param3:Boolean = false)
      {
         super();
         this.title = param1;
         this.titleParams = param2;
         this.hideDeco = param3;
      }
      
      public function initElement(param1:DisplayObjectContainer) : void
      {
         this.holder = param1;
         this.createElement();
         this.textFieldManager.saveAndSetText(this.elementMC.txt_title,this.title,this.titleParams);
      }
      
      public function createElement() : void
      {
         this._elementMC = new DynamicElementToolTipElementHeaderComponent();
         if(this.hideDeco)
         {
            this._elementMC.headerLine.visible = false;
         }
         this.holder.addChild(this.elementMC);
      }
      
      public function get elementMC() : MovieClip
      {
         return this._elementMC;
      }
      
      public function get elementHeight() : Number
      {
         return this.ELEMENT_HEIGHT;
      }
      
      public function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

