package com.goodgamestudios.galaxy.outerspace.vo
{
   import com.goodgamestudios.galaxy.outerspace.vo.sector.BasicSectorVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.geom.Point;
   
   public class BasicOuterSpaceObjectVO extends VisualVO
   {
      
      private var _isVisibleOnMap:Boolean;
      
      protected var _parentSector:BasicSectorVO;
      
      protected var _objectType:int;
      
      public var width:int;
      
      public var height:int;
      
      private var _blocksOtherMapobjects:Boolean;
      
      public function BasicOuterSpaceObjectVO()
      {
         super();
         this.isVisibleOnMap = true;
      }
      
      override public function fillFromParamXML(param1:XML) : void
      {
         super.fillFromParamXML(param1);
         this.width = param1.attribute("width");
         this.height = param1.attribute("height");
         this._blocksOtherMapobjects = parseInt(param1.attribute("block")) == 1;
      }
      
      public function get isVisibleOnMap() : Boolean
      {
         return this._isVisibleOnMap;
      }
      
      public function set isVisibleOnMap(param1:Boolean) : void
      {
         this._isVisibleOnMap = param1;
      }
      
      public function get objectPos() : Point
      {
         return new Point(_x,_y);
      }
      
      public function get parentSector() : BasicSectorVO
      {
         return this._parentSector;
      }
      
      public function set parentSector(param1:BasicSectorVO) : void
      {
         this._parentSector = param1;
      }
      
      public function get objectType() : int
      {
         return this._objectType;
      }
      
      public function set objectType(param1:int) : void
      {
         this._objectType = param1;
      }
      
      public function get blocksOtherMapobjects() : Boolean
      {
         return this._blocksOtherMapobjects;
      }
   }
}

