package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.signal.IntSignal;
   import flash.events.MouseEvent;
   
   public class GalaxyRadioGroupComponent
   {
      
      private var _buttons:Vector.<BasicRadioLabelButton>;
      
      private var params:Array;
      
      private var _selectedIndex:int = -1;
      
      public var selectionChangedSignal:IntSignal = new IntSignal();
      
      public function GalaxyRadioGroupComponent()
      {
         super();
         this.init();
      }
      
      public function init() : void
      {
         this._buttons = new Vector.<BasicRadioLabelButton>();
         this.params = new Array();
         this._selectedIndex = -1;
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         var _loc2_:BasicRadioLabelButton = null;
         if(this._buttons.length < 1)
         {
            return;
         }
         for each(_loc2_ in this._buttons)
         {
            _loc2_.isSelected = false;
         }
         if(param1 < this._buttons.length)
         {
            BasicRadioLabelButton(this._buttons[param1]).isSelected = true;
            this._selectedIndex = param1;
         }
         else
         {
            BasicRadioLabelButton(this._buttons[0]).isSelected = true;
            this._selectedIndex = 0;
         }
      }
      
      public function addRadio(param1:BasicRadioLabelButton, param2:Object = null) : void
      {
         param1.addEventListener(MouseEvent.CLICK,this.mouseHandler,false,0,true);
         this._buttons.push(param1);
         if(param2)
         {
            this.params[this._buttons.length - 1] = param2;
         }
      }
      
      public function deselectAll() : void
      {
         var _loc1_:BasicRadioLabelButton = null;
         for each(_loc1_ in this._buttons)
         {
            _loc1_.isSelected = false;
         }
         this._selectedIndex = -1;
      }
      
      public function getParamById(param1:int) : Object
      {
         if(this.params[param1])
         {
            return this.params[param1];
         }
         return null;
      }
      
      private function mouseHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._buttons.length)
         {
            if(this._buttons[_loc2_] == param1.currentTarget)
            {
               this.setSelectedIndex(_loc2_);
               break;
            }
            _loc2_++;
         }
      }
      
      public function disable() : void
      {
         var _loc1_:BasicRadioLabelButton = null;
         for each(_loc1_ in this._buttons)
         {
            _loc1_.removeEventListener(MouseEvent.CLICK,this.mouseHandler);
            _loc1_.alpha = 0.6;
         }
      }
      
      public function enable() : void
      {
         var _loc1_:BasicRadioLabelButton = null;
         for each(_loc1_ in this._buttons)
         {
            _loc1_.addEventListener(MouseEvent.CLICK,this.mouseHandler,false,0,true);
            _loc1_.alpha = 1;
         }
      }
      
      private function setSelectedIndex(param1:int) : void
      {
         var _loc2_:BasicRadioLabelButton = null;
         if(this._buttons.length < 1)
         {
            return;
         }
         for each(_loc2_ in this._buttons)
         {
            _loc2_.isSelected = false;
         }
         if(param1 < this._buttons.length)
         {
            if(param1 != this._selectedIndex)
            {
               this.selectionChangedSignal.signal(param1);
            }
            BasicRadioLabelButton(this._buttons[param1]).isSelected = true;
            this._selectedIndex = param1;
         }
         else
         {
            if(this._selectedIndex > 0)
            {
               this.selectionChangedSignal.signal(param1);
            }
            BasicRadioLabelButton(this._buttons[0]).isSelected = true;
            this._selectedIndex = 0;
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:BasicRadioLabelButton = null;
         var _loc2_:Object = null;
         for each(_loc1_ in this._buttons)
         {
            _loc1_.removeEventListener(MouseEvent.CLICK,this.mouseHandler);
         }
         for each(_loc2_ in this.params)
         {
            _loc2_ = null;
         }
         this._buttons = null;
         this.params = null;
      }
      
      public function get buttons() : Vector.<BasicRadioLabelButton>
      {
         return this._buttons;
      }
   }
}

