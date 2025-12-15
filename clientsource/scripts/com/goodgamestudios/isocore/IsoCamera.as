package com.goodgamestudios.isocore
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class IsoCamera
   {
      
      protected const ISOCAMERA_ZOOM_MAX:Number = 2;
      
      protected var _isoCameraZoomMax:Number;
      
      protected const ISOCAMERA_ZOOM_MIN:Number = 2;
      
      protected var _isoCameraZoomMin:Number;
      
      protected const MINIMUM_ZOOM:Number = 0.2;
      
      private const ISOCAMERA_SCROLLBORDER_X:Number = 650;
      
      private const ISOCAMERA_SCROLLBORDER_Y_TOP:Number = 1200;
      
      private const ISOCAMERA_SCROLLBORDER_Y_BOTTOM:Number = 860;
      
      private var _isocamera_scrollborder_x:Number = 650;
      
      private var _isocamera_scrollborder_y_top:Number = 1200;
      
      private var _isocamera_scrollborder_y_bottom:Number = 860;
      
      private const ISOCAMERA_ZOOMBORDER:int = 100;
      
      protected var _zoomBorder:int;
      
      private var _viewPort:Rectangle;
      
      protected var _unscaledViewPort:Rectangle;
      
      protected var _zoom:Number = 1;
      
      protected var _zoomMax:Number = this._zoom;
      
      protected var _maxX:int;
      
      protected var _minX:int;
      
      protected var _maxY:int;
      
      protected var _minY:int;
      
      protected var centerX:int;
      
      protected var centerY:int;
      
      protected var _worldLayer:Sprite;
      
      protected var _world:IIsoWorld;
      
      private var _stage_height_mod:int = 0;
      
      public function IsoCamera(param1:Rectangle, param2:IIsoWorld)
      {
         super();
         this._world = param2;
         this._viewPort = param1.clone();
         this._unscaledViewPort = param1.clone();
         this._worldLayer = this._world.worldLayer;
         this._zoomBorder = this.ISOCAMERA_ZOOMBORDER;
         this._isoCameraZoomMax = this.ISOCAMERA_ZOOM_MAX;
         this._isoCameraZoomMin = this.ISOCAMERA_ZOOM_MIN;
      }
      
      public function updateViewPort() : void
      {
         this._viewPort.x = -this._worldLayer.x / this._zoom;
         this._viewPort.y = -this._worldLayer.y / this._zoom;
         this._viewPort.width = this._unscaledViewPort.width / this._zoom;
         this._viewPort.height = this._unscaledViewPort.height / this._zoom;
      }
      
      private function get realStageHeight() : int
      {
         return this._worldLayer.stage.stageHeight + this._stage_height_mod;
      }
      
      public function get dragBounds() : Rectangle
      {
         var _loc1_:int = this._worldLayer.stage.stageWidth - (this._world.map.grid.rightBorderInPixel + this.isocamera_scrollborder_x) * this._zoom;
         var _loc2_:int = -_loc1_ + (Math.abs(this._world.map.grid.leftBorderInPixel) + this.isocamera_scrollborder_x) * this._zoom;
         var _loc3_:int = this.realStageHeight - (this._world.map.grid.bottomBorderInPixel + this.isocamera_scrollborder_y_bottom) * this._zoom;
         var _loc4_:int = -_loc3_ + (-this._world.map.grid.topBorderInPixel + this.isocamera_scrollborder_y_top) * this._zoom;
         return new Rectangle(_loc1_,_loc3_,_loc2_,_loc4_);
      }
      
      public function stepZoomIn() : void
      {
         if(this._zoom < 0.7)
         {
            this.zoom = 0.7;
         }
         else if(this._zoom < 1)
         {
            this.zoom = 1;
         }
         else if(this._zoom >= 1)
         {
            this.zoom = this._isoCameraZoomMax;
         }
      }
      
      public function stepZoomOut() : void
      {
         if(this._zoom > 1)
         {
            this.zoom = 1;
         }
         else if(this._zoom > 0.7)
         {
            this.zoom = 0.7;
         }
         else if(this._zoom <= 1)
         {
            this.zoom100pCenter();
         }
      }
      
      public function centerPosOnMap(param1:Point) : void
      {
         var _loc2_:Point = this._world.map.grid.gridPosToPixelPos(param1);
         _loc2_.y -= this._world.map.grid.topBorderInPixel;
         _loc2_.y *= 2;
         var _loc3_:int = -_loc2_.x;
         var _loc4_:int = _loc2_.y;
         this.setWorldLayerPostion(_loc3_,_loc4_);
      }
      
      private function pushToBounds() : void
      {
         if(!this._world || !this._world.map || !this._world.map.grid)
         {
            return;
         }
         var _loc1_:int = this._worldLayer.stage.stageWidth - (this._world.map.grid.rightBorderInPixel + this.isocamera_scrollborder_x) * this._zoom;
         var _loc2_:int = -_loc1_ + (Math.abs(this._world.map.grid.leftBorderInPixel) + this.isocamera_scrollborder_x) * this._zoom;
         var _loc3_:int = this.realStageHeight - (this._world.map.grid.bottomBorderInPixel + this.isocamera_scrollborder_y_bottom) * this._zoom;
         var _loc4_:int = -_loc3_ + (-this._world.map.grid.topBorderInPixel + this.isocamera_scrollborder_y_top) * this._zoom;
         if(this._worldLayer.y < _loc3_)
         {
            this._worldLayer.y = _loc3_;
         }
         else if(this._worldLayer.y > _loc4_)
         {
            this._worldLayer.y = _loc4_;
         }
         if(this._worldLayer.x < _loc1_)
         {
            this._worldLayer.x = _loc1_;
         }
         else if(this._worldLayer.x > _loc2_)
         {
            this._worldLayer.x = _loc2_ + _loc1_;
         }
      }
      
      public function changeZoom(param1:Number, param2:Point = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Point = null;
         if(!this._world.worldLayer.stage)
         {
            return;
         }
         if(isNaN(param1) || param1 > this._isoCameraZoomMin)
         {
            return;
         }
         if(!param2)
         {
            _loc3_ = (this._worldLayer.x - this._unscaledViewPort.width / 2) / this._zoom;
            _loc4_ = -((2 * (this._worldLayer.y + this._world.map.grid.topBorderInPixel * this._zoom) - this._unscaledViewPort.height) / this._zoom);
         }
         else
         {
            _loc5_ = this._world.map.grid.gridPosToPixelPos(param2);
            _loc5_.y -= this._world.map.grid.topBorderInPixel;
            _loc5_.y *= 2;
            _loc3_ = -_loc5_.x;
            _loc4_ = _loc5_.y;
         }
         if(param1 <= this._zoomMax)
         {
            this._zoom = this._zoomMax;
         }
         else
         {
            this._zoom = param1;
         }
         this.scaleWorldLayer();
         if(this._zoom <= this._zoomMax)
         {
            this.centerWorld();
         }
         else
         {
            this.setWorldLayerPostion(_loc3_,_loc4_);
            this.pushToBounds();
         }
         (this._world as IsoWorld).isoWorldZoomSignal.signal();
      }
      
      public function set zoom(param1:Number) : void
      {
         if(!this._world.worldLayer.stage)
         {
            return;
         }
         if(isNaN(param1) || param1 > this._isoCameraZoomMin)
         {
            return;
         }
         if(param1 < this.MINIMUM_ZOOM)
         {
            param1 = this.MINIMUM_ZOOM;
         }
         var _loc2_:int = (this._worldLayer.x - this._unscaledViewPort.width / 2) / this._zoom;
         var _loc3_:int = -((2 * (this._worldLayer.y + this._world.map.grid.topBorderInPixel * this._zoom) - this._unscaledViewPort.height) / this._zoom);
         if(param1 <= this._zoomMax)
         {
            this._zoom = this._zoomMax;
         }
         else
         {
            this._zoom = param1;
         }
         this.scaleWorldLayer();
         this.setWorldLayerPostion(_loc2_,_loc3_);
         this.pushToBounds();
      }
      
      protected function scaleWorldLayer() : void
      {
         this._worldLayer.scaleX = this._zoom;
         this._worldLayer.scaleY = this._zoom;
      }
      
      public function calcMaxZoom() : void
      {
         this._maxX = this._world.map.grid.rightBorderInPixel + this._zoomBorder;
         this._minX = Math.abs(this._world.map.grid.leftBorderInPixel) + this._zoomBorder;
         this._maxY = this._world.map.grid.bottomBorderInPixel + this._zoomBorder;
         this._minY = Math.abs(this._world.map.grid.topBorderInPixel) + this._zoomBorder;
         this._zoomMax = this._unscaledViewPort.width / (this._minX + this._maxX);
         if(this._zoomMax > this._isoCameraZoomMax)
         {
            this._zoomMax = this._isoCameraZoomMax;
         }
      }
      
      public function zoomToMax() : void
      {
         this.calcMaxZoom();
         this.zoom = this._zoomMax - 0.001;
         this.updateViewPort();
      }
      
      public function centerWorld() : void
      {
         var _loc1_:int = (this._minX - this._maxX) / 2;
         var _loc2_:int = this._maxY - this._minY;
         this.setWorldLayerPostion(_loc1_,_loc2_,100);
      }
      
      protected function setWorldLayerPostion(param1:Number, param2:Number, param3:int = 0) : void
      {
         this.centerX = this._unscaledViewPort.width / 2 + param1 * this._zoom;
         this.centerY = -this._world.map.grid.topBorderInPixel * this._zoom + (this._unscaledViewPort.height - param2 * this._zoom) / 2 + param3 * this._zoom;
         this._worldLayer.x = this.centerX;
         this._worldLayer.y = this.centerY;
      }
      
      public function zoom100pCenter() : void
      {
         this.zoomToMax();
         this.centerWorld();
      }
      
      public function resizeViewPort(param1:Number, param2:Number) : void
      {
         this._unscaledViewPort.width = param1;
         this._unscaledViewPort.height = param2;
         this.zoom100pCenter();
      }
      
      public function get zoom() : Number
      {
         return this._zoom;
      }
      
      public function get zoomMax() : Number
      {
         return this._zoomMax;
      }
      
      public function set zoomMax(param1:Number) : void
      {
         this._zoomMax = param1;
      }
      
      public function get viewPort() : Rectangle
      {
         return this._viewPort;
      }
      
      public function get unscaledViewPort() : Rectangle
      {
         return this._unscaledViewPort;
      }
      
      public function set stage_height_mod(param1:int) : void
      {
         this._stage_height_mod = param1;
      }
      
      public function get isocamera_scrollborder_x() : Number
      {
         return this._isocamera_scrollborder_x + this._zoomBorder / 2;
      }
      
      public function set isocamera_scrollborder_x(param1:Number) : void
      {
         this._isocamera_scrollborder_x = param1;
      }
      
      public function get isocamera_scrollborder_y_top() : Number
      {
         return this._isocamera_scrollborder_y_top;
      }
      
      public function set isocamera_scrollborder_y_top(param1:Number) : void
      {
         this._isocamera_scrollborder_y_top = param1;
      }
      
      public function get isocamera_scrollborder_y_bottom() : Number
      {
         return this._isocamera_scrollborder_y_bottom;
      }
      
      public function set isocamera_scrollborder_y_bottom(param1:Number) : void
      {
         this._isocamera_scrollborder_y_bottom = param1;
      }
      
      public function get zoomBorder() : int
      {
         return this._zoomBorder;
      }
      
      public function set zoomBorder(param1:int) : void
      {
         this._zoomBorder = param1;
      }
      
      public function get isoCameraZoomMax() : Number
      {
         return this._isoCameraZoomMax;
      }
      
      public function set isoCameraZoomMax(param1:Number) : void
      {
         this._isoCameraZoomMax = param1;
      }
      
      public function get isoCameraZoomMin() : Number
      {
         return this._isoCameraZoomMin;
      }
      
      public function set isoCameraZoomMin(param1:Number) : void
      {
         this._isoCameraZoomMin = param1;
      }
   }
}

