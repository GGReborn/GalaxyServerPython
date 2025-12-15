package com.goodgamestudios.galaxy.outerspace.vo.sector
{
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.PvEOuterSpaceobjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.StationOuterSpaceObjectVO;
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class BasicSectorVO extends VisualVO
   {
      
      private var _lastUpdateTime:Number = -Number.MAX_VALUE;
      
      private var _cacheTime:Number;
      
      private var _isVisibleOnMap:Boolean = false;
      
      private var _objectsWithShieldProtection:Vector.<InteractiveOuterSpaceObjectVO>;
      
      private var _ownObjectWithShieldProtection:InteractiveOuterSpaceObjectVO;
      
      private var objectVOMap:Dictionary;
      
      public var newObjectOnSectorSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var updateObjectOnSectorSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public function BasicSectorVO()
      {
         super();
         name = "Basic";
         group = "Sector";
         this.objectVOMap = new Dictionary();
      }
      
      public function isInViewport(param1:Rectangle) : Boolean
      {
         return param1.containsPoint(this.visualSectorPosPoint);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(this._objectsWithShieldProtection)
         {
            _loc1_ = 0;
            while(_loc1_ < this._objectsWithShieldProtection.length)
            {
               if(this._objectsWithShieldProtection[_loc1_].remainingShieldTime <= 0)
               {
                  this._objectsWithShieldProtection[_loc1_].updateVE();
                  this._objectsWithShieldProtection.splice(_loc1_,1);
                  return;
               }
               _loc1_++;
            }
         }
         if(Boolean(this._ownObjectWithShieldProtection) && !GalaxyModel.userData.noobProtected)
         {
            this._ownObjectWithShieldProtection.updateVE();
            this._ownObjectWithShieldProtection = null;
         }
      }
      
      public function fillObjectInfo(param1:Object, param2:int) : void
      {
         var _loc3_:InteractiveOuterSpaceObjectVO = null;
         var _loc4_:int = int(param1.ID);
         if(this.objectInSector(_loc4_))
         {
            _loc3_ = this.objectVOMap[_loc4_] as InteractiveOuterSpaceObjectVO;
            _loc3_.parseObjectInfo(param1,param2);
            this.updateObjectOnSectorSignal.signal(_loc3_);
            return;
         }
         switch(param2)
         {
            case BaseType.PVP:
               _loc3_ = new StationOuterSpaceObjectVO();
               break;
            case BaseType.PVE:
               _loc3_ = new PvEOuterSpaceobjectVO();
               break;
            default:
               _loc3_ = new InteractiveOuterSpaceObjectVO();
         }
         _loc3_.parseObjectInfo(param1,param2);
         _loc3_.parentSector = this;
         if(_loc3_.ownerInfo)
         {
            if(_loc3_.remainingShieldTime > 0)
            {
               if(!this._objectsWithShieldProtection)
               {
                  this._objectsWithShieldProtection = new Vector.<InteractiveOuterSpaceObjectVO>();
               }
               this._objectsWithShieldProtection.push(_loc3_);
            }
            if(_loc3_.ownerInfo.playerID == GalaxyModel.userData.playerID)
            {
               if(!this._ownObjectWithShieldProtection)
               {
                  this._ownObjectWithShieldProtection = _loc3_;
               }
            }
         }
         this.objectVOMap[_loc4_] = _loc3_;
         this.newObjectOnSectorSignal.signal(_loc3_);
         this.isVisibleOnMap = true;
      }
      
      public function objectInSector(param1:int) : Boolean
      {
         var _loc4_:String = null;
         var _loc2_:Boolean = false;
         var _loc3_:String = param1.toString();
         for(_loc4_ in this.objectVOMap)
         {
            if(_loc3_ === _loc4_)
            {
               _loc2_ = true;
               break;
            }
         }
         return _loc2_;
      }
      
      public function getOuterSpaceObjectVOById(param1:int) : InteractiveOuterSpaceObjectVO
      {
         return this.objectVOMap[param1];
      }
      
      public function get listOfOuterSpaceObjectsInSector() : Vector.<InteractiveOuterSpaceObjectVO>
      {
         var _loc3_:int = 0;
         var _loc1_:Vector.<InteractiveOuterSpaceObjectVO> = new Vector.<InteractiveOuterSpaceObjectVO>();
         var _loc2_:Array = DictionaryUtil.getKeys(this.objectVOMap);
         for each(_loc3_ in _loc2_)
         {
            _loc1_.push(this.objectVOMap[_loc3_]);
         }
         return _loc1_;
      }
      
      public function get listOfPvPStationsInSector() : Vector.<InteractiveOuterSpaceObjectVO>
      {
         var _loc3_:InteractiveOuterSpaceObjectVO = null;
         var _loc4_:int = 0;
         var _loc1_:Vector.<InteractiveOuterSpaceObjectVO> = new Vector.<InteractiveOuterSpaceObjectVO>();
         var _loc2_:Array = DictionaryUtil.getKeys(this.objectVOMap);
         for each(_loc4_ in _loc2_)
         {
            _loc3_ = this.objectVOMap[_loc4_];
            if(_loc3_ is StationOuterSpaceObjectVO)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public function set isVisibleOnMap(param1:Boolean) : void
      {
         this._isVisibleOnMap = param1;
         updateValuesFromServerSignal.signal(this);
      }
      
      public function get isVisibleOnMap() : Boolean
      {
         return this._isVisibleOnMap;
      }
      
      public function get visualSectorPosPoint() : Point
      {
         return new Point(x,y);
      }
      
      public function get sectorPosPoint() : Point
      {
         return new Point(x,y);
      }
      
      public function get objectsWithShieldProtection() : Vector.<InteractiveOuterSpaceObjectVO>
      {
         return this._objectsWithShieldProtection;
      }
      
      public function set objectsWithShieldProtection(param1:Vector.<InteractiveOuterSpaceObjectVO>) : void
      {
         this._objectsWithShieldProtection = param1;
      }
      
      public function set cacheTime(param1:Number) : void
      {
         this._cacheTime = param1;
      }
      
      public function get isCached() : Boolean
      {
         return getTimer() < this._cacheTime;
      }
   }
}

