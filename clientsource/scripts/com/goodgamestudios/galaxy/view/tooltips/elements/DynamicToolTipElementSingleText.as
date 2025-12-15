package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   public class DynamicToolTipElementSingleText implements IDynamicToolTipElement
   {
      
      private static const MAX_TEXT_WIDTH:Number = 200;
      
      private static const ADDITIONAL_HEIGHT:Number = 0;
      
      private var holder:DisplayObjectContainer;
      
      private var type:String;
      
      private var typeParams:Array;
      
      private var _elementMC:DynamicElementTooltipElementSingleTextComponent;
      
      public function DynamicToolTipElementSingleText(param1:String, param2:Array = null)
      {
         super();
         this.type = param1;
         this.typeParams = param2;
      }
      
      public function initElement(param1:DisplayObjectContainer) : void
      {
         this.holder = param1;
         this.createElement();
         var _loc2_:TextField = this.elementMC.txt_value as TextField;
         _loc2_.autoSize = TextFieldAutoSize.LEFT;
         _loc2_.width = MAX_TEXT_WIDTH;
         this.textFieldManager.saveAndSetText(this.elementMC.txt_value,this.type,this.typeParams);
      }
      
      public function createElement() : void
      {
         this._elementMC = new DynamicElementTooltipElementSingleTextComponent();
         this.holder.addChild(this.elementMC);
      }
      
      public function get elementMC() : MovieClip
      {
         return this._elementMC;
      }
      
      public function get elementHeight() : Number
      {
         return TextField(this.elementMC.txt_value).height + ADDITIONAL_HEIGHT;
      }
      
      public function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

