package com.goodgamestudios.galaxy.model.components.spaceport
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxySpacePortData extends GalaxyBasicData
   {
      
      private var _spacePorts:Vector.<GalaxySpacePortDelegate>;
      
      private var _receiverStations:Vector.<SpaceportReceiverStationVO>;
      
      public var spaceportChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var cooldownRemainingSignal:ArraySignal = new ArraySignal();
      
      public var cooldownFinishedSignal:IntSignal = new IntSignal();
      
      public var receiverChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var resourceChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var receiverName:String;
      
      private var _titan:int;
      
      private var _silicon:int;
      
      private var _energy:int;
      
      public function GalaxySpacePortData()
      {
         super();
         updateInterval = 500;
         this.destroy();
      }
      
      public function get receiverStations() : Vector.<SpaceportReceiverStationVO>
      {
         return this._receiverStations;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         var _loc2_:GalaxySpacePortDelegate = null;
         var _loc3_:Number = NaN;
         if(this._spacePorts.length == 0)
         {
            return;
         }
         for each(_loc2_ in this._spacePorts)
         {
            if(_loc2_.isCoolingDown)
            {
               _loc3_ = 1 / SharedBalancing.SPACEPORT_LOADING_TIME * _loc2_.timeLeft;
               this.cooldownRemainingSignal.signal([_loc2_.stationId,_loc2_.formattedCooldown,_loc3_]);
            }
            else if(!_loc2_.cooldownFinished)
            {
               this.cooldownFinishedSignal.signal(_loc2_.stationId);
               _loc2_.cooldownFinished = true;
            }
         }
      }
      
      public function get playerHasSpaceport() : Boolean
      {
         return this._spacePorts.length > 0;
      }
      
      public function setCapacity(param1:int, param2:Number) : void
      {
         var _loc3_:GalaxySpacePortDelegate = null;
         var _loc4_:GalaxySpacePortDelegate = null;
         for each(_loc4_ in this._spacePorts)
         {
            if(_loc4_.stationId == param1)
            {
               _loc3_ = _loc4_;
               break;
            }
         }
         if(!_loc3_)
         {
            _loc3_ = new GalaxySpacePortDelegate();
            _loc3_.stationId = param1;
            this._spacePorts.push(_loc3_);
         }
         _loc3_.capacity = param2;
         this.spaceportChangeSignal.signal();
      }
      
      public function getCapacity(param1:int) : Number
      {
         var _loc2_:GalaxySpacePortDelegate = null;
         var _loc3_:GalaxySpacePortDelegate = null;
         for each(_loc3_ in this._spacePorts)
         {
            if(_loc3_.stationId == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         return _loc2_ ? _loc2_.capacity : -1;
      }
      
      public function startCooldown(param1:int) : void
      {
         var _loc2_:GalaxySpacePortDelegate = null;
         var _loc3_:GalaxySpacePortDelegate = null;
         for each(_loc3_ in this._spacePorts)
         {
            if(_loc3_.stationId == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         if(!_loc2_)
         {
            _loc2_ = new GalaxySpacePortDelegate();
            _loc2_.stationId = param1;
            this._spacePorts.push(_loc2_);
         }
         _loc2_.remainingCooldownInSeconds = SharedBalancing.SPACEPORT_LOADING_TIME;
         this.spaceportChangeSignal.signal();
      }
      
      public function finishCooldown(param1:int) : void
      {
         var _loc2_:GalaxySpacePortDelegate = null;
         var _loc3_:GalaxySpacePortDelegate = null;
         for each(_loc3_ in this._spacePorts)
         {
            if(_loc3_.stationId == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         if(!_loc2_)
         {
            _loc2_ = new GalaxySpacePortDelegate();
            _loc2_.stationId = param1;
            this._spacePorts.push(_loc2_);
         }
         _loc2_.remainingCooldownInSeconds = 0;
         this.spaceportChangeSignal.signal();
      }
      
      public function parseReceiverStations(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:SpaceportReceiverStationVO = null;
         if(!param1)
         {
            this._receiverStations = new Vector.<SpaceportReceiverStationVO>();
            this.receiverName = "";
         }
         else
         {
            this._receiverStations = new Vector.<SpaceportReceiverStationVO>();
            for each(_loc2_ in param1.S)
            {
               _loc3_ = new SpaceportReceiverStationVO();
               _loc3_.stationName = _loc2_.SN;
               _loc3_.stationId = _loc2_.SID;
               _loc3_.stationX = _loc2_.X;
               _loc3_.stationY = _loc2_.Y;
               this._receiverStations.push(_loc3_);
            }
            this.receiverName = param1.PN;
         }
         this.receiverChangeSignal.signal();
      }
      
      public function parseSpaceports(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:GalaxySpacePortDelegate = null;
         var _loc4_:GalaxySpacePortDelegate = null;
         for each(_loc2_ in param1.SPL)
         {
            for each(_loc4_ in this._spacePorts)
            {
               if(_loc4_.stationId == _loc2_.SID)
               {
                  _loc3_ = _loc4_;
                  break;
               }
            }
            if(!_loc3_)
            {
               _loc3_ = new GalaxySpacePortDelegate();
               _loc3_.stationId = _loc2_.SID;
               this._spacePorts.push(_loc3_);
            }
            _loc3_.remainingCooldownInSeconds = _loc2_.CRIS;
         }
         this.spaceportChangeSignal.signal();
      }
      
      public function parseResources(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._titan = param1.T;
         this._silicon = param1.S;
         this._energy = param1.E;
         this.resourceChangeSignal.signal();
      }
      
      public function isCooldownActive(param1:int) : Boolean
      {
         var _loc2_:GalaxySpacePortDelegate = null;
         var _loc3_:GalaxySpacePortDelegate = null;
         for each(_loc3_ in this._spacePorts)
         {
            if(_loc3_.stationId == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         return _loc3_ ? _loc3_.isCoolingDown : false;
      }
      
      override public function destroy() : void
      {
         this._spacePorts = new Vector.<GalaxySpacePortDelegate>();
         this._receiverStations = new Vector.<SpaceportReceiverStationVO>();
         super.destroy();
      }
      
      public function get energy() : int
      {
         return this._energy;
      }
      
      public function get silicon() : int
      {
         return this._silicon;
      }
      
      public function get titan() : int
      {
         return this._titan;
      }
   }
}

