package com.goodgamestudios.isocore
{
   import com.goodgamestudios.isocore.objects.FloorObject;
   import com.goodgamestudios.isocore.objects.IDraggable;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.ui.Mouse;
   
   public class IsoMouse
   {
      
      public static const ISOMOUSE_STATE_SNAP:String = "state_snap";
      
      public static const ISOMOUSE_STATE_FREE:String = "state_free";
      
      protected var _world:IIsoWorld;
      
      protected var _mouseState:String;
      
      protected var _mouseDown:Boolean = false;
      
      private const _dragTolerance:int = 10;
      
      private const _dragToleranceOnObject:int = 25;
      
      private var _dragWorldEnabled:Boolean = true;
      
      protected var _dragWorld:Boolean = false;
      
      private var _dragStartPos:Point;
      
      private var _dragToleranceTest:Boolean = false;
      
      private var _zoomEnabled:Boolean;
      
      private var _objectUnderMouse:VisualElement;
      
      private var _iDragObject:IDraggable;
      
      private var _iDragObjectIsLocked:Boolean;
      
      private var _selectedObject:FloorObject;
      
      private var _oldIsoPos:Point = new Point(-1,-1);
      
      private var _curIsoPos:Point;
      
      private var _cursorVE:IsoObject;
      
      private var _objectsSelectable:Boolean = true;
      
      private var _mouseIsOnWorld:Boolean;
      
      protected var _isDrawingTiles:Boolean = false;
      
      public function IsoMouse(param1:IIsoWorld)
      {
         super();
         this._world = param1;
         this.activate();
      }
      
      public function activate() : void
      {
         this._zoomEnabled = true;
         this._world.worldLayer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this._world.worldLayer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this._world.worldLayer.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this._world.worldLayer.addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         this._world.worldLayer.stage.addEventListener(Event.MOUSE_LEAVE,this.onMouseLeave);
      }
      
      public function deactivate() : void
      {
         this._world.worldLayer.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this._world.worldLayer.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this._world.worldLayer.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this._world.worldLayer.removeEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         this._world.worldLayer.stage.removeEventListener(Event.MOUSE_LEAVE,this.onMouseLeave);
         this._zoomEnabled = false;
      }
      
      public function switchState(param1:String) : void
      {
         if(param1 == this._mouseState)
         {
            return;
         }
         switch(param1)
         {
            case ISOMOUSE_STATE_FREE:
               this.hideIsoCursor();
               break;
            case ISOMOUSE_STATE_SNAP:
               if(!this._cursorVE)
               {
                  this.addIsoCursor();
               }
         }
         this._mouseState = param1;
      }
      
      public function onMouseOut() : void
      {
         if(this._mouseIsOnWorld)
         {
            this._mouseIsOnWorld = false;
            if(this.isWorldDragging)
            {
               this.onMouseUp(null);
            }
            if(this.iDragObject)
            {
               this.iDragObject.stopDrag();
            }
            this._mouseDown = false;
         }
      }
      
      protected function onMouseLeave(param1:Event) : void
      {
         if(this.iDragObject)
         {
            this.iDragObject.stopDrag();
         }
      }
      
      public function onMouseDown(param1:MouseEvent) : void
      {
         if(!this.isOnObject)
         {
            this._mouseDown = true;
         }
      }
      
      public function onMouseUp(param1:MouseEvent) : void
      {
         this._mouseDown = false;
         if(this._dragWorld)
         {
            this.isWorldDragging = false;
         }
         else
         {
            this.clickAction();
         }
         if(this.iDragObject)
         {
            this.iDragObject.stopDrag();
         }
         (this._world as IsoWorld).isoWorldMouseUpSignal.signal();
      }
      
      public function clickAction() : void
      {
      }
      
      protected function updateCurrentIsoPos() : void
      {
         var _loc1_:Point = new Point(this._world.worldLayer.mouseX,this._world.worldLayer.mouseY);
         this._curIsoPos = this._world.map.grid.pixelPosToGridPos(_loc1_);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         this._mouseIsOnWorld = true;
         var _loc2_:Point = new Point(this._world.worldLayer.mouseX,this._world.worldLayer.mouseY);
         this.updateCurrentIsoPos();
         if(this._mouseDown && this.dragWorldEnabled)
         {
            this.onWorldWouldLikeToBeMoved();
            if(!this._dragToleranceTest && !this._dragWorld)
            {
               this._dragStartPos = new Point(param1.stageX,param1.stageY);
               this._dragToleranceTest = true;
            }
            else if(this._dragToleranceTest && !this._dragWorld)
            {
               _loc3_ = Math.abs(param1.stageX - this._dragStartPos.x);
               _loc4_ = Math.abs(param1.stageY - this._dragStartPos.y);
               _loc5_ = this._dragTolerance;
               if(this.isOnObject)
               {
                  _loc5_ = this._dragToleranceOnObject;
               }
               if(_loc3_ > _loc5_ || _loc4_ > _loc5_)
               {
                  this._dragToleranceTest = false;
                  this.isWorldDragging = true;
                  (this._world as IsoWorld).isoWorldMouseDownSignal.signal();
                  this._world.worldLayer.startDrag(false,this._world.camera.dragBounds);
                  this.zoomEnabled = false;
               }
            }
         }
         if(!this._curIsoPos.equals(this._oldIsoPos))
         {
            switch(this._mouseState)
            {
               case ISOMOUSE_STATE_FREE:
                  break;
               case ISOMOUSE_STATE_SNAP:
                  this.updateIsoCursor(this._curIsoPos);
            }
            if(this.iDragObject)
            {
               this.dragObjectAction(_loc2_);
            }
            this._oldIsoPos = this._curIsoPos.clone();
            this.onIsoPosChanged();
         }
      }
      
      protected function onWorldWouldLikeToBeMoved() : void
      {
      }
      
      protected function onIsoPosChanged() : void
      {
      }
      
      protected function dragObjectAction(param1:Point) : void
      {
         if(!this._iDragObjectIsLocked)
         {
            this.iDragObject.dragMove(param1);
         }
      }
      
      public function onMouseWheel(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         if(this.zoomEnabled)
         {
            _loc2_ = param1.delta * 5 / 100;
            _loc2_ = this._world.camera.zoom + _loc2_;
            if(Boolean(this._curIsoPos) && this.world.map.grid.isPointOnGrid(this._curIsoPos))
            {
               this._world.camera.changeZoom(_loc2_,this._curIsoPos);
            }
            else
            {
               this._world.camera.changeZoom(_loc2_);
            }
         }
      }
      
      public function addIsoCursor() : void
      {
      }
      
      public function showDefaultCursor() : void
      {
         Mouse.show();
      }
      
      public function hideDefaultCursor() : void
      {
         Mouse.hide();
      }
      
      public function showIsoCursor() : void
      {
         if(this._cursorVE && this._cursorVE.disp && !this._cursorVE.disp.visible)
         {
            this._cursorVE.disp.visible = true;
         }
      }
      
      protected function updateIsoCursor(param1:Point) : void
      {
         if(!this._cursorVE)
         {
            return;
         }
         if(this._world.map.isOnMap(param1) && !this.isOnObject)
         {
            this._cursorVE.show();
            this._cursorVE.isoGridPos = param1.clone();
            this._cursorVE.drawToIsoPos();
         }
      }
      
      public function hideIsoCursor() : void
      {
         if(this._cursorVE)
         {
            this._cursorVE.disp.visible = false;
         }
      }
      
      public function get objectUnderMouse() : VisualElement
      {
         return this._objectUnderMouse;
      }
      
      public function set objectUnderMouse(param1:VisualElement) : void
      {
         this._objectUnderMouse = param1;
         if(this._objectUnderMouse)
         {
            this.hideIsoCursor();
         }
      }
      
      public function get isDrawingTiles() : Boolean
      {
         return this._isDrawingTiles;
      }
      
      public function set isDrawingTiles(param1:Boolean) : void
      {
         this._isDrawingTiles = param1;
      }
      
      public function set mouseDown(param1:Boolean) : void
      {
         this._mouseDown = param1;
      }
      
      public function get cursorVE() : IsoObject
      {
         return this._cursorVE;
      }
      
      public function set cursorVE(param1:IsoObject) : void
      {
         this._cursorVE = param1;
      }
      
      public function get curIsoPos() : Point
      {
         return this._curIsoPos;
      }
      
      public function set curIsoPos(param1:Point) : void
      {
         this._curIsoPos = param1;
      }
      
      public function get world() : IIsoWorld
      {
         return this._world;
      }
      
      public function set world(param1:IIsoWorld) : void
      {
         this._world = param1;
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
            this._world.worldLayer.stopDrag();
            this._mouseDown = false;
            this.zoomEnabled = true;
         }
      }
      
      public function get selectedObject() : FloorObject
      {
         return this._selectedObject;
      }
      
      public function set selectedObject(param1:FloorObject) : void
      {
         this._selectedObject = param1;
      }
      
      public function lockDragObject() : void
      {
         this._iDragObjectIsLocked = true;
      }
      
      public function unLockDragObject() : void
      {
         this._iDragObjectIsLocked = false;
      }
      
      public function get iDragObjectIsLocked() : Boolean
      {
         return this._iDragObjectIsLocked;
      }
      
      public function get objectsSelectable() : Boolean
      {
         return this._objectsSelectable;
      }
      
      public function set mouseIsOnWorld(param1:Boolean) : void
      {
         this._mouseIsOnWorld = param1;
      }
      
      public function get mouseIsOnWorld() : Boolean
      {
         return this._mouseIsOnWorld;
      }
      
      public function get iDragObject() : IDraggable
      {
         return this._iDragObject;
      }
      
      public function set iDragObject(param1:IDraggable) : void
      {
         if(this._iDragObjectIsLocked)
         {
            return;
         }
         this._iDragObject = param1;
         if(this._iDragObject)
         {
            this._dragWorldEnabled = false;
            this._objectsSelectable = false;
            this.switchState(ISOMOUSE_STATE_FREE);
         }
         else
         {
            this._dragWorldEnabled = true;
            this._objectsSelectable = true;
            this.switchState(ISOMOUSE_STATE_SNAP);
         }
      }
      
      public function clearSelectedObject() : void
      {
         if(this._selectedObject)
         {
            this._selectedObject.deSelectObject();
         }
      }
      
      public function removeIDragObject() : void
      {
         if(this._iDragObject)
         {
            this._world.removeVisualElement(this._iDragObject as VisualElement);
            this.iDragObject = null;
            this.isDrawingTiles = false;
         }
      }
      
      public function resetDragObject() : void
      {
         var _loc1_:IsoObject = null;
         this.clearSelectedObject();
         if(this._iDragObject)
         {
            _loc1_ = this._iDragObject as IsoObject;
            _loc1_.show();
            _loc1_.changeIsoPos(_loc1_.oldIsoPos);
            this._iDragObject.stopDrag();
         }
         this._world.map.updateCollisionMap();
         this.iDragObject = null;
      }
   }
}

