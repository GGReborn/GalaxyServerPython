package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.shared.BuildingState;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.component.manager.GalaxyComponentMessageManager;
   import com.goodgamestudios.signal.ComponentSignal;
   import com.goodgamestudios.signal.IntSignal;
   import flash.utils.getTimer;
   
   public class BuildComponent extends AComponent
   {
      
      public static const TYPE:String = "BUILD";
      
      private var _buildDuration:Number;
      
      private var _buildDurationTutorial:Number;
      
      private var _buildDurationFromXml:Number;
      
      private var _objectProgressInMS:Number;
      
      private var _objectRestInMS:Number;
      
      private var _inBuildProgress:Boolean;
      
      private var _inStop:Boolean;
      
      private var _oldBuildingState:int;
      
      private var _buildingState:int;
      
      private var _indestructable:Boolean;
      
      private var _inRepairProgress:Boolean;
      
      private var _isBuilded:Boolean;
      
      private var _timeAtStateChange:Number;
      
      public var buildProgressSignal:ComponentSignal = new ComponentSignal();
      
      public var buildStateSignal:IntSignal = new IntSignal();
      
      public function BuildComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get indestructable() : Boolean
      {
         return this._indestructable;
      }
      
      public function set indestructable(param1:Boolean) : void
      {
         this._indestructable = param1;
      }
      
      public function get canBeDisassembled() : Boolean
      {
         return this.indestructable;
      }
      
      public function get buildDuration() : Number
      {
         if(GalaxyModel.tutorialData.active)
         {
            return this.buildDurationTutorial;
         }
         return SharedBalancing.getBuildTimeFactorForLevel(GalaxyModel.userData.userLevel) * this._buildDuration;
      }
      
      public function get buildDurationFromXml() : Number
      {
         if(GalaxyModel.tutorialData.active)
         {
            return this.buildDurationTutorial;
         }
         return SharedBalancing.getBuildTimeFactorForLevel(GalaxyModel.userData.userLevel) * this._buildDurationFromXml;
      }
      
      public function getBoostedBuildDuration(param1:int) : Number
      {
         var _loc2_:Number = this.buildDurationFromXml / 100 * param1;
         return this.buildDurationFromXml - _loc2_;
      }
      
      public function set buildDuration(param1:Number) : void
      {
         this._buildDurationFromXml = this._buildDuration = param1;
      }
      
      public function set buildDurationTutorial(param1:Number) : void
      {
         this._buildDurationTutorial = param1;
      }
      
      public function get buildDurationTutorial() : Number
      {
         return this._buildDurationTutorial;
      }
      
      public function get objectProgressInMS() : Number
      {
         return this._objectProgressInMS;
      }
      
      public function set objectProgressInMS(param1:Number) : void
      {
         this._objectProgressInMS = param1 * Constants_Time.SEC2MILLISEC + getTimer();
      }
      
      public function get objectBuildRestInMS() : Number
      {
         return this._objectRestInMS;
      }
      
      public function set objectBuildRestInMS(param1:Number) : void
      {
         this._objectRestInMS = param1;
         this._objectRestInMS = this._objectRestInMS * Constants_Time.SEC2MILLISEC + getTimer();
         if(param1 > 0)
         {
            this._buildDuration = this._objectProgressInMS + this._objectRestInMS - getTimer() * 2;
         }
         else
         {
            this._buildDuration = this.buildDurationFromXml;
         }
      }
      
      public function get buildingState() : int
      {
         return this._buildingState;
      }
      
      public function get oldBuildingState() : int
      {
         return this._oldBuildingState;
      }
      
      public function set buildingState(param1:int) : void
      {
         this._oldBuildingState = this._buildingState;
         this._buildingState = param1;
         this.inStop = false;
         this.inBuildProgress = false;
         this.isBuilded = false;
         this._timeAtStateChange = getTimer();
         switch(this._buildingState)
         {
            case BuildingState.UPGRADEINPROGRESS:
               this._isBuilded = true;
               this._inBuildProgress = true;
               this._inRepairProgress = false;
               break;
            case BuildingState.BUILDINPROGRESS:
               this._inBuildProgress = true;
               this._inRepairProgress = false;
               break;
            case BuildingState.REPAIRINPROGRESS:
               this._inRepairProgress = true;
               this._inBuildProgress = false;
               break;
            case BuildingState.UPGRADESTOPPED:
               this._isBuilded = true;
               this._inStop = true;
               break;
            case BuildingState.BUILDSTOPPED:
               this._inStop = true;
               break;
            case BuildingState.COMPLETE:
               this._isBuilded = true;
               this._inRepairProgress = false;
               this._inBuildProgress = false;
            default:
               this._inBuildProgress = false;
         }
         this.buildStateSignal.signal(this._buildingState);
      }
      
      public function get progressInPercent() : Number
      {
         var _loc1_:Number = this._objectRestInMS - getTimer();
         var _loc2_:Number = 1 - _loc1_ / this._buildDuration;
         return Math.min(Math.max(_loc2_,0),1);
      }
      
      public function get progressTimeLeftInSeconds() : Number
      {
         if(this._inStop)
         {
            return this.stopTimeLeftInSeconds;
         }
         return Math.ceil((this.objectBuildRestInMS - getTimer()) * Constants_Time.MILLISEC2SEC);
      }
      
      public function get stopInPercent() : Number
      {
         var _loc1_:Number = this._objectRestInMS - this._timeAtStateChange;
         var _loc2_:Number = 1 - _loc1_ / this.buildDuration;
         return Math.min(Math.max(_loc2_,0),1);
      }
      
      public function get stopTimeLeftInSeconds() : Number
      {
         return Math.ceil((this.objectBuildRestInMS - this._timeAtStateChange) * Constants_Time.MILLISEC2SEC);
      }
      
      override public function update(param1:int) : void
      {
         switch(this.buildingState)
         {
            case BuildingState.UPGRADEINPROGRESS:
            case BuildingState.BUILDINPROGRESS:
               this.buildProgressSignal.signal(this);
               break;
            case BuildingState.REPAIRINPROGRESS:
               this.buildProgressSignal.signal(this);
               getParent().messageManager.notifyFunctions(GalaxyComponentMessageManager.REPAIR_PROGRESS,[this.progressInPercent]);
         }
      }
      
      public function get inBuildProgress() : Boolean
      {
         return this._inBuildProgress;
      }
      
      public function set inBuildProgress(param1:Boolean) : void
      {
         this._inBuildProgress = param1;
      }
      
      public function get inStop() : Boolean
      {
         return this._inStop;
      }
      
      public function set inStop(param1:Boolean) : void
      {
         this._inStop = param1;
      }
      
      public function get inRepairProgress() : Boolean
      {
         return this._inRepairProgress;
      }
      
      public function get isBuilded() : Boolean
      {
         return this._isBuilded;
      }
      
      public function set isBuilded(param1:Boolean) : void
      {
         this._isBuilded = param1;
      }
   }
}

