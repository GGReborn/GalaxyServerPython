package com.goodgamestudios.galaxy.model.components.battle
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.battle.C2SBattleContinueVO;
   import com.goodgamestudios.galaxy.controller.commandVO.battle.C2SBattleStartVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BACBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BBUBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BENBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BFIBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BHPBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BLOBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BRHBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BRSBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BSCBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BSDBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BSTBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BSUBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BUDBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BUSBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BWEBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BXPBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.BasicBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.PLUBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.actions.UBUBattleActionCommand;
   import com.goodgamestudios.galaxy.model.components.battle.battlestates.AttackerBattleState;
   import com.goodgamestudios.galaxy.model.components.battle.battlestates.DefenderBattleState;
   import com.goodgamestudios.galaxy.model.components.battle.battlestates.IBattleState;
   import com.goodgamestudios.galaxy.model.components.battle.battlestates.NoBattleState;
   import com.goodgamestudios.galaxy.model.components.battle.battlestates.ObserverBattleState;
   import com.goodgamestudios.galaxy.model.components.battle.signals.BattleActionFireSignal;
   import com.goodgamestudios.galaxy.model.components.battle.signals.BattleActionHpSignal;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionHpVO;
   import com.goodgamestudios.galaxy.model.components.battle.vo.GalaxyBattleAttackerVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.FightComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.observer.ObserverManager;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.BooleanSignal;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.ObjectSignal;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class GalaxyBattleData extends GalaxyBasicData
   {
      
      public static const DEFAULT_UPDATE_DELAY:int = 300;
      
      public static const MAX_BATTLE_ACTION_UPDATE_DELAY:int = 45;
      
      public static const FIRST_WAVE:int = 1;
      
      public static const INIT_WAVE:int = 0;
      
      public var battleState:IBattleState = new NoBattleState(this);
      
      private var _waveCount:int;
      
      public var unitsInFight:Dictionary;
      
      public var portalCapacity:int;
      
      public var unitsSpeedBoost:uint = 1;
      
      public var fireList:Vector.<BattleActionFireVO>;
      
      public var hpChangeList:Vector.<BattleActionHpVO>;
      
      protected var _freeDistanceWeaponSlot:int;
      
      private var _selectedDistanceWeapon:int;
      
      private var _distanceWeaponCharge:int;
      
      protected var _battleDuration:Number;
      
      public var battleDurationSignal:StringSignal = new StringSignal();
      
      public var battleStartSignal:NoneValueSignal = new NoneValueSignal();
      
      public var battleEndSignal:NoneValueSignal = new NoneValueSignal();
      
      public var battleDestroyAllBuildingsSignal:NoneValueSignal = new NoneValueSignal();
      
      public var buildingsInBattleStateSignal:BooleanSignal = new BooleanSignal();
      
      private var voObserverManager:ObserverManager = new ObserverManager();
      
      public var changeSelectedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var battleCancelSignal:NoneValueSignal = new NoneValueSignal();
      
      public var changeCurrentWeaponCategorySignal:NoneValueSignal = new NoneValueSignal();
      
      public var changeNewUnitsSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var changeUnitsHPSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var moveUnitSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var fireStartSignal:BattleActionFireSignal = new BattleActionFireSignal();
      
      public var fireInstantSignal:BattleActionFireSignal = new BattleActionFireSignal();
      
      public var hpInstantSignal:BattleActionHpSignal = new BattleActionHpSignal();
      
      public var updateUnitSpeedSignal:ObjectSignal = new ObjectSignal();
      
      public var battleXpChangeSignal:ArraySignal = new ArraySignal();
      
      public var battleHonorChanged:IntSignal = new IntSignal();
      
      public var battleHonoredItemDestroyed:IntSignal = new IntSignal();
      
      public var battleResourceChangeSignal:ObjectSignal = new ObjectSignal();
      
      public var battleSplashDamageSignal:ObjectSignal = new ObjectSignal();
      
      public var battleUseWeaponSignal:IntSignal = new IntSignal();
      
      public var battleDropItemSignal:ObjectSignal = new ObjectSignal();
      
      public var battleBuffObjectSignal:ObjectSignal = new ObjectSignal();
      
      public var battleChangeChargeSignal:IntSignal = new IntSignal();
      
      public var removeAllUnitsSignal:NoneValueSignal = new NoneValueSignal();
      
      public var invalidPositionSignal:NoneValueSignal = new NoneValueSignal();
      
      public var onBattleAttackResponeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var stationIsNotUnderAttackSignal:NoneValueSignal = new NoneValueSignal();
      
      public var attackerDataUpdateSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _currentWeaponCategory:String;
      
      public var battleLog:GalaxyBattleLogData;
      
      public var battleRefightTimeSignal:StringSignal = new StringSignal();
      
      public var battleRefightDuration:Number;
      
      public var attackerData:GalaxyBattleAttackerVO;
      
      private var _inBattle:Boolean;
      
      public var unitSelectionManager:GalaxyBattleUnitSelectionManager = new GalaxyBattleUnitSelectionManager();
      
      private var battleActionCommandList:Dictionary;
      
      public var actionsPerFrame:int;
      
      public function GalaxyBattleData()
      {
         this.createActionCommandList();
         this.waveCount = INIT_WAVE;
         this.dispose();
         super();
      }
      
      private function createActionCommandList() : void
      {
         this.battleActionCommandList = new Dictionary();
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_ACTIONS] = new BACBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_START] = new BSTBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_CONTINUE] = new BSCBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_PLACE_UNITS] = new PLUBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_FIRE] = new BFIBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_HP] = new BHPBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_UNIT_DESTINATION] = new BUDBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_SPLASH_DAMAGE] = new BSDBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_BUFF] = new BBUBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_XP] = new BXPBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_RESOURCE] = new BRSBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_UNIT_SPEED] = new BUSBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_LOG] = new BLOBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_SPEEDUP] = new BSUBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_HONOR] = new BRHBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_UPDATE_BATTLE_UNIT] = new UBUBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_WAVE_END] = new BWEBattleActionCommand(this);
         this.battleActionCommandList[Constants_SFCommands.S2C_BATTLE_END] = new BENBattleActionCommand(this);
      }
      
      public function setUpBattle() : void
      {
         this.buildingsInBattleStateSignal.signal(true);
         this.setBattleState();
         this.battleState.init();
         this.battleState.setLayoutState();
         this.battleStartSignal.signal();
         if(this.attackerData.attackerId == GalaxyModel.userData.playerID)
         {
            this.layoutManager.notificationManager.addPortalUsedNotification();
         }
      }
      
      private function setBattleState() : void
      {
         if(GalaxyModel.stationData.isUserStation)
         {
            this.battleState = new DefenderBattleState(this);
            return;
         }
         if(this.attackerData.attackerId != GalaxyModel.userData.playerID)
         {
            this.battleState = new ObserverBattleState(this);
         }
         else if(this.attackerData.attackerId == GalaxyModel.userData.playerID)
         {
            this.battleState = new AttackerBattleState(this);
         }
      }
      
      public function parseBattleInfo(param1:Object, param2:Boolean = false) : void
      {
         this.dispose();
         if(param1 == null)
         {
            this.battleState = new NoBattleState(this);
         }
         else
         {
            this.parseAttackerData(param1);
            this.setBattleState();
         }
         this.battleState.parseBattleInfo(param1,param2);
      }
      
      public function parseAttackerData(param1:Object) : void
      {
         this.attackerData = new GalaxyBattleAttackerVO();
         this.attackerData.attackerId = param1.ID;
         this.attackerData.attackerName = param1.N;
         this.attackerData.level = param1.L;
         this.attackerData.allianceName = param1.AN;
         this.attackerData.factionId = param1.FID;
         this.attackerData.baseLocationX = param1.ABLX;
         this.attackerData.baseLocationY = param1.ABLY;
         this.attackerData.attackerBaseName = param1.ABN;
         if(param1.RBT)
         {
            this._battleDuration = param1.RBT * Constants_Time.SEC2MILLISEC + getTimer();
         }
         this.attackerDataUpdateSignal.signal();
      }
      
      public function attackEnemy() : void
      {
         if(this.waveCount == INIT_WAVE)
         {
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SBattleStartVO(GalaxyModel.userData.stationList.lastViewedOwnStationId));
         }
         else
         {
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SBattleContinueVO(GalaxyModel.userData.stationList.lastViewedOwnStationId));
         }
      }
      
      public function executeActionCommand(param1:String, param2:Object) : void
      {
         var _loc3_:BasicBattleActionCommand = null;
         if(DictionaryUtil.containsKey(this.battleActionCommandList,param1))
         {
            _loc3_ = this.battleActionCommandList[param1];
            _loc3_.parseData(param2);
            return;
         }
         throw new Error("Battle Action UNKNOWN " + param1);
      }
      
      public function workOffOldLists() : void
      {
         while(this.fireList.length > 0)
         {
            this.fireInstantSignal.signal(this.fireList.shift());
         }
      }
      
      private function signalBattleAction() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.actionsPerFrame)
         {
            if(Boolean(this.fireList) && this.fireList.length > 0)
            {
               this.fireStartSignal.signal(this.fireList.shift());
            }
            _loc1_++;
         }
         if(Boolean(this.fireList) && this.fireList.length == 0)
         {
            updateInterval = DEFAULT_UPDATE_DELAY;
         }
      }
      
      public function addUnit(param1:Object, param2:Boolean = false) : void
      {
         var _loc3_:int = int(param1.OID);
         var _loc4_:int = int(param1.WID);
         var _loc5_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc4_) as GalaxyWorldObjectVO;
         var _loc6_:MovementComponent = new MovementComponent();
         _loc5_.addComponent(_loc6_);
         _loc5_.loadFromParamObject(param1);
         _loc6_.x = param1.X;
         _loc6_.y = param1.Y;
         var _loc7_:FightComponent = new FightComponent();
         _loc7_.alreadyPorted = param2;
         _loc5_.addComponent(_loc7_);
         var _loc8_:HealthComponent = _loc5_.getComponent(HealthComponent.TYPE) as HealthComponent;
         _loc8_.hitpoints = param1.HP;
         _loc8_.maxHitpoints = param1.MHP;
         _loc5_.width = 1;
         _loc5_.height = 1;
         _loc5_.wasOnMap = true;
         this.unitsInFight[_loc3_] = _loc5_;
         this.unitSelectionManager.addFightingUnit(_loc3_,_loc5_);
         this.voObserverManager.subscribeOnce(_loc5_);
         this.changeNewUnitsSignal.signal(_loc5_);
      }
      
      public function getSelectedPlacedUnits(param1:Point) : Array
      {
         return this.unitSelectionManager.getSelectedPlacedUnits(param1);
      }
      
      public function moveUnit(param1:Object) : void
      {
         var _loc3_:MovementComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc2_:int = int(param1.OID);
         if(DictionaryUtil.containsKey(this.unitsInFight,_loc2_))
         {
            _loc4_ = this.unitsInFight[_loc2_] as GalaxyWorldObjectVO;
            _loc3_ = _loc4_.getComponent(MovementComponent.TYPE) as MovementComponent;
            if(_loc3_.targetPosition)
            {
               _loc3_.x = _loc3_.targetPosition.x;
               _loc3_.y = _loc3_.targetPosition.y;
            }
            _loc3_.x = param1.X ? Number(param1.X) : Number(param1.CX);
            _loc3_.y = param1.Y ? Number(param1.Y) : Number(param1.CY);
            _loc3_.targetPosition = new Point(param1.DX,param1.DY);
            this.moveUnitSignal.signal(_loc4_);
         }
      }
      
      public function addUnitToSelected(param1:int, param2:int = 1) : void
      {
         if(this.unitSelectionManager.addUnitToSelected(param1,param2))
         {
            this.changeSelectedSignal.signal();
         }
      }
      
      public function removeUnitFromSelected(param1:int) : void
      {
         this.unitSelectionManager.removeUnitFromSelected(param1);
         this.changeSelectedSignal.signal();
      }
      
      public function get unitsSelectedSize() : int
      {
         return this.unitSelectionManager.unitsSelectedSize;
      }
      
      public function getAmountofFightingUnits(param1:int) : int
      {
         return this.unitSelectionManager.getAmountofFightingUnitsByWodId(param1);
      }
      
      public function selectDistanceWeapon(param1:int) : void
      {
         this.selectedDistanceWeapon = param1;
         this.changeSelectedSignal.signal();
      }
      
      public function deselectDistanceWeapon() : void
      {
         this.selectedDistanceWeapon = -1;
         this.changeSelectedSignal.signal();
      }
      
      public function get hasDistanceWeaponSelected() : Boolean
      {
         return this._selectedDistanceWeapon > 0;
      }
      
      public function set distanceWeaponCharge(param1:int) : void
      {
         this._distanceWeaponCharge = param1;
         this.battleChangeChargeSignal.signal(this._distanceWeaponCharge);
      }
      
      public function get distanceWeaponCharge() : int
      {
         return this._distanceWeaponCharge;
      }
      
      public function get selectedDistanceWeapon() : int
      {
         return this._selectedDistanceWeapon;
      }
      
      public function set selectedDistanceWeapon(param1:int) : void
      {
         this._selectedDistanceWeapon = param1;
      }
      
      public function get battleDuration() : Number
      {
         return this._battleDuration;
      }
      
      public function setBattleDuration() : void
      {
         this._battleDuration = SharedBalancing.BATTLE_MAX_DURATION_SECONDS * Constants_Time.SEC2MILLISEC + getTimer();
      }
      
      public function set waveCount(param1:int) : void
      {
         this._waveCount = param1;
      }
      
      public function get waveCount() : int
      {
         return this._waveCount;
      }
      
      public function get currentWeaponCategory() : String
      {
         return this._currentWeaponCategory;
      }
      
      public function set currentWeaponCategory(param1:String) : void
      {
         this._currentWeaponCategory = param1;
         this.changeCurrentWeaponCategorySignal.signal();
      }
      
      public function get unitsSelected() : Dictionary
      {
         return this.unitSelectionManager.unitsSelected;
      }
      
      public function trackUnitAmountOnBattleStart() : void
      {
         this.unitSelectionManager.trackUnitAmountOnBattleStart();
      }
      
      public function getUnitAmountOnBattleStart(param1:int) : int
      {
         return this.unitSelectionManager.getUnitAmountOnBattleStart(param1);
      }
      
      public function getUnitListOnBattleStart() : Vector.<int>
      {
         return this.unitSelectionManager.getUnitListOnBattleStart();
      }
      
      public function set inBattle(param1:Boolean) : void
      {
         this._inBattle = param1;
      }
      
      public function get inBattle() : Boolean
      {
         return this._inBattle;
      }
      
      public function get freeCapacity() : int
      {
         return this.unitSelectionManager.freeCapacity;
      }
      
      public function get isPlayerObserver() : Boolean
      {
         return this.battleState.isObserver();
      }
      
      public function get isBattleInStation() : Boolean
      {
         var _loc1_:Boolean = this.battleState == null || this.battleState is NoBattleState;
         return !_loc1_;
      }
      
      public function get isPlayerAttacker() : Boolean
      {
         return this.attackerData.attackerId == GalaxyModel.userData.playerID;
      }
      
      public function resetBattleState() : void
      {
         this.battleState = new NoBattleState(this);
      }
      
      public function progressTimeLeftInSeconds() : void
      {
         var _loc1_:Number = NaN;
         if(!this.battleLog && this._battleDuration > 0)
         {
            _loc1_ = Math.ceil((this._battleDuration - getTimer()) * Constants_Time.MILLISEC2SEC);
            if(_loc1_ > 0)
            {
               this.battleDurationSignal.signal(TimeStringHelper.getShortTimeStringBySeconds(_loc1_,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
            }
         }
      }
      
      public function progressRefightTime() : void
      {
         var _loc1_:Number = NaN;
         if(this.battleRefightDuration > 0)
         {
            _loc1_ = Math.ceil((this.battleRefightDuration - getTimer()) * Constants_Time.MILLISEC2SEC);
            this.battleRefightTimeSignal.signal(TimeStringHelper.getShortTimeStringBySeconds(_loc1_,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
         }
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         this.progressTimeLeftInSeconds();
         this.progressRefightTime();
         this.signalBattleAction();
         this.voObserverManager.notify(param1);
      }
      
      override public function destroy() : void
      {
         this.waveCount = INIT_WAVE;
         this.attackerData = new GalaxyBattleAttackerVO();
         this.dispose();
         super.destroy();
      }
      
      public function dispose() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         updateInterval = DEFAULT_UPDATE_DELAY;
         this.voObserverManager.unsubscribeAllObserver();
         for each(_loc1_ in this.unitsInFight)
         {
            delete this.unitsInFight[_loc1_.objectID];
            _loc1_.destroy();
            _loc1_ = null;
         }
         this.fireList = new Vector.<BattleActionFireVO>();
         this.hpChangeList = new Vector.<BattleActionHpVO>();
         this.unitsInFight = new Dictionary();
         this._selectedDistanceWeapon = -1;
         this._distanceWeaponCharge = 0;
         this._battleDuration = 0;
         this.battleLog = null;
         this.unitsSpeedBoost = 1;
         this.battleRefightDuration = 0;
         this.battleState.dispose();
         this.unitSelectionManager.dispose();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

