package com.goodgamestudios.galaxy.model.components.alliance.basicdata
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.shared.AlliancePosition;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.factories.AllianceChronicCreator;
   import com.goodgamestudios.galaxy.factories.AllianceEffectVOCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.IAllianceChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceDiplomacyVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberVO;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.misc.VectorSortHelper;
   import com.goodgamestudios.signal.BooleanSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.utils.Dictionary;
   
   public class GalaxyAllianceOwnData extends GalaxyAllianceBasicData
   {
      
      private var _messageOfTheDay:String;
      
      private var _chronicList:Vector.<IAllianceChronicProxy>;
      
      private var _availableAllianceEffects:Dictionary;
      
      private var _purchasedEffects:Vector.<AllianceEffectVO>;
      
      private var _memberStatus:int;
      
      private var _maxMemberCount:int;
      
      private var _allianceXP:int;
      
      private var _donatedEnergy:int;
      
      private var _donatedSilicon:int;
      
      private var _donatedTitan:int;
      
      private var _donatedPremium:int;
      
      private var _bonusBattleXP:Number;
      
      private var _bonusDamage:Number;
      
      private var _bonusShield:Number;
      
      private var _bonusUnitProductionSpeed:Number;
      
      private var _bonusResearchSpeed:Number;
      
      private var _bonusBuildingBuildSpeed:Number;
      
      private var _totalHonor:Number;
      
      public var messageOfTheDayChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceNameChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceDescriptionChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceInfoChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceMemberlistChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceDonatedRessourcesChangeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceChronicUpdateSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceHonorChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceXPChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceMedalCountChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var leftAllianceSignal:NoneValueSignal = new NoneValueSignal();
      
      public var joinedAllianceSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceEffectChanged:NoneValueSignal = new NoneValueSignal();
      
      public var resourceDonationSucceed:NoneValueSignal = new NoneValueSignal();
      
      public var allianceMsgSucceed:NoneValueSignal = new NoneValueSignal();
      
      public var allianceMemberStatusChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isAcceptingRequestChangedSignal:BooleanSignal = new BooleanSignal();
      
      private var effectVOCreator:AllianceEffectVOCreator = new AllianceEffectVOCreator();
      
      private var effectTypeArray:Array;
      
      private var _chronicProxyCreator:AllianceChronicCreator = new AllianceChronicCreator();
      
      protected var _memberList:Vector.<AllianceMemberVO>;
      
      public function GalaxyAllianceOwnData()
      {
         super();
         updateInterval = 500;
         this.createAllianceEffectVOs(GalaxyModel.worldObjectData.wodXmlElements);
      }
      
      public function get memberList() : Vector.<AllianceMemberVO>
      {
         return this._memberList;
      }
      
      public function getAllianceDiplomacyStatus(param1:int) : int
      {
         var _loc3_:AllianceDiplomacyVO = null;
         var _loc2_:int = Constants_Alliance.DIPLOMACY_NONE;
         for each(_loc3_ in _diplomacies)
         {
            if(_loc3_.allianceId == param1)
            {
               _loc2_ = _loc3_.status;
            }
         }
         return _loc2_;
      }
      
      public function isDiplomacyEnabled(param1:int) : Boolean
      {
         return this.getAllianceDiplomacyStatus(param1) >= 0;
      }
      
      public function parseAOI(param1:Object) : void
      {
         _allianceId = param1.AID;
         _allianceName = param1.N;
         _allianceDescription = TextValide.parseChatJSONMessage(param1.D);
         this._messageOfTheDay = TextValide.parseChatJSONMessage(param1.A);
         _faction = param1.F;
         _alliancePower = param1.P;
         this._donatedTitan = param1.DT;
         this._donatedSilicon = param1.DS;
         this._donatedEnergy = param1.DE;
         this._donatedPremium = param1.DP;
         _isAcceptingRequests = param1.AMR;
         parseMedalCount(param1.MC);
         _currentHonor = param1.CH;
         this._totalHonor = param1.TH;
         this._allianceXP = param1.XP;
         _allianceRank = param1.AR ? int(param1.AR) : 0;
         this.parseAllianceEffects(param1);
         this.allianceInfoChangedSignal.signal();
         this.allianceNameChangedSignal.signal();
         this.allianceDescriptionChangedSignal.signal();
      }
      
      private function parseAllianceEffects(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc5_:AllianceEffectVO = null;
         var _loc2_:Array = param1.AE;
         this._purchasedEffects = new Vector.<AllianceEffectVO>();
         var _loc3_:Array = this.effectTypeArray.concat([]);
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = this._availableAllianceEffects[_loc4_];
            _loc3_.splice(_loc3_.indexOf(_loc5_.effectType),1);
            this._purchasedEffects.push(_loc5_);
         }
         this.addMissingEffects(_loc3_);
         this.handleAllianceEffects();
         this.sortEffectList();
         this.allianceEffectChanged.signal();
      }
      
      private function addMissingEffects(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:AllianceEffectVO = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = this.getEffectVOByStep(0,_loc2_);
            this._purchasedEffects.push(_loc3_);
         }
      }
      
      private function upgradeEffect(param1:int) : void
      {
         var _loc3_:AllianceEffectVO = null;
         var _loc2_:AllianceEffectVO = this._availableAllianceEffects[param1];
         for each(_loc3_ in this._purchasedEffects)
         {
            if(_loc3_.name == _loc2_.name)
            {
               this._purchasedEffects.splice(this._purchasedEffects.indexOf(_loc3_),1);
            }
         }
         this._purchasedEffects.push(_loc2_);
         this.handleAllianceEffects();
         this.sortEffectList();
         this.allianceEffectChanged.signal();
      }
      
      private function sortEffectList() : void
      {
         VectorSortHelper.sort(this._purchasedEffects,this.sortEffectListBySortId);
      }
      
      protected function sortEffectListBySortId(param1:AllianceEffectVO, param2:AllianceEffectVO) : int
      {
         if(param1.sortId < param2.sortId)
         {
            return -1;
         }
         if(param1.sortId > param2.sortId)
         {
            return 1;
         }
         return 0;
      }
      
      public function getStepSizeForEffect(param1:String, param2:int) : int
      {
         var _loc5_:AllianceEffectVO = null;
         var _loc3_:int = -1;
         var _loc4_:int = -1;
         for each(_loc5_ in this._availableAllianceEffects)
         {
            if(_loc5_.effectType == param1 && _loc5_.step == param2 - 1)
            {
               _loc3_ = _loc5_.value;
            }
            if(_loc5_.effectType == param1 && _loc5_.step == param2)
            {
               _loc4_ = _loc5_.value;
            }
         }
         return _loc4_ - _loc3_;
      }
      
      public function parseAMM() : void
      {
         this.allianceMsgSucceed.signal();
      }
      
      public function parseAMP(param1:Object) : void
      {
         var _loc4_:AllianceMemberVO = null;
         var _loc2_:int = int(param1.PID);
         var _loc3_:int = int(param1.AP);
         for each(_loc4_ in this.memberList)
         {
            if(_loc4_.playerId == _loc2_)
            {
               _loc4_.position = _loc3_;
               break;
            }
         }
         if(_loc2_ == GalaxyModel.userData.playerID)
         {
            this._memberStatus = _loc3_;
         }
         this._memberList.sort(this.sortMemberList);
         this.updateOwnerInfo(_loc2_);
         this.allianceMemberStatusChangedSignal.signal();
      }
      
      public function parseAML(param1:Array) : void
      {
         var _loc2_:Object = null;
         this._memberList = new Vector.<AllianceMemberVO>();
         for each(_loc2_ in param1)
         {
            this._memberList.push(this.parseMemberFromObject(_loc2_));
            this.updateOwnerInfo(_loc2_.MID);
         }
         this._memberList.sort(this.sortMemberList);
         this.allianceMemberlistChangedSignal.signal();
      }
      
      public function parseAMI(param1:Object) : void
      {
         var _loc3_:AllianceMemberVO = null;
         var _loc2_:int = int(param1.MID);
         for each(_loc3_ in this._memberList)
         {
            if(_loc3_.playerId == _loc2_)
            {
               this.parseMemberFromObject(param1,_loc3_);
            }
         }
         this.updateOwnerInfo(_loc2_);
         this.allianceMemberlistChangedSignal.signal();
      }
      
      public function parseARC(param1:Object) : void
      {
         _isAcceptingRequests = param1.A;
         this.isAcceptingRequestChangedSignal.signal(_isAcceptingRequests);
      }
      
      public function parseARD() : void
      {
         this.resourceDonationSucceed.signal();
      }
      
      public function parseACA(param1:Object) : void
      {
         this._messageOfTheDay = TextValide.parseChatJSONMessage(param1.AM);
         this.messageOfTheDayChangedSignal.signal();
      }
      
      public function parseADD() : void
      {
         this.resourceDonationSucceed.signal();
      }
      
      public function parseACN(param1:Object) : void
      {
         var _loc2_:String = param1.AN;
         _allianceName = _loc2_;
         this.allianceNameChangedSignal.signal();
      }
      
      public function parseAMBA(param1:Object) : void
      {
         var _loc2_:AllianceMemberVO = null;
         if(!this._memberList)
         {
            return;
         }
         for each(_loc2_ in this._memberList)
         {
            if(param1.MID == _loc2_.playerId)
            {
               return;
            }
         }
         this._memberList.push(this.parseMemberFromObject(param1));
         this._memberList.sort(this.sortMemberList);
         this.updateOwnerInfo(param1.MID);
         this.allianceMemberlistChangedSignal.signal();
      }
      
      public function parseAMBR(param1:Object) : void
      {
         var _loc4_:AllianceMemberVO = null;
         var _loc2_:int = int(param1.PID);
         if(_loc2_ == GalaxyModel.userData.playerID)
         {
            this.onLeaveAlliance();
            return;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.memberList.length)
         {
            _loc4_ = this.memberList[_loc3_];
            if(_loc4_.playerId == _loc2_)
            {
               this.memberList.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
         this.updateOwnerInfo(_loc2_);
         this.allianceMemberlistChangedSignal.signal();
      }
      
      private function onLeaveAlliance() : void
      {
         this.destroy();
         this.leftAllianceSignal.signal();
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_ON_LEAVE_ALLIANCE);
      }
      
      public function parseARI(param1:Object) : void
      {
         this._donatedEnergy = param1.DE;
         this._donatedPremium = param1.DP;
         this._donatedSilicon = param1.DS;
         this._donatedTitan = param1.DT;
         this.allianceDonatedRessourcesChangeSignal.signal();
      }
      
      public function parseACD(param1:Object) : void
      {
         var _loc2_:String = param1.AD;
         _loc2_ = TextValide.parseChatJSONMessage(_loc2_);
         _allianceDescription = _loc2_;
         this.allianceDescriptionChangedSignal.signal();
      }
      
      public function parseALM() : void
      {
         this.onLeaveAlliance();
      }
      
      public function parseAHC(param1:Object) : void
      {
         _currentHonor = param1.CH;
         this._totalHonor = param1.TH;
         this.allianceHonorChangedSignal.signal();
      }
      
      public function parseALC(param1:Object) : void
      {
         var _loc2_:IAllianceChronicProxy = null;
         var _loc4_:* = undefined;
         this._chronicList = new Vector.<IAllianceChronicProxy>();
         var _loc3_:Array = param1.AC;
         for each(_loc4_ in _loc3_)
         {
            _loc2_ = this._chronicProxyCreator.create(_loc4_);
            this._chronicList.push(_loc2_);
         }
         this.sortChronic();
         this.allianceChronicUpdateSignal.signal();
      }
      
      public function parseALCN(param1:Object) : void
      {
         var _loc2_:IAllianceChronicProxy = null;
         _loc2_ = this._chronicProxyCreator.create(param1);
         if(this._chronicList == null)
         {
            this._chronicList = new Vector.<IAllianceChronicProxy>();
         }
         this._chronicList.push(_loc2_);
         this.sortChronic();
         this.allianceChronicUpdateSignal.signal();
      }
      
      public function parseAMA(param1:Object) : void
      {
         parseMedalCount(param1.MC);
         this.allianceMedalCountChangedSignal.signal();
      }
      
      public function parseAXC(param1:Object) : void
      {
         this._allianceXP = param1.XP;
         this.allianceXPChangedSignal.signal();
      }
      
      private function sortChronic() : void
      {
         this._chronicList.sort(this.sortChronicByTime);
      }
      
      private function sortChronicByTime(param1:IAllianceChronicProxy, param2:IAllianceChronicProxy) : Number
      {
         if(param1.secondsSinceHappened > param2.secondsSinceHappened)
         {
            return -1;
         }
         if(param1.secondsSinceHappened < param2.secondsSinceHappened)
         {
            return 1;
         }
         return 0;
      }
      
      public function parseAFI(param1:Object) : void
      {
         var _loc2_:int = int(param1.WID);
         this.upgradeEffect(_loc2_);
      }
      
      public function get chronicList() : Vector.<IAllianceChronicProxy>
      {
         return this._chronicList;
      }
      
      public function get force() : int
      {
         var _loc2_:AllianceMemberVO = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.memberList)
         {
            _loc1_ += _loc2_.level;
         }
         return _loc1_;
      }
      
      public function get playerIsAllied() : Boolean
      {
         return allianceId != Constants_Alliance.NOT_IN_ALLIANCE;
      }
      
      public function get isNormalMember() : Boolean
      {
         return this.memberStatus == AlliancePosition.MEMBER;
      }
      
      public function isLeader() : Boolean
      {
         return this.memberStatus == AlliancePosition.LEADER;
      }
      
      public function isRepresentative() : Boolean
      {
         return this.memberStatus == AlliancePosition.REPRESENTATIVE;
      }
      
      public function isInSameAlliance(param1:int) : Boolean
      {
         var _loc2_:AllianceMemberVO = null;
         for each(_loc2_ in this.memberList)
         {
            if(_loc2_.playerId == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get messageOfTheDay() : String
      {
         return this._messageOfTheDay;
      }
      
      public function get effectVOs() : Vector.<AllianceEffectVO>
      {
         return this._purchasedEffects;
      }
      
      public function getEffectByType(param1:String) : AllianceEffectVO
      {
         var _loc2_:AllianceEffectVO = null;
         for each(_loc2_ in this._purchasedEffects)
         {
            if(_loc2_.effectType == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getNextHigherEffectByType(param1:String) : AllianceEffectVO
      {
         var _loc3_:AllianceEffectVO = null;
         var _loc2_:AllianceEffectVO = this.getEffectByType(param1);
         for each(_loc3_ in this._availableAllianceEffects)
         {
            if(_loc3_.effectType == _loc2_.effectType)
            {
               if(_loc3_.step == _loc2_.step + 1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function get memberStatus() : int
      {
         var _loc1_:AllianceMemberVO = null;
         if(this._memberStatus == Constants_Alliance.NOT_IN_ALLIANCE)
         {
            for each(_loc1_ in this._memberList)
            {
               if(_loc1_.playerId == GalaxyModel.userData.playerID)
               {
                  this._memberStatus = _loc1_.position;
               }
            }
         }
         return this._memberStatus;
      }
      
      public function get donatedEnergy() : int
      {
         return this._donatedEnergy;
      }
      
      public function get donatedSilicon() : int
      {
         return this._donatedSilicon;
      }
      
      public function get donatedTitan() : int
      {
         return this._donatedTitan;
      }
      
      public function get donatedPremium() : int
      {
         return this._donatedPremium;
      }
      
      public function get memberCount() : int
      {
         var _loc1_:int = 0;
         if(this._memberList)
         {
            _loc1_ = int(this._memberList.length);
         }
         else
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function get maxMembers() : int
      {
         return this._maxMemberCount;
      }
      
      public function get maxMembersTotal() : int
      {
         var _loc1_:AllianceEffectVO = null;
         for each(_loc1_ in this._purchasedEffects)
         {
            if(Constants_Alliance.EFFECT_MEMBER_LIMIT == _loc1_.effectType)
            {
               return _loc1_.maxValue;
            }
         }
         return -1;
      }
      
      private function createAllianceEffectVOs(param1:Dictionary) : void
      {
         var _loc2_:WodElementVO = null;
         var _loc3_:AllianceEffectVO = null;
         this._availableAllianceEffects = new Dictionary();
         this.effectTypeArray = new Array();
         for each(_loc2_ in param1)
         {
            if(_loc2_.group == AllianceEffectVOCreator.GROUP_ID)
            {
               _loc3_ = this.effectVOCreator.create(_loc2_);
               this._availableAllianceEffects[_loc2_.wodID] = _loc3_;
               if(this.effectTypeArray.indexOf(_loc3_.effectType) == -1)
               {
                  this.effectTypeArray.push(_loc3_.effectType);
               }
            }
         }
      }
      
      private function handleAllianceEffects() : void
      {
         var _loc1_:AllianceEffectVO = null;
         for each(_loc1_ in this._purchasedEffects)
         {
            switch(_loc1_.effectType)
            {
               case Constants_Alliance.EFFECT_MEMBER_LIMIT:
                  this.handleMemberLimit(_loc1_);
            }
         }
      }
      
      private function getEffectVOByStep(param1:int, param2:String) : AllianceEffectVO
      {
         var _loc3_:AllianceEffectVO = null;
         for each(_loc3_ in this._availableAllianceEffects)
         {
            if(_loc3_.effectType == param2 && _loc3_.step == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      private function handleMemberLimit(param1:AllianceEffectVO) : void
      {
         this._maxMemberCount = param1.value;
      }
      
      override public function destroy() : void
      {
         this._messageOfTheDay = null;
         this._chronicList = null;
         this._purchasedEffects = null;
         this._memberStatus = Constants_Alliance.NOT_IN_ALLIANCE;
         this._maxMemberCount = 0;
         this._donatedEnergy = 0;
         this._donatedSilicon = 0;
         this._donatedTitan = 0;
         this._donatedPremium = 0;
         _faction = 0;
         this._bonusBattleXP = 0;
         this._bonusDamage = 0;
         this._bonusShield = 0;
         this._bonusUnitProductionSpeed = 0;
         this._bonusResearchSpeed = 0;
         this._bonusBuildingBuildSpeed = 0;
         this._memberList = null;
         this.allianceInfoChangedSignal.signal();
         GalaxyModel.chatData.destroy();
         super.destroy();
      }
      
      private function parseMemberFromObject(param1:Object, param2:AllianceMemberVO = null) : AllianceMemberVO
      {
         if(param2 == null)
         {
            param2 = new AllianceMemberVO();
         }
         param2.name = param1.N;
         param2.currentHonor = param1.CH;
         param2.playerId = param1.MID;
         param2.xp = param1.XP;
         param2.level = SharedBalancing.calcLevelFromXP(param2.xp);
         param2.lastLogin = param1.SSLL;
         param2.isOnline = param1.IO;
         param2.position = param1.AP;
         param2.donatedTitan = param1.DT;
         param2.donatedEnergy = param1.DE;
         param2.donatedSilicon = param1.DS;
         param2.donatedPremium = param1.DP;
         param2.baseX = param1.BLX;
         param2.baseY = param1.BLY;
         param2.playerRank = param1.R;
         return param2;
      }
      
      private function updateOwnerInfo(param1:int) : void
      {
         GalaxyModel.ownerData.updateOwnerInfo(param1);
      }
      
      private function sortMemberList(param1:AllianceMemberVO, param2:AllianceMemberVO) : Number
      {
         if(param1.position < param2.position)
         {
            return -1;
         }
         if(param1.position > param2.position)
         {
            return 1;
         }
         if(param1.playerRank < param2.playerRank)
         {
            return -1;
         }
         if(param1.playerRank > param2.playerRank)
         {
            return 1;
         }
         return 0;
      }
      
      public function get totalHonor() : Number
      {
         return this._totalHonor;
      }
      
      public function get allianceXP() : int
      {
         return this._allianceXP;
      }
   }
}

