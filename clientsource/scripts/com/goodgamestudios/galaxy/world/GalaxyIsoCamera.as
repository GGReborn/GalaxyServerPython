package com.goodgamestudios.galaxy.world
{
   import com.flashdynamix.motion.TweensyGroup;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.isocore.IIsoWorld;
   import com.goodgamestudios.isocore.IsoCamera;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.signal.NumberSignal;
   import com.gskinner.motion.easing.Sine;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyIsoCamera extends IsoCamera
   {
      
      private const ZOOM_OUT:Number = 0.4;
      
      private const ZOOM_FIXED:Number = 1;
      
      public var zoomChangedSignal:NumberSignal = new NumberSignal();
      
      public function GalaxyIsoCamera(param1:Rectangle, param2:IIsoWorld)
      {
         super(param1,param2);
         zoomBorder = 100;
         isoCameraZoomMax = 2;
         isoCameraZoomMin = 1;
      }
      
      override public function changeZoom(param1:Number, param2:Point = null) : void
      {
         if(!_world.worldLayer.stage || GalaxyModel.tutorialData.active)
         {
            return;
         }
         if(param1 < 0)
         {
            _zoom = this.ZOOM_OUT;
         }
         else
         {
            _zoom = this.ZOOM_FIXED;
         }
         this.scaleWorldLayer();
         this.centerWorld();
         this.zoomChangedSignal.signal(zoom);
      }
      
      override public function set zoom(param1:Number) : void
      {
         super.zoom = param1;
         this.zoomChangedSignal.signal(zoom);
      }
      
      override public function centerWorld() : void
      {
         super.centerWorld();
         (_world as GalaxyIsoWorld).isoWorldPositionSignal.signal();
      }
      
      public function get isZoomFixed() : Boolean
      {
         return zoom == this.ZOOM_FIXED;
      }
      
      override public function stepZoomIn() : void
      {
         _zoom = this.ZOOM_FIXED;
         this.scaleWorldLayer();
         this.centerWorld();
      }
      
      override public function stepZoomOut() : void
      {
         _zoom = this.ZOOM_OUT;
         this.scaleWorldLayer();
         this.centerWorld();
      }
      
      override protected function scaleWorldLayer() : void
      {
         if(_zoom > this.ZOOM_FIXED)
         {
            _zoom = this.ZOOM_FIXED;
         }
         _worldLayer.scaleX = _zoom;
         _worldLayer.scaleY = _zoom;
      }
      
      override public function zoomToMax() : void
      {
         calcMaxZoom();
         this.zoom = this.ZOOM_FIXED;
         updateViewPort();
      }
      
      override protected function setWorldLayerPostion(param1:Number, param2:Number, param3:int = 0) : void
      {
         var _loc4_:int = 280;
         centerX = _unscaledViewPort.width / 2 + _loc4_ * _zoom;
         centerY = -_world.map.grid.topBorderInPixel * _zoom + (_unscaledViewPort.height - param2 * _zoom) / 2 + param3 * _zoom;
         _worldLayer.x = centerX;
         _worldLayer.y = centerY;
      }
      
      public function getCenteredPosition() : Point
      {
         var _loc1_:int = 280;
         var _loc2_:Point = new Point();
         _loc2_.x = _unscaledViewPort.width / 2 + _loc1_ * _zoom;
         _loc2_.y = -_world.map.grid.topBorderInPixel * _zoom + (_unscaledViewPort.height - 680 * _zoom) / 2 + 100 * _zoom;
         return _loc2_;
      }
      
      override public function resizeViewPort(param1:Number, param2:Number) : void
      {
         _unscaledViewPort.width = param1;
         _unscaledViewPort.height = param2;
         this.centerWorld();
      }
      
      public function tweenToObject(param1:IsoObject, param2:Number = -1, param3:Number = 1) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!_world.worldLayer.stage || param1 == null)
         {
            return;
         }
         if(param2 > 0)
         {
            _zoom = param2;
         }
         var _loc6_:Point = _world.map.grid.gridPosToPixelPos(param1.getCenterPos());
         _loc4_ = -_loc6_.x;
         _loc5_ = -_loc6_.y;
         var _loc7_:TweensyGroup = new TweensyGroup();
         _loc7_.to(_worldLayer,{
            "x":_unscaledViewPort.width / 2 + _loc4_ * _zoom,
            "y":_unscaledViewPort.height / 2 + _loc5_ * _zoom,
            "scaleX":_zoom,
            "scaleY":_zoom
         },param3,Sine.easeInOut);
      }
      
      public function tweenToIsoPos(param1:Point, param2:Number = -1, param3:Number = 1) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!_world.worldLayer.stage)
         {
            return;
         }
         if(param2 > 0)
         {
            _zoom = param2;
         }
         var _loc6_:Point = _world.map.grid.gridPosToPixelPos(param1);
         _loc4_ = -_loc6_.x;
         _loc5_ = -_loc6_.y;
         var _loc7_:TweensyGroup = new TweensyGroup();
         _loc7_.to(_worldLayer,{
            "x":_unscaledViewPort.width / 2 + _loc4_ * _zoom,
            "y":_unscaledViewPort.height / 2 + _loc5_ * _zoom,
            "scaleX":_zoom,
            "scaleY":_zoom
         },param3,Sine.easeInOut);
      }
      
      public function positionToObject(param1:IsoObject, param2:Number = -1) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!_world.worldLayer.stage || !param1)
         {
            return;
         }
         if(param2 > 0)
         {
            _zoom = param2;
         }
         var _loc5_:Point = _world.map.grid.gridPosToPixelPos(param1.getCenterPos());
         _loc3_ = -_loc5_.x;
         _loc4_ = -_loc5_.y;
         _worldLayer.x = _unscaledViewPort.width / 2 + _loc3_ * _zoom;
         _worldLayer.y = _unscaledViewPort.height / 2 + _loc4_ * _zoom;
      }
      
      public function positionToIsoPos(param1:Point) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!_world.worldLayer.stage)
         {
            return;
         }
         var _loc4_:Point = _world.map.grid.gridPosToPixelPos(param1);
         _loc2_ = -_loc4_.x;
         _loc3_ = -_loc4_.y;
         _worldLayer.x = _unscaledViewPort.width / 2 + _loc2_ * _zoom;
         _worldLayer.y = _unscaledViewPort.height / 2 + _loc3_ * _zoom;
         _worldLayer.y -= 80;
      }
   }
}

