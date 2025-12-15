package com.goodgamestudios.galaxy.model.components.outerspace
{
   import com.goodgamestudios.galaxy.constants.shared.StationListType;
   import com.goodgamestudios.signal.ArraySignal;
   
   public class GalaxyOuterSpaceSectorStationListData
   {
      
      private var _stationList:Vector.<SectorStationListVO>;
      
      private var _listId:int;
      
      private var _searchedPlayer:Vector.<SectorStationListVO>;
      
      public var changeStationListSignal:ArraySignal = new ArraySignal();
      
      public function GalaxyOuterSpaceSectorStationListData()
      {
         super();
      }
      
      public function parseSSL(param1:Object) : void
      {
         this._stationList = this.parseList(param1.S);
         this._listId = param1.LID;
         this.changeStationListSignal.signal([this._stationList,false,-1]);
      }
      
      public function parseSPS(param1:Object) : void
      {
         this._searchedPlayer = this.parseList([param1]);
         this.changeStationListSignal.signal([this._searchedPlayer,true,StationListType.RANDOM]);
      }
      
      private function parseList(param1:Array) : Vector.<SectorStationListVO>
      {
         var _loc3_:SectorStationListVO = null;
         var _loc4_:Object = null;
         var _loc2_:Vector.<SectorStationListVO> = new Vector.<SectorStationListVO>();
         for each(_loc4_ in param1)
         {
            _loc3_ = new SectorStationListVO();
            _loc3_.playerID = _loc4_.OID;
            _loc3_.id = _loc4_.ID;
            _loc3_.playerName = _loc4_.N;
            _loc3_.playerLevel = _loc4_.L;
            _loc3_.x = _loc4_.X;
            _loc3_.y = _loc4_.Y;
            _loc3_.allianceID = _loc4_.AID;
            _loc3_.allianceRank = _loc4_.AR;
            _loc3_.allianceName = _loc4_.AN;
            _loc3_.faction = _loc4_.F;
            _loc3_.stationName = _loc4_.SN;
            if(_loc4_.AAC)
            {
               _loc3_.attacksDone = _loc4_.AAC;
            }
            if(_loc4_.PAC)
            {
               _loc3_.attacksDefended = _loc4_.PAC;
            }
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function get stationList() : Vector.<SectorStationListVO>
      {
         return this._stationList;
      }
      
      public function get listId() : int
      {
         return this._listId;
      }
   }
}

