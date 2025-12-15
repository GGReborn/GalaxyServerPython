package com.goodgamestudios.galaxy.model.components.station
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyStationRessources
   {
      
      public var stationID:int;
      
      private var _titan:Number = 0;
      
      private var _titanProductionPerHour:Number;
      
      private var _silicon:Number = 0;
      
      private var _siliconProductionPerHour:Number;
      
      private var _energy:Number = 0;
      
      private var _energyProductionPerHour:Number;
      
      private var _population:Number;
      
      private var _populationInUse:Number = 0;
      
      private var _resourceStorage:Number;
      
      private var _boostResourceStorage:Number;
      
      private var _unitStorage:Number;
      
      private var _boostUnitStorage:Number;
      
      private var _concurrentUnitProduction:Number;
      
      private var _baseStorage:Number = 0;
      
      private const HOURS_TO_SECONDS:int = 3600;
      
      public var resourceChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyStationRessources()
      {
         super();
      }
      
      public function dispose() : void
      {
         this._population = 0;
         this._resourceStorage = 0;
         this._unitStorage = 0;
         this._concurrentUnitProduction = 0;
      }
      
      public function parseResources(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.stationID = param1.SID;
         this.titan = param1.T;
         this.silicon = param1.S;
         this.energy = param1.E;
         this.populationInUse = param1.P;
         this.resourceChangeSignal.signal();
      }
      
      public function parseProductionData(param1:Object) : void
      {
         this.baseStorage = param1.BS;
         this._titanProductionPerHour = param1.TP;
         this._siliconProductionPerHour = param1.SP;
         this._energyProductionPerHour = param1.EP;
         this.resourceChangeSignal.signal();
      }
      
      public function addProductionValue(param1:ProductionComponent) : void
      {
         switch(param1.resourceType)
         {
            case Constants_Resources.POPULATION:
               this._population += param1.production;
               break;
            case Constants_Resources.SHIPYARD:
               this._concurrentUnitProduction += param1.queueLimit;
         }
         this.resourceChangeSignal.signal();
      }
      
      public function get concurrentUnitProduction() : Number
      {
         return this._concurrentUnitProduction;
      }
      
      public function set concurrentUnitProduction(param1:Number) : void
      {
         this._concurrentUnitProduction = param1;
      }
      
      public function addStorageValue(param1:StorageComponent) : void
      {
         switch(param1.storageType)
         {
            case Constants_Storage.UNIT:
               this._unitStorage += param1.capacity;
               break;
            case Constants_Storage.RESOURCE:
               this._resourceStorage += param1.capacity;
         }
         this.resourceChangeSignal.signal();
      }
      
      public function get titan() : Number
      {
         return this._titan;
      }
      
      public function set titan(param1:Number) : void
      {
         this._titan = param1;
      }
      
      public function get titanProductionPerHour() : Number
      {
         return this._titanProductionPerHour;
      }
      
      public function get titanProductionPerSecond() : Number
      {
         return this.titanProductionPerHour / this.HOURS_TO_SECONDS;
      }
      
      public function get titanFilling() : Number
      {
         return this._titan / this.allStorage;
      }
      
      public function get silicon() : Number
      {
         return this._silicon;
      }
      
      public function set silicon(param1:Number) : void
      {
         this._silicon = param1;
      }
      
      public function get siliconProductionPerHour() : Number
      {
         return this._siliconProductionPerHour;
      }
      
      public function get siliconProductionPerSecond() : Number
      {
         return this.siliconProductionPerHour / this.HOURS_TO_SECONDS;
      }
      
      public function get siliconFilling() : Number
      {
         return this._silicon / this.allStorage;
      }
      
      public function get energy() : Number
      {
         return this._energy;
      }
      
      public function set energy(param1:Number) : void
      {
         this._energy = param1;
      }
      
      public function get energyProductionPerHour() : Number
      {
         return this._energyProductionPerHour;
      }
      
      public function get energyProductionPerSecond() : Number
      {
         return this.energyProductionPerHour / this.HOURS_TO_SECONDS;
      }
      
      public function get energyFilling() : Number
      {
         return this._energy / this.allStorage;
      }
      
      public function get population() : int
      {
         return this._population;
      }
      
      public function get populationInUse() : Number
      {
         return this._populationInUse;
      }
      
      public function set populationInUse(param1:Number) : void
      {
         this._populationInUse = param1;
      }
      
      public function get freePopulation() : Number
      {
         return Math.max(this.population - this.populationInUse,0);
      }
      
      public function get resourceStorage() : Number
      {
         return this._resourceStorage;
      }
      
      public function get allStorage() : Number
      {
         return this._resourceStorage + this.baseStorage;
      }
      
      public function get boostResourceStorage() : Number
      {
         return this._boostResourceStorage;
      }
      
      public function set boostResourceStorage(param1:Number) : void
      {
         this._boostResourceStorage = param1;
      }
      
      public function get unitStorage() : Number
      {
         return this._unitStorage;
      }
      
      public function get boostUnitStorage() : Number
      {
         return this._boostUnitStorage;
      }
      
      public function set boostUnitStorage(param1:Number) : void
      {
         this._boostUnitStorage = param1;
      }
      
      public function get baseStorage() : Number
      {
         return this._baseStorage;
      }
      
      public function set baseStorage(param1:Number) : void
      {
         this._baseStorage = param1;
      }
      
      public function playerHasEnoughRessourcesToBuy(param1:ShopComponent, param2:int = 1) : Boolean
      {
         if(this.energy < param1.costEnergy * param2 || this.titan < param1.costTitan * param2 || this.silicon < param1.costSilicon * param2)
         {
            return false;
         }
         return true;
      }
      
      public function maxAmountByResources(param1:ShopComponent) : int
      {
         var _loc2_:int = param1.costEnergy == 0 ? int.MAX_VALUE : int(this.energy / param1.costEnergy);
         var _loc3_:int = param1.costSilicon == 0 ? int.MAX_VALUE : int(this.silicon / param1.costSilicon);
         var _loc4_:int = param1.costTitan == 0 ? int.MAX_VALUE : int(this.titan / param1.costTitan);
         return Math.min(_loc2_,_loc3_,_loc4_);
      }
      
      public function get freeTitanStorage() : Number
      {
         return Math.max(this.allStorage - this.titan,0);
      }
      
      public function get freeEnergyStorage() : Number
      {
         return Math.max(this.allStorage - this.energy,0);
      }
      
      public function get freeSiliconStorage() : Number
      {
         return Math.max(this.allStorage - this.silicon,0);
      }
      
      public function hasEnoughCapacityToUseResourcePackage(param1:GalaxyWorldObjectVO) : Boolean
      {
         var _loc2_:ResourceGainComponent = param1.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
         if(this.freeTitanStorage < _loc2_.gainTitan)
         {
            return false;
         }
         if(this.freeSiliconStorage < _loc2_.gainSilicon)
         {
            return false;
         }
         if(this.freeEnergyStorage < _loc2_.gainEnergy)
         {
            return false;
         }
         return true;
      }
      
      public function getRessourceByType(param1:String) : Number
      {
         switch(param1)
         {
            case Constants_Resources.TITAN:
               return this._titan;
            case Constants_Resources.SILICON:
               return this._silicon;
            case Constants_Resources.ENERGY:
               return this._energy;
            default:
               return 100;
         }
      }
   }
}

