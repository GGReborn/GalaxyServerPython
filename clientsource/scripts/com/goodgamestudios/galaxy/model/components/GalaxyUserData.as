package com.goodgamestudios.galaxy.model.components
{
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.basic.model.components.BasicUserData;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.galaxy.model.components.userdata.StationListVO;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.dialogs.levelup.GalaxyLevelUpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.levelup.properties.GalaxyLevelUpDialogProperties;
   import com.goodgamestudios.observer.IUpdatable;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   
   public class GalaxyUserData extends BasicUserData implements IUpdatable
   {
      
      protected var _nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int = 10;
      
      public var firstLogin:Boolean = false;
      
      private var _hasValidatedEmail:Boolean = false;
      
      private var _stationList:StationListVO;
      
      private var _premium:Number;
      
      private var _userXP:int;
      
      private var _userLevel:int;
      
      private var _userXPcurrentLevel:int;
      
      private var _userXPtoNextLevel:int;
      
      private var _isPayUser:Boolean;
      
      public var loginErrorSignal:IntSignal = new IntSignal();
      
      public var setNameSignal:ArraySignal = new ArraySignal();
      
      public var setStationNameSignal:ArraySignal = new ArraySignal();
      
      public var setFactionSignal:IntSignal = new IntSignal();
      
      public var registrationErrorSignal:IntSignal = new IntSignal();
      
      public var mailVerificationErrorSignal:StringSignal = new StringSignal();
      
      public var premiumChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var xpChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var playerIdentityChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var levelUpChangeSignal:IntSignal = new IntSignal();
      
      public var stationListChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var repairInfoSetSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _noobProtected:Boolean;
      
      public function GalaxyUserData()
      {
         this.destroy();
         this.updateInterval = 500;
         super();
      }
      
      public function parse_GPI(param1:Object) : void
      {
         userID = param1.UID;
         playerID = param1.PID;
         userName = param1.PN;
         _email = param1.E;
         this._hasValidatedEmail = param1.V;
         this._isPayUser = param1.PU;
         this.playerIdentityChangeSignal.signal();
      }
      
      public function parseCBN(param1:Object) : void
      {
         var _loc2_:IOuterSpaceObjectVO = this.stationList.getStationVOByID(param1.SID);
         if(_loc2_)
         {
            _loc2_.stationNameString = param1.BN;
         }
         this.stationListChangeSignal.signal();
      }
      
      public function parse_GCU(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._premium = param1.P;
         this.premiumChangeSignal.signal();
      }
      
      public function get premium() : Number
      {
         return this._premium;
      }
      
      public function parse_GXP(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._userXP = param1.XP;
         this._userLevel = param1.LVL;
         this._userXPcurrentLevel = param1.XPFCL;
         this._userXPtoNextLevel = param1.XPTNL;
         this.xpChangeSignal.signal();
      }
      
      public function parse_GLU(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._userLevel = param1.L;
         this.levelUpChangeSignal.signal(this._userLevel);
         this.createLevelUpDialog();
      }
      
      private function createLevelUpDialog() : void
      {
         var _loc1_:GalaxyLevelUpDialogProperties = new GalaxyLevelUpDialogProperties();
         _loc1_.newLevel = this._userLevel;
         _loc1_.incrementHitPoints = Math.round(SharedBalancing.calcPercentualHpBonusFromLevel(this._userLevel) - SharedBalancing.calcPercentualHpBonusFromLevel(this._userLevel - 1));
         _loc1_.incrementDamage = Math.round(SharedBalancing.calcPercentualHpBonusFromLevel(this._userLevel) - SharedBalancing.calcPercentualDamageBonusFromLevel(this._userLevel - 1));
         _loc1_.rewardPremium = SharedBalancing.calcPremiumBonusForLevelUp(this._userLevel);
         _loc1_.rewardTitan = SharedBalancing.calcTitanBonusForLevelUp(this._userLevel);
         _loc1_.rewardSilicon = SharedBalancing.calcSiliconBonusForLevelUp(this._userLevel);
         _loc1_.rewardEnergy = SharedBalancing.calcEnergyBonusForLevelUp(this._userLevel);
         GalaxyDialogHandler.getInstance().registerDialogs(GalaxyLevelUpDialog.NAME,_loc1_,true,BasicDialogHandler.PRIORITY_HIGH);
      }
      
      public function get userXP() : int
      {
         return this._userXP;
      }
      
      public function set userXP(param1:int) : void
      {
         this._userXP = param1;
      }
      
      public function get userLevel() : int
      {
         return this._userLevel;
      }
      
      public function get userXPcurrentLevel() : int
      {
         return SharedBalancing.calcXpFromLevel(this._userLevel);
      }
      
      public function get userXPtoNextLevel() : int
      {
         return SharedBalancing.calcXpFromLevel(this._userLevel + 1) - this._userXP;
      }
      
      public function get userXPcurrentLevelRange() : int
      {
         return SharedBalancing.calcXpFromLevel(this._userLevel + 1) - this.userXPcurrentLevel;
      }
      
      public function get xpPercentToNextLevel() : Number
      {
         if(this.userXPtoNextLevel == 0 || this.userXPcurrentLevelRange == 0)
         {
            return 0.5;
         }
         return 1 - this.userXPtoNextLevel / this.userXPcurrentLevelRange;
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
         var _loc2_:IOuterSpaceObjectVO = null;
         for each(_loc2_ in this._stationList.list)
         {
            _loc2_.update(param1);
         }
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
         this.firstLogin = false;
         this._hasValidatedEmail = false;
         this._premium = -1;
         this._userXP = -1;
         this._userLevel = -1;
         this._userXPcurrentLevel = -1;
         this._userXPtoNextLevel = -1;
         this._isPayUser = false;
         this._stationList = new StationListVO();
      }
      
      public function parse_GSL(param1:Object) : void
      {
         this._stationList.ownerID = playerID;
         if(!param1)
         {
            return;
         }
         this._stationList.parseStationList(param1);
         this.stationListChangeSignal.signal();
      }
      
      public function parseCSR(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:IOuterSpaceObjectVO = null;
         var _loc5_:Number = NaN;
         var _loc2_:Array = param1.S;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = this.stationList.getStationVOByID(_loc3_.SID);
            _loc5_ = Number(_loc3_.RRT);
            _loc4_.parseRepairInfo(_loc5_);
         }
         this.repairInfoSetSignal.signal();
      }
      
      public function parseRepairInfo(param1:Number, param2:Number) : void
      {
         var _loc3_:IOuterSpaceObjectVO = this.getOwnStationByID(param1);
         if(_loc3_)
         {
            _loc3_.parseRepairInfo(param2);
            this.repairInfoSetSignal.signal();
         }
      }
      
      public function getOwnStationByID(param1:int) : IOuterSpaceObjectVO
      {
         var _loc2_:IOuterSpaceObjectVO = null;
         for each(_loc2_ in this._stationList.list)
         {
            if(param1 == _loc2_.objectID)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get stationList() : StationListVO
      {
         return this._stationList;
      }
      
      public function get hasOutposts() : Boolean
      {
         return this._stationList.list.length > 1;
      }
      
      public function get noobProtected() : Boolean
      {
         return this._noobProtected;
      }
      
      public function set noobProtected(param1:Boolean) : void
      {
         this._noobProtected = param1;
      }
      
      public function get hasValidatedEmail() : Boolean
      {
         return this._hasValidatedEmail;
      }
      
      public function onChangefactionId(param1:int) : void
      {
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnInfoVO();
         _loc2_.factionId = param1;
         this.setFactionSignal.signal(param1);
         this.playerIdentityChangeSignal.signal();
      }
      
      public function get isPayUser() : Boolean
      {
         return this._isPayUser;
      }
      
      public function get usernameOrEmail() : String
      {
         var _loc1_:String = null;
         if(Boolean(GalaxyModel.userData.loginName) && GalaxyModel.userData.loginName != "")
         {
            _loc1_ = GalaxyModel.userData.loginName;
         }
         else
         {
            _loc1_ = GalaxyModel.userData.email;
         }
         return _loc1_;
      }
   }
}

