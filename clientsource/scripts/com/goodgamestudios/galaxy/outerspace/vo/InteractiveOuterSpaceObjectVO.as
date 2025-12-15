package com.goodgamestudios.galaxy.outerspace.vo
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.signal.BooleanSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class InteractiveOuterSpaceObjectVO extends BasicOuterSpaceObjectVO implements IOuterSpaceObjectVO
   {
      
      protected var _ownerInfo:OwnerInfoVO;
      
      protected var _objectNameString:String;
      
      private var _remainingShieldTime:int;
      
      private var _remainingRepairTime:int;
      
      private var _level:int;
      
      private var _remainingShieldTimeSignal:StringSignal = new StringSignal();
      
      private var _remaingRepairTimeSignal:StringSignal = new StringSignal();
      
      private var _shieldLapsedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _visibilitySignal:BooleanSignal = new BooleanSignal();
      
      public function InteractiveOuterSpaceObjectVO()
      {
         super();
      }
      
      public function parseObjectInfo(param1:Object, param2:int) : void
      {
         this._remainingShieldTimeSignal.removeAll();
         x = param1.X;
         y = param1.Y;
         _objectID = param1.ID;
         var _loc3_:int = int(param1.OID);
         this._ownerInfo = GalaxyModel.ownerData.getOwnerInfoVO(_loc3_);
         this._objectNameString = param1.SN;
         _objectType = param2;
         this._level = param1.L;
         this.remainingShieldTime = getTimer() + param1.SPS * Constants_Time.SEC2MILLISEC;
         this.updateVE();
      }
      
      public function parseShieldInfo(param1:Object) : void
      {
         var _loc2_:Number = Number(param1.SPS);
         this.remainingShieldTime = getTimer() + _loc2_ * Constants_Time.SEC2MILLISEC;
         if(_loc2_ <= 0)
         {
            this._shieldLapsedSignal.signal();
         }
      }
      
      public function parseRepairInfo(param1:Number) : void
      {
         this.remainingRepairTime = getTimer() + param1 * Constants_Time.SEC2MILLISEC;
      }
      
      public function updateVE() : void
      {
         updateValuesFromServerSignal.signal(this);
      }
      
      public function get isOwnMapobject() : Boolean
      {
         return Boolean(this._ownerInfo) && this._ownerInfo.playerID == GalaxyModel.userData.playerID;
      }
      
      public function get ownerInfo() : OwnerInfoVO
      {
         if(this.isOwnMapobject)
         {
            return GalaxyModel.ownerData.getOwnInfoVO();
         }
         return this._ownerInfo;
      }
      
      public function get stationNameString() : String
      {
         return this._objectNameString;
      }
      
      public function set stationNameString(param1:String) : void
      {
         this._objectNameString = param1;
      }
      
      public function set ownerInfo(param1:OwnerInfoVO) : void
      {
         this._ownerInfo = param1;
      }
      
      public function update(param1:Number) : void
      {
         if(this.isShieldProtected)
         {
            this._remainingShieldTimeSignal.signal(this.formattedShieldTime);
         }
         if(this.isRepairingBuildings)
         {
            this._remaingRepairTimeSignal.signal(this.formattedRemainingRepairTime);
         }
      }
      
      public function get formattedShieldTime() : String
      {
         return TimeStringHelper.getShortTimeStringBySeconds(this.remainingShieldTime,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get isShieldProtected() : Boolean
      {
         return this.remainingShieldTime > 0;
      }
      
      public function get remainingShieldTime() : int
      {
         return GalaxyModel.userData.playerID == this.ownerInfo.playerID ? int(GalaxyModel.stationData.userShield.timeLeft) : int((this._remainingShieldTime - getTimer()) * Constants_Time.MILLISEC2SEC);
      }
      
      public function set remainingShieldTime(param1:int) : void
      {
         this._remainingShieldTime = param1;
      }
      
      override public function set isVisibleOnMap(param1:Boolean) : void
      {
         super.isVisibleOnMap = param1;
         this.visibilitySignal.signal(isVisibleOnMap);
      }
      
      public function canBeConquerd() : Boolean
      {
         return false;
      }
      
      public function canBeAttackedAndConquerd() : Boolean
      {
         return false;
      }
      
      public function canBeSupported() : Boolean
      {
         return false;
      }
      
      public function canBeTroupsSended() : Boolean
      {
         return false;
      }
      
      public function get isConquerdByMe() : Boolean
      {
         return false;
      }
      
      public function canBeAttacked() : Boolean
      {
         return false;
      }
      
      public function canBeShadowAttacked() : Boolean
      {
         return false;
      }
      
      public function canBeAttackedButHasPeacemode() : Boolean
      {
         return false;
      }
      
      public function canShowPlayerInfo() : Boolean
      {
         return false;
      }
      
      public function get canBeTraded() : Boolean
      {
         return false;
      }
      
      public function get canBeVisited() : Boolean
      {
         return false;
      }
      
      public function get canBeSpyed() : Boolean
      {
         return false;
      }
      
      public function get hasOtherPlayerInfo() : Boolean
      {
         return false;
      }
      
      public function get ownerLevel() : int
      {
         return this._level;
      }
      
      public function get remainingShieldTimeSignal() : StringSignal
      {
         return this._remainingShieldTimeSignal;
      }
      
      public function get shieldLapsedSignal() : NoneValueSignal
      {
         return this._shieldLapsedSignal;
      }
      
      public function get visibilitySignal() : BooleanSignal
      {
         return this._visibilitySignal;
      }
      
      public function get isRepairingBuildings() : Boolean
      {
         return this.remainingRepairTime > 0;
      }
      
      public function set remainingRepairTime(param1:int) : void
      {
         this._remainingRepairTime = param1;
      }
      
      public function get remainingRepairTime() : int
      {
         return (this._remainingRepairTime - getTimer()) * Constants_Time.MILLISEC2SEC;
      }
      
      public function get formattedRemainingRepairTime() : String
      {
         return TimeStringHelper.getShortTimeStringBySeconds(this.remainingRepairTime,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get remaingRepairTimeSignal() : StringSignal
      {
         return this._remaingRepairTimeSignal;
      }
   }
}

