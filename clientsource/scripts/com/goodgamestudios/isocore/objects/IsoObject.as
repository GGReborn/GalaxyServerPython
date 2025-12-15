package com.goodgamestudios.isocore.objects
{
   import com.goodgamestudios.isocore.IsoWorld;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class IsoObject extends VisualElement
   {
      
      protected static const rotationDir:Array = [[1,0],[0,-1],[-1,0],[0,1]];
      
      protected static const rotationIsoDir:Array = [[1,1],[1,-1],[-1,-1],[-1,1]];
      
      protected static const rotationIsoDirs:Array = [[[1],[1]],[[1],[-1]],[[-1],[-1]],[[-1],[1]]];
      
      protected var _isDragable:Boolean = true;
      
      private var _isClickable:Boolean = false;
      
      protected var _walkableTileOverride:Boolean = true;
      
      private var _oldIsoPos:Point = new Point(-1,-1);
      
      public var isoDepth:Number;
      
      public var isoMotionDetectorSignal:NoneValueSignal = new NoneValueSignal();
      
      public function IsoObject()
      {
         super();
      }
      
      public function setRotationGfx(param1:MovieClip) : void
      {
         switch(this.rotationType)
         {
            case 2:
               param1.gotoAndStop(1);
               if(this.isoRotation == 0 || this.isoRotation == 2)
               {
                  this.mirrorObject(1,param1);
                  break;
               }
               this.mirrorObject(-1,param1);
               break;
            case 3:
               if(this.isoRotation < 2)
               {
                  this.mirrorObject(1,param1);
               }
               else
               {
                  this.mirrorObject(-1,param1);
               }
               if(this.isoRotation == 0 || this.isoRotation == 3)
               {
                  param1.gotoAndStop(1);
                  break;
               }
               param1.gotoAndStop(2);
               break;
            case 4:
               param1.gotoAndStop(this.isoRotation + 1);
         }
      }
      
      protected function mirrorObject(param1:int, param2:DisplayObject) : void
      {
         if(param2.scaleX != param1)
         {
            param2.scaleX = param1;
            param2.x -= world.map.grid.tileSize.x * param1;
         }
      }
      
      public function get isWalkable() : Boolean
      {
         return this.isoObjectVO.walkable;
      }
      
      public function set isWalkable(param1:Boolean) : void
      {
         this.isoObjectVO.walkable = param1;
      }
      
      public function handleObjectDependencies() : void
      {
      }
      
      public function set isClickable(param1:Boolean) : void
      {
         this._isClickable = param1;
      }
      
      public function get isClickable() : Boolean
      {
         return this._isClickable;
      }
      
      override public function update(param1:Number) : void
      {
      }
      
      public function get isoRotation() : int
      {
         return this.isoObjectVO.isoRotation;
      }
      
      public function set isoRotation(param1:int) : void
      {
         if(param1 > 3)
         {
            this.isoObjectVO.isoRotation = 0;
         }
         else if(param1 < 0)
         {
            this.isoObjectVO.isoRotation = 3;
         }
         else
         {
            this.isoObjectVO.isoRotation = param1;
         }
      }
      
      public function get oldIsoPos() : Point
      {
         return this._oldIsoPos;
      }
      
      public function set oldIsoPos(param1:Point) : void
      {
         this._oldIsoPos = param1;
      }
      
      public function get isDragable() : Boolean
      {
         return this._isDragable;
      }
      
      public function get wasOnMap() : Boolean
      {
         return this.isoObjectVO.wasOnMap;
      }
      
      protected function isoRotationToIsoDir() : Point
      {
         return new Point(int(rotationIsoDirs[this.isoRotation][0]),int(rotationIsoDirs[this.isoRotation][1]));
      }
      
      protected function get rotationType() : int
      {
         return this.isoObjectVO.rotationType;
      }
      
      public function getBlockedPointAncor() : Point
      {
         return this.isoObjectVO.isoPos;
      }
      
      public function getBlockedPoints() : Array
      {
         if(!this.wasOnMap)
         {
            return [];
         }
         return this.isoObjectVO.getBlockedPoints();
      }
      
      public function getWalkPoints() : Array
      {
         return this.isoObjectVO.getWalkPoints();
      }
      
      public function updateIsoDepth() : void
      {
         if(this.isoObjectVO.isoPos)
         {
            this.isoDepth = world.map.grid.getDepthByXY(this.isoGridPos) + this.isoObjectVO.deltaDepth;
         }
      }
      
      public function updateIsoDepthManual(param1:Point, param2:Number) : void
      {
         this.isoDepth = world.map.grid.getDepthByXY(param1) + this.isoObjectVO.deltaDepth;
         this.isoDepth += param2;
      }
      
      public function set deltaDepth(param1:Number) : void
      {
         this.isoObjectVO.deltaDepth = param1;
         this.updateIsoDepth();
      }
      
      override public function get initialX() : Number
      {
         if(this.isoObjectVO.isoPos)
         {
            return world.map.grid.gridPosToPixelPos(this.isoObjectVO.isoPos).x;
         }
         return -1;
      }
      
      override public function get initialY() : Number
      {
         if(this.isoObjectVO.isoPos)
         {
            return world.map.grid.gridPosToPixelPos(this.isoObjectVO.isoPos).y;
         }
         return -1;
      }
      
      public function drawToIsoPos() : void
      {
         visualX = world.map.grid.gridPosToPixelPos(this.isoGridPos).x;
         visualY = world.map.grid.gridPosToPixelPos(this.isoGridPos).y;
      }
      
      public function changeIsoPos(param1:Point, param2:Boolean = true) : void
      {
         if(!param1)
         {
            return;
         }
         vo.x = param1.x;
         vo.y = param1.y;
         this.drawToIsoPos();
         this.updateIsoDepth();
         if(param2)
         {
            (world as IsoWorld).isoZSortObjectSignal.signal(this);
         }
      }
      
      public function getRect() : Rectangle
      {
         if(this.isoGridPos)
         {
            return new Rectangle(this.isoGridPos.x,this.isoGridPos.y,this.isoObjectVO.getRotatedWidth(),this.isoObjectVO.getRotatedHeight());
         }
         return new Rectangle(vo.x,vo.y,this.isoObjectVO.getRotatedWidth(),this.isoObjectVO.getRotatedHeight());
      }
      
      public function get isoGridPos() : Point
      {
         return this.isoObjectVO.isoPos;
      }
      
      public function set isoGridPos(param1:Point) : void
      {
         this.isoObjectVO.isoPos = param1;
      }
      
      protected function get isoObjectVO() : IsoObjectVO
      {
         return vo as IsoObjectVO;
      }
      
      public function get x2() : int
      {
         return this.isoObjectVO.x2;
      }
      
      public function get y2() : int
      {
         return this.isoObjectVO.y2;
      }
      
      public function get rotatedWidth() : int
      {
         return this.isoObjectVO.getRotatedWidth();
      }
      
      public function get rotatedHeight() : int
      {
         return this.isoObjectVO.getRotatedHeight();
      }
      
      public function get isMovable() : Boolean
      {
         return this.isoObjectVO.movable;
      }
      
      public function getCenterPos() : Point
      {
         var _loc1_:Rectangle = this.getRect();
         return new Point(_loc1_.x + _loc1_.width / 2,_loc1_.y + _loc1_.height / 2);
      }
   }
}

