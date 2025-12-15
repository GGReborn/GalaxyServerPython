package com.goodgamestudios.galaxy.model.components.userdata
{
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.StationOuterSpaceObjectVO;
   import flash.geom.Point;
   
   public class StationListVO
   {
      
      private var _ownerID:int;
      
      private var _lastViewedStationId:int;
      
      private var _lastViewedOwnStationId:int;
      
      private var _list:Vector.<IOuterSpaceObjectVO>;
      
      public function StationListVO()
      {
         super();
         this._list = new Vector.<IOuterSpaceObjectVO>();
      }
      
      public function parseStationList(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:IOuterSpaceObjectVO = null;
         this._list = new Vector.<IOuterSpaceObjectVO>();
         for each(_loc2_ in param1.S)
         {
            _loc3_ = GalaxyModel.outerSpaceSectorData.parseOuterSpaceSectorObject(_loc2_,_loc2_.T);
            this._list.push(_loc3_);
         }
         this._list.sort(this.sortList);
      }
      
      private function sortList(param1:IOuterSpaceObjectVO, param2:IOuterSpaceObjectVO) : Number
      {
         if(param1 is StationOuterSpaceObjectVO)
         {
            return -1;
         }
         if(param2 is StationOuterSpaceObjectVO)
         {
            return 1;
         }
         return 0;
      }
      
      public function addStation(param1:IOuterSpaceObjectVO) : void
      {
         this._list.push(param1);
      }
      
      public function getMainStationVO() : IOuterSpaceObjectVO
      {
         var _loc1_:IOuterSpaceObjectVO = null;
         for each(_loc1_ in this._list)
         {
            if(_loc1_.objectType == BaseType.PVP)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function isMainStation(param1:int) : Boolean
      {
         var _loc2_:IOuterSpaceObjectVO = this.getMainStationVO();
         return _loc2_.objectID == param1;
      }
      
      public function getStationVOByID(param1:int) : IOuterSpaceObjectVO
      {
         var _loc2_:IOuterSpaceObjectVO = null;
         for each(_loc2_ in this._list)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get ownerID() : int
      {
         return this._ownerID;
      }
      
      public function set ownerID(param1:int) : void
      {
         this._ownerID = param1;
      }
      
      public function get list() : Vector.<IOuterSpaceObjectVO>
      {
         return this._list;
      }
      
      public function get listWithoutOcupiedOutposts() : Vector.<IOuterSpaceObjectVO>
      {
         var _loc2_:IOuterSpaceObjectVO = null;
         var _loc1_:Vector.<IOuterSpaceObjectVO> = new Vector.<IOuterSpaceObjectVO>();
         for each(_loc2_ in this._list)
         {
         }
         return _loc1_;
      }
      
      public function get lastViewedOwnStationId() : int
      {
         return this._lastViewedOwnStationId;
      }
      
      public function set lastViewedOwnStationId(param1:int) : void
      {
         this._lastViewedOwnStationId = param1;
      }
      
      public function get lastViewedStationId() : int
      {
         return this._lastViewedStationId;
      }
      
      public function set lastViewedStationId(param1:int) : void
      {
         var _loc2_:IOuterSpaceObjectVO = null;
         for each(var _loc5_ in this.list)
         {
            _loc2_ = _loc5_;
            _loc5_;
            if(param1 == _loc2_.objectID)
            {
               this.lastViewedOwnStationId = param1;
            }
         }
         this._lastViewedStationId = param1;
      }
      
      public function getDistanceBetweenOwnAndOtherStation(param1:int, param2:int) : Number
      {
         var _loc3_:IOuterSpaceObjectVO = this.getStationVOByID(this.lastViewedOwnStationId);
         return Point.distance(new Point(_loc3_.x,_loc3_.y),new Point(param1,param2));
      }
      
      public function get stationAmount() : int
      {
         return this._list.length;
      }
   }
}

