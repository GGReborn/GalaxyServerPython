package com.goodgamestudios.galaxy.model.components.buildlist
{
   import com.goodgamestudios.observer.IUpdatable;
   import flash.utils.getTimer;
   
   public class BasicBuildList implements IUpdatable, IBuildList
   {
      
      protected var _slots:Vector.<ISlotVO>;
      
      protected var _freeSlots:int;
      
      protected var _useableSlots:int;
      
      protected var _slotsInUse:int;
      
      protected var _checkRemaingSlotTime:Boolean = false;
      
      protected var _waitForUpdate:Boolean;
      
      protected var _nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int = 10;
      
      public function BasicBuildList()
      {
         super();
      }
      
      public function parseList(param1:Array) : void
      {
         var _loc3_:Object = null;
         var _loc4_:ISlotVO = null;
         this._waitForUpdate = false;
         this._slots = new Vector.<ISlotVO>();
         if(!param1)
         {
            return;
         }
         this._freeSlots = 0;
         this._useableSlots = 0;
         this._checkRemaingSlotTime = false;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            _loc4_ = this.createSlotVO();
            _loc4_.fillFromParamObj(_loc3_);
            _loc4_.pos = _loc2_;
            if(_loc4_.isFree)
            {
               ++this._freeSlots;
            }
            if(!_loc4_.isLocked)
            {
               ++this._useableSlots;
            }
            if(_loc4_.timeTillLocked > 0)
            {
               this._checkRemaingSlotTime = true;
               this._nextUpdateInterval = getTimer() + this._updateInterval;
            }
            this._slots.push(_loc4_);
            _loc2_++;
         }
         this._slotsInUse = this._useableSlots - this._freeSlots;
      }
      
      public function allSlotsBought() : Boolean
      {
         return false;
      }
      
      public function getSlotByArrayPos(param1:int) : ISlotVO
      {
         return this._slots[param1];
      }
      
      public function get numOfSlots() : int
      {
         if(!this._slots)
         {
            return 0;
         }
         return this._slots.length;
      }
      
      protected function additionalSlotCheck() : void
      {
      }
      
      public function playerCanBuyNextSlot() : Boolean
      {
         return false;
      }
      
      public function get slotsArray() : Array
      {
         var _loc2_:ISlotVO = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._slots)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get slotsInUse() : int
      {
         return this._slotsInUse;
      }
      
      public function get hasFreeSlots() : Boolean
      {
         return this._freeSlots > 0;
      }
      
      public function switchSlots(param1:int, param2:int) : void
      {
         var _loc3_:ISlotVO = this.getSlotByPos(param1);
         var _loc4_:ISlotVO = this.getSlotByPos(param2);
         _loc3_.pos = param2;
         _loc4_.pos = param1;
      }
      
      private function getSlotByPos(param1:int) : ISlotVO
      {
         var _loc2_:ISlotVO = null;
         for each(_loc2_ in this._slots)
         {
            if(_loc2_.pos == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get useableSlots() : int
      {
         return this._useableSlots;
      }
      
      protected function createSlotVO() : ISlotVO
      {
         return null;
      }
      
      public function update(param1:Number) : void
      {
         if(param1 > this._nextUpdateInterval)
         {
            this._nextUpdateInterval = param1 + this._updateInterval;
            this.executeUpdate(param1);
         }
      }
      
      public function executeUpdate(param1:Number) : void
      {
         var _loc2_:ISlotVO = null;
         for each(_loc2_ in this._slots)
         {
            if(param1 > _loc2_.lockTimestamp)
            {
               if(_loc2_.isFree)
               {
                  this._checkRemaingSlotTime = false;
                  return;
               }
            }
         }
         this.additionalSlotCheck();
      }
      
      public function get updateInterval() : int
      {
         return this._updateInterval;
      }
      
      public function set updateInterval(param1:int) : void
      {
         this._updateInterval = param1;
      }
      
      public function destroy() : void
      {
      }
   }
}

