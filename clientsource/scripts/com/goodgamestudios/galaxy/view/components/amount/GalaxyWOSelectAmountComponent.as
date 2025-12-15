package com.goodgamestudios.galaxy.view.components.amount
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.signal.NumberSignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   
   public class GalaxyWOSelectAmountComponent extends GalaxyFlashUIComponent
   {
      
      private var _minAmount:Number;
      
      private var _maxAmount:Number;
      
      private var _currentAmount:Number;
      
      public var changeAmountSignal:NumberSignal = new NumberSignal();
      
      private var inputTimer:Timer;
      
      private const INPUTDELAY:int = 500;
      
      private var maxText:String;
      
      public function GalaxyWOSelectAmountComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.component.txt_amount.restrict = "0-9";
      }
      
      override public function lock() : void
      {
         super.lock();
         this.component.btn_increase.enableButton = false;
         this.component.btn_reduce.enableButton = false;
         this.component.btn_max.enableButton = false;
         TextField(this.component.txt_amount).mouseEnabled = false;
      }
      
      public function setLockedText(param1:String, param2:Array = null) : void
      {
         if(param2)
         {
            this.component.btn_max.toolTipText = param1 + GalaxyToolTipManager.ID_PARAM_SEPERATOR + param2.toString();
            this.component.btn_increase.toolTipText = param1 + GalaxyToolTipManager.ID_PARAM_SEPERATOR + param2.toString();
         }
         else
         {
            this.component.btn_max.toolTipText = param1;
            this.component.btn_increase.toolTipText = param1;
         }
      }
      
      override public function unlocked() : void
      {
         super.unlocked();
         this.component.btn_increase.enableButton = true;
         this.component.btn_reduce.enableButton = true;
         this.component.btn_max.enableButton = true;
         TextField(this.component.txt_amount).mouseEnabled = true;
      }
      
      public function setValues(param1:Number, param2:Number, param3:Boolean = true) : void
      {
         this._maxAmount = param2;
         this._minAmount = param1;
         this.setAmount(Math.min(param1,param2),param3);
         textfieldManager.saveAndSetText(this.component.btn_max.textField,Constants_XML_Ids.BUTTONS_BTN_MAX_VALUE,[String(param2)]);
      }
      
      public function setMinMaxValues(param1:Number, param2:Number, param3:Boolean = true) : void
      {
         this._maxAmount = param2;
         this._minAmount = param1;
         this._currentAmount = Math.max(Math.min(this._maxAmount,this.currentAmount),this._minAmount);
         this.setAmount(this._currentAmount,param3);
         textfieldManager.saveAndSetText(this.component.btn_max.textField,Constants_XML_Ids.BUTTONS_BTN_MAX_VALUE,[String(param2)]);
      }
      
      public function setButtonText(param1:String) : void
      {
         this.maxText = param1;
      }
      
      private function setAmount(param1:Number, param2:Boolean = true) : void
      {
         this._currentAmount = param1;
         if(this.currentAmount <= this._minAmount)
         {
            this.component.btn_reduce.enableButton = false;
         }
         else
         {
            this.component.btn_reduce.enableButton = true;
            this.component.btn_reduce.toolTipText = Constants_XML_Ids.TERMS_TT_ELEMENT_SUBTRACT;
         }
         if(this.currentAmount >= this._maxAmount)
         {
            this.component.btn_increase.toolTipText = this.component.btn_max.toolTipText = this.maxText;
            this.component.btn_increase.enableButton = false;
         }
         else
         {
            this.component.btn_max.toolTipText = Constants_XML_Ids.TERMS_TT_MAX_VALUE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [String(this._maxAmount)].toString();
            this.component.btn_increase.toolTipText = Constants_XML_Ids.TERMS_TT_ELEMENT_ADD;
            this.component.btn_increase.enableButton = true;
         }
         textfieldManager.setText(this.component.txt_amount,this.currentAmount.toString(),false);
         if(param2)
         {
            this.changeAmountSignal.signal(this.currentAmount);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.component.btn_increase:
               ++this._currentAmount;
               this.setAmount(Math.min(this._maxAmount,this._currentAmount));
               break;
            case this.component.btn_reduce:
               --this._currentAmount;
               this.setAmount(Math.max(this._minAmount,this._currentAmount));
               break;
            case this.component.btn_max:
               this.setAmount(this._maxAmount);
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.target == this.component.txt_amount)
         {
            if(this.inputTimer)
            {
               this.inputTimer.stop();
               this.inputTimer.removeEventListener(TimerEvent.TIMER,this.onInputTimer);
               this.inputTimer = null;
            }
            this.inputTimer = new Timer(this.INPUTDELAY,1);
            this.inputTimer.addEventListener(TimerEvent.TIMER,this.onInputTimer);
            this.inputTimer.start();
         }
         this.validateInput();
      }
      
      private function onInputTimer(param1:TimerEvent) : void
      {
         var _loc2_:Number = Number(this.component.txt_amount.text);
         _loc2_ = _loc2_ > this._maxAmount ? this._maxAmount : _loc2_;
         _loc2_ = _loc2_ < this._minAmount ? this._minAmount : _loc2_;
         this.setAmount(_loc2_);
      }
      
      private function validateInput() : Boolean
      {
         var _loc1_:Number = Number(this.component.txt_amount.text);
         if(isNaN(_loc1_))
         {
            this.setAmount(this.currentAmount);
            return true;
         }
         return false;
      }
      
      protected function get component() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function get currentAmount() : Number
      {
         return this._currentAmount;
      }
      
      public function set minAmount(param1:Number) : void
      {
         this._minAmount = param1;
         this.setAmount(Math.max(this._minAmount,this.currentAmount));
      }
      
      public function set maxAmount(param1:Number) : void
      {
         this._maxAmount = param1;
         this.setAmount(Math.min(this.currentAmount,this._maxAmount));
      }
   }
}

