package com.goodgamestudios.galaxy.view.tooltips.elements
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class DynamicToolTipElementFull implements IDynamicToolTipElement
   {
      
      private const ELEMENT_HEIGHT:int = 23;
      
      protected var holder:DisplayObjectContainer;
      
      private var type:String;
      
      private var typeParams:Array;
      
      private var value:String;
      
      private var icon:MovieClip;
      
      protected var _elementMC:MovieClip;
      
      public function DynamicToolTipElementFull(param1:String, param2:Array = null, param3:* = null, param4:MovieClip = null)
      {
         super();
         this.type = param1;
         this.typeParams = param2;
         this.icon = param4;
         if(param3 is Number || param3 is int || param3 is uint)
         {
            this.value = Number(param3).toString();
         }
         else if(param3 is String)
         {
            this.value = param3;
         }
         else if(param3 == null)
         {
            this.value = null;
         }
         else
         {
            this.value = String(param3);
         }
      }
      
      public function initElement(param1:DisplayObjectContainer) : void
      {
         this.holder = param1;
         this.createElement();
         this.textFieldManager.saveAndSetText(this.elementMC.txt_type,this.type,this.typeParams);
         if(this.value)
         {
            this.textFieldManager.setText(this.elementMC.txt_value,this.value);
         }
         else
         {
            this.textFieldManager.setText(this.elementMC.txt_value,"");
         }
         this.elementMC.iconHolder.clear();
         if(this.icon)
         {
            this.elementMC.iconHolder.addChild(this.icon);
         }
         else
         {
            this.elementMC.iconHolder.visible = false;
            this.elementMC.txt_type.x = 5;
         }
      }
      
      public function createElement() : void
      {
         this._elementMC = new DynamicElementToolTipElementFullComponent();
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

