package com.goodgamestudios.galaxy.outerspace.collection
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   import com.goodgamestudios.galaxy.outerspace.objects.sector.BasicSector;
   import com.goodgamestudios.galaxy.outerspace.vo.sector.BasicSectorVO;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class OuterSpaceSectorObjectCollection implements IOuterSpaceObjectCollection
   {
      
      private var _mapSectors:Array = [];
      
      private var _objectsByGroup:Dictionary = new Dictionary();
      
      private var _sectorsInCurrentViewport:Vector.<BasicSectorVO> = new Vector.<BasicSectorVO>();
      
      private var _sectorsInOldViewport:Vector.<BasicSectorVO> = new Vector.<BasicSectorVO>();
      
      public function OuterSpaceSectorObjectCollection()
      {
         super();
      }
      
      public function addObject(param1:VisualOuterSpaceElement) : void
      {
         this.addToObjectArray(param1);
         if(!DictionaryUtil.containsKey(this._objectsByGroup,param1.group))
         {
            this._objectsByGroup[param1.group] = [];
         }
         (this._objectsByGroup[param1.group] as Array).push(param1);
      }
      
      public function addToObjectArray(param1:VisualOuterSpaceElement) : void
      {
         if(param1 is BasicSector)
         {
            this._mapSectors.push(param1);
         }
      }
      
      public function removeObject(param1:VisualOuterSpaceElement) : void
      {
         if(param1 is BasicSector)
         {
            this._mapSectors.splice(this.getIndexByElement(param1,this._mapSectors),1);
         }
         var _loc2_:Array = this._objectsByGroup[param1.group] as Array;
         _loc2_.splice(this.getIndexByElement(param1,_loc2_),1);
      }
      
      private function getIndexByElement(param1:VisualOuterSpaceElement, param2:Array) : int
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_] == param1)
            {
               break;
            }
            _loc3_++;
         }
         return _loc3_;
      }
      
      public function getSectorVEByXY(param1:Point) : BasicSector
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._mapSectors.length)
         {
            _loc3_ = (this._mapSectors[_loc2_] as BasicSector).sectorVO.x;
            _loc4_ = (this._mapSectors[_loc2_] as BasicSector).sectorVO.y;
            if(_loc3_ == param1.x && _loc4_ == param1.y)
            {
               return this._mapSectors[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getNewSectorsInViewport(param1:Rectangle) : void
      {
         var _loc4_:Point = null;
         var _loc5_:int = 0;
         var _loc6_:BasicSectorVO = null;
         var _loc7_:int = 0;
         var _loc8_:BasicSectorVO = null;
         var _loc2_:Vector.<BasicSectorVO> = new Vector.<BasicSectorVO>();
         var _loc3_:int = 0;
         while(_loc3_ < param1.height)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.width)
            {
               _loc4_ = new Point(param1.x + Constants_Outerspace.SECTOR_SIZE_X * _loc5_,param1.y + Constants_Outerspace.SECTOR_SIZE_Y * _loc3_);
               _loc6_ = GalaxyModel.outerSpaceSectorData.getSectorVO(_loc4_);
               _loc7_ = 0;
               while(_loc7_ < this._sectorsInCurrentViewport.length)
               {
                  _loc8_ = this._sectorsInCurrentViewport[_loc7_];
                  if(_loc6_.x == _loc8_.x && _loc6_.y == _loc8_.y)
                  {
                     this._sectorsInCurrentViewport.splice(_loc7_,1);
                  }
                  _loc7_++;
               }
               _loc2_.push(_loc6_);
               _loc5_++;
            }
            _loc3_++;
         }
         this._sectorsInOldViewport = this._sectorsInCurrentViewport;
         this._sectorsInCurrentViewport = _loc2_;
      }
      
      public function getOuterSpaceObjectById(param1:int) : VisualOuterSpaceElement
      {
         var _loc2_:VisualOuterSpaceElement = null;
         var _loc3_:BasicSector = null;
         for each(_loc3_ in this._mapSectors)
         {
            _loc2_ = _loc3_.getObjectById(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get mapSectors() : Array
      {
         return this._mapSectors;
      }
      
      public function set mapSectors(param1:Array) : void
      {
         this._mapSectors = param1;
      }
      
      public function get sectorsInCurrentViewport() : Vector.<BasicSectorVO>
      {
         return this._sectorsInCurrentViewport;
      }
      
      public function get sectorsInOldViewport() : Vector.<BasicSectorVO>
      {
         return this._sectorsInOldViewport;
      }
   }
}

