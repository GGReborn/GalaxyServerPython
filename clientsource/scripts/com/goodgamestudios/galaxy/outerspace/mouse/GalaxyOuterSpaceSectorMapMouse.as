package com.goodgamestudios.galaxy.outerspace.mouse
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.map.GalaxyOuterSpaceSectorMap;
   import com.goodgamestudios.galaxy.outerspace.objects.BasicOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.math.MathBase;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class GalaxyOuterSpaceSectorMapMouse
   {
      
      private var outerSpaceMap:GalaxyOuterSpaceSectorMap;
      
      private var _mouseDown:Boolean = false;
      
      private const DRAG_TOLERANCE:int = 10;
      
      private const DRAG_TOLERANCE_ON_OBJECT:int = 25;
      
      private var _dragWorldEnabled:Boolean = true;
      
      private var _dragWorld:Boolean = false;
      
      private var _dragStartPos:Point;
      
      private var _dragToleranceTest:Boolean = false;
      
      private var _zoomEnabled:Boolean;
      
      private var _objectUnderMouse:InteractiveOuterSpaceObject;
      
      private var _mouseIsOnWorld:Boolean;
      
      private var distanceNavigationCursor:DistanceNavigationCursor;
      
      public function GalaxyOuterSpaceSectorMapMouse(param1:GalaxyOuterSpaceSectorMap)
      {
         super();
         this.outerSpaceMap = param1;
         this.activate();
      }
      
      public function get objectUnderMouse() : InteractiveOuterSpaceObject
      {
         return this._objectUnderMouse;
      }
      
      public function set objectUnderMouse(param1:InteractiveOuterSpaceObject) : void
      {
         this._objectUnderMouse = param1;
      }
      
      public function set mouseDown(param1:Boolean) : void
      {
         this._mouseDown = param1;
      }
      
      public function activate() : void
      {
         this._zoomEnabled = true;
         this.outerSpaceMap.mapLayer.stage.addEventListener(Event.MOUSE_LEAVE,this.onMouseLeave);
         this.outerSpaceMap.mapLayer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this.outerSpaceMap.mapLayer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.outerSpaceMap.mapLayer.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.outerSpaceMap.addEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
      }
      
      public function onMouseOut(param1:MouseEvent = null) : void
      {
         this.deleteDistanceNavigationCursor();
         if(this._mouseIsOnWorld && Boolean(param1))
         {
            if(param1.target is BasicOuterSpaceObject)
            {
               return;
            }
            this._mouseIsOnWorld = false;
            if(this.isWorldDragging)
            {
               this.onMouseUp(null);
            }
            this._mouseDown = false;
         }
      }
      
      protected function onMouseLeave(param1:Event) : void
      {
         this.mouseUpActions(null);
         this.deleteDistanceNavigationCursor();
      }
      
      public function deactivate() : void
      {
         this.deleteDistanceNavigationCursor();
         this.outerSpaceMap.mapLayer.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this.outerSpaceMap.mapLayer.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.outerSpaceMap.mapLayer.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.outerSpaceMap.removeEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
         this.outerSpaceMap.mapLayer.stage.removeEventListener(Event.MOUSE_LEAVE,this.onMouseLeave);
         this._zoomEnabled = false;
         this._objectUnderMouse = null;
      }
      
      public function onMouseDown(param1:MouseEvent) : void
      {
         this._mouseDown = true;
         this.deleteDistanceNavigationCursor();
      }
      
      public function onMouseUp(param1:MouseEvent) : void
      {
         this.mouseUpActions(param1);
         this.deleteDistanceNavigationCursor();
      }
      
      private function mouseUpActions(param1:MouseEvent) : void
      {
         this._mouseDown = false;
         if(this._dragWorld)
         {
            this.isWorldDragging = false;
         }
         else
         {
            this.clickAction(param1);
         }
         this.outerSpaceMap.mapMouseUpSignal.signal();
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         this._mouseIsOnWorld = true;
         if(this._mouseDown && !GalaxyModel.tutorialData.active)
         {
            this.deleteDistanceNavigationCursor();
            if(this._dragWorldEnabled)
            {
               if(!this._dragToleranceTest && !this._dragWorld)
               {
                  this._dragStartPos = new Point(param1.stageX,param1.stageY);
                  this._dragToleranceTest = true;
               }
               else if(this._dragToleranceTest && !this._dragWorld)
               {
                  _loc2_ = Math.abs(param1.stageX - this._dragStartPos.x);
                  _loc3_ = Math.abs(param1.stageY - this._dragStartPos.y);
                  _loc4_ = this.DRAG_TOLERANCE;
                  if(this.isOnObject)
                  {
                     _loc4_ = this.DRAG_TOLERANCE_ON_OBJECT;
                  }
                  if(_loc2_ > _loc4_ || _loc3_ > _loc4_)
                  {
                     this._dragToleranceTest = false;
                     this._dragWorld = true;
                     this.outerSpaceMap.mapMouseDownSignal.signal();
                     this.outerSpaceMap.mapLayer.startDrag(false,this.outerSpaceMap.camera.dragBounds);
                     this.outerSpaceMap.mapLayer.mouseChildren = false;
                     this.outerSpaceMap.mapLayer.buttonMode = this.outerSpaceMap.mapLayer.useHandCursor = true;
                     this.zoomEnabled = false;
                     this.layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
                  }
               }
            }
         }
         else
         {
            this.moveDistanceCursor(param1);
         }
         if(this._dragWorld)
         {
            this.outerSpaceMap.onDragWorld();
         }
      }
      
      private function moveDistanceCursor(param1:MouseEvent) : void
      {
         if(this.objectUnderMouse)
         {
            this.deleteDistanceNavigationCursor();
            return;
         }
         if(!this.distanceNavigationCursor)
         {
            this.distanceNavigationCursor = new DistanceNavigationCursor();
            this.layoutManager.mouseLayer.addChild(this.distanceNavigationCursor);
         }
         this.distanceNavigationCursor.x = this.outerSpaceMap.mapLayer.stage.mouseX + 15;
         this.distanceNavigationCursor.y = this.outerSpaceMap.mapLayer.stage.mouseY + 15;
         var _loc2_:Point = new Point(this.outerSpaceMap.mapLayer.mouseX,this.outerSpaceMap.mapLayer.mouseY);
         this.setDistanceNavigationCursorArrowRotation(_loc2_);
         param1.updateAfterEvent();
      }
      
      private function setDistanceNavigationCursorArrowRotation(param1:Point) : void
      {
         var _loc2_:IOuterSpaceObjectVO = GalaxyModel.userData.stationList.getStationVOByID(GalaxyModel.userData.stationList.lastViewedOwnStationId);
         if(!_loc2_)
         {
            return;
         }
         param1.x /= Constants_Outerspace.POSITION_TILE_SIZE_X;
         param1.y /= Constants_Outerspace.POSITION_TILE_SIZE_Y;
         var _loc3_:Number = Math.atan2(param1.y - _loc2_.y,param1.x - _loc2_.x) * 180 / Math.PI - 90;
         this.distanceNavigationCursor.mc_arrow.rotation = _loc3_;
         var _loc4_:Number = MathBase.distance(param1.x,_loc2_.x,param1.y,_loc2_.y);
         var _loc5_:Number = Constants_Outerspace.getMapPositionToThreeDigitsDistance(_loc4_);
         if(_loc5_ < 100)
         {
            _loc5_ = MathBase.round(_loc5_,1);
         }
         else
         {
            _loc5_ = MathBase.round(_loc5_,0);
         }
         this.distanceNavigationCursor.txt_distance.text = _loc5_.toString();
      }
      
      public function deleteDistanceNavigationCursor() : void
      {
         if(this.distanceNavigationCursor)
         {
            this.layoutManager.mouseLayer.removeChild(this.distanceNavigationCursor);
            this.distanceNavigationCursor = null;
         }
      }
      
      public function clickAction(param1:MouseEvent) : void
      {
         if(this.isOnObject)
         {
            return;
         }
         this.outerSpaceMap.mapMapMouseClickSignal.signal();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function get dragWorldEnabled() : Boolean
      {
         return this._dragWorldEnabled;
      }
      
      public function set dragWorldEnabled(param1:Boolean) : void
      {
         this._dragWorldEnabled = param1;
      }
      
      public function get zoomEnabled() : Boolean
      {
         return this._zoomEnabled;
      }
      
      public function set zoomEnabled(param1:Boolean) : void
      {
         this._zoomEnabled = param1;
      }
      
      public function get isOnObject() : Boolean
      {
         return this._objectUnderMouse != null;
      }
      
      public function get isWorldDragging() : Boolean
      {
         return this._dragWorld;
      }
      
      public function set isWorldDragging(param1:Boolean) : void
      {
         this._dragWorld = param1;
         if(!this._dragWorld)
         {
            this.outerSpaceMap.mapLayer.stopDrag();
            this.outerSpaceMap.mapLayer.mouseChildren = true;
            this.outerSpaceMap.mapLayer.buttonMode = this.outerSpaceMap.mapLayer.useHandCursor = false;
            this.zoomEnabled = true;
         }
      }
      
      public function set mouseIsOnWorld(param1:Boolean) : void
      {
         this._mouseIsOnWorld = param1;
      }
      
      public function get mouseIsOnWorld() : Boolean
      {
         return this._mouseIsOnWorld;
      }
   }
}

