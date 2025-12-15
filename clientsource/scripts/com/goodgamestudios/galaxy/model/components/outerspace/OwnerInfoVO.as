package com.goodgamestudios.galaxy.model.components.outerspace
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.honor.MedalCountVO;
   
   public class OwnerInfoVO
   {
      
      public var playerID:int;
      
      public var playerName:String;
      
      public var playerLevel:int;
      
      public var playerRank:int;
      
      public var factionId:int;
      
      public var honor:int;
      
      public var famePoints:int;
      
      public var activityPoints:int;
      
      public var numFriends:int;
      
      public var isRuin:Boolean;
      
      public var allianceID:int = -1;
      
      public var allianceRank:int;
      
      public var allianceName:String = "";
      
      public var allianceFame:int;
      
      public var medalCountVO:MedalCountVO;
      
      public var currentHonor:Number;
      
      private var _stationsPosList:Vector.<OwnerStationListVO>;
      
      public function OwnerInfoVO()
      {
         super();
      }
      
      public function fillFromParamObject(param1:Object) : void
      {
         this.playerID = param1.OID;
         this.playerName = param1.N;
         this.playerLevel = param1.L;
         this.playerRank = param1.R;
         this.honor = param1.H;
         this.activityPoints = param1.PA;
         this.famePoints = param1.CF;
         this.numFriends = param1.BA;
         this.allianceID = param1.AID;
         this.allianceRank = param1.AR;
         this.allianceName = param1.AN ? param1.AN : "";
         this.allianceFame = param1.ACF;
         this.factionId = param1.F;
         this.currentHonor = param1.CH;
         this.parseMedalCount(param1.MC);
         this.parseStationList(param1.SP);
      }
      
      private function parseStationList(param1:Array) : void
      {
         var _loc2_:OwnerStationListVO = null;
         var _loc3_:Object = null;
         this._stationsPosList = new Vector.<OwnerStationListVO>();
         for each(_loc3_ in param1)
         {
            _loc2_ = new OwnerStationListVO();
            _loc2_.id = _loc3_.ID;
            _loc2_.x = _loc3_.X;
            _loc2_.y = _loc3_.Y;
            _loc2_.name = _loc3_.SN;
            this._stationsPosList.push(_loc2_);
         }
      }
      
      public function get activityInPercent() : int
      {
         return 1;
      }
      
      public function get isInAlliance() : Boolean
      {
         return this.allianceID != Constants_Alliance.NOT_IN_ALLIANCE;
      }
      
      public function get allianceFameRank() : int
      {
         return 1;
      }
      
      public function get stationsPosList() : Vector.<OwnerStationListVO>
      {
         return this._stationsPosList;
      }
      
      public function get isOwnOwnerInfo() : Boolean
      {
         return this.playerID == GalaxyModel.userData.playerID;
      }
      
      private function parseMedalCount(param1:Array) : void
      {
         this.medalCountVO = new MedalCountVO();
         if(param1)
         {
            this.medalCountVO = new MedalCountVO();
            this.medalCountVO.goldCount = param1[0];
            this.medalCountVO.silverCount = param1[1];
            this.medalCountVO.bronzeCount = param1[2];
         }
      }
   }
}

