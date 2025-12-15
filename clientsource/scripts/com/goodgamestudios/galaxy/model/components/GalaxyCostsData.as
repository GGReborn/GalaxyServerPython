package com.goodgamestudios.galaxy.model.components
{
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyCostsData
   {
      
      private var _premiumCostsDiscount:Number = 0;
      
      private var _primeOffer:Boolean;
      
      private var _primeOfferIcon:Class;
      
      private var _primeOfferStartedSignal:NoneValueSignal;
      
      private var _primeOfferEndedSignal:NoneValueSignal;
      
      public function GalaxyCostsData()
      {
         super();
         this._primeOfferStartedSignal = new NoneValueSignal();
         this._primeOfferEndedSignal = new NoneValueSignal();
      }
      
      public function getFinalCostsPremium(param1:Number, param2:Boolean = true) : Number
      {
         if(param1 <= 0)
         {
            return 0;
         }
         var _loc3_:Number = param1;
         if(this._primeOffer)
         {
            _loc3_ = param1 - param1 * this._premiumCostsDiscount / 100;
            if(param2)
            {
               _loc3_ = Math.ceil(_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function primeActionStart(param1:Number) : void
      {
         this._premiumCostsDiscount = param1;
         this._primeOffer = true;
         this._primeOfferIcon = Icon_Discount;
         this._primeOfferStartedSignal.signal();
      }
      
      public function primeActionEnd() : void
      {
         this._premiumCostsDiscount = 0;
         this._primeOffer = false;
         this._primeOfferEndedSignal.signal();
      }
      
      public function get primeOffer() : Boolean
      {
         return this._primeOffer;
      }
      
      public function get primeOfferIcon() : Class
      {
         return this._primeOfferIcon;
      }
      
      public function get primeOfferStartedSignal() : NoneValueSignal
      {
         return this._primeOfferStartedSignal;
      }
      
      public function get primeOfferEndedSignal() : NoneValueSignal
      {
         return this._primeOfferEndedSignal;
      }
   }
}

