package com.goodgamestudios.isocore.objects
{
   import com.goodgamestudios.isocore.IsoWorld;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   
   public class FloorObject extends IsoObject implements IDraggable
   {
      
      protected var _mouseY:int = 0;
      
      protected var _draggedAtLeastOneTile:Boolean = false;
      
      protected var objectLayer:Sprite;
      
      protected var objectdisp:MovieClip;
      
      protected var _dragOffset:Point;
      
      public function FloorObject()
      {
         isMutable = false;
         super();
      }
      
      public function get draggedAtLeastOneTile() : Boolean
      {
         return this._draggedAtLeastOneTile;
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
         this.objectLayer = new Sprite();
         disp.addChild(this.objectLayer);
         disp.mouseChildren = true;
         var _loc1_:Class = getDefinitionByName(visClassName) as Class;
         this.objectdisp = new _loc1_();
         this.objectdisp.gotoAndStop(1);
         this.objectLayer.addChild(this.objectdisp);
         disp.cacheAsBitmap = true;
         setRotationGfx(this.objectdisp);
      }
      
      public function selectObject() : void
      {
         if(world.mouse.selectedObject)
         {
            world.mouse.selectedObject.deSelectObject();
         }
         if(world.mouse.objectsSelectable)
         {
            world.mouse.selectedObject = this;
         }
      }
      
      public function deSelectObject() : void
      {
         if(world.mouse.selectedObject == this)
         {
            world.mouse.selectedObject = null;
         }
      }
      
      public function get isSelected() : Boolean
      {
         return world.mouse.selectedObject == this;
      }
      
      public function startDrag(param1:Boolean = true) : void
      {
         var _loc2_:Point = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!_isDragable || !world.mouse.objectsSelectable)
         {
            return;
         }
         if(!world.mouse.iDragObject)
         {
            this._draggedAtLeastOneTile = false;
            world.mouse.iDragObject = this;
            if(isoGridPos)
            {
               if(param1)
               {
                  _loc2_ = world.map.grid.pixelPosToGridPos(new Point(world.worldLayer.mouseX,world.worldLayer.mouseY));
                  _loc3_ = isoGridPos.x - Math.max(x,_loc2_.x);
                  _loc4_ = isoGridPos.y - Math.max(y,_loc2_.y);
                  this._dragOffset = new Point(_loc3_,_loc4_);
               }
               else
               {
                  this._dragOffset = new Point(0,0);
               }
               this._mouseY = disp.mouseY;
               oldIsoPos = isoGridPos.clone();
            }
            else
            {
               hide();
               world.mouse.clearSelectedObject();
            }
         }
      }
      
      public function stopDrag() : void
      {
         if(world.mouse.iDragObject == this)
         {
            if(wasOnMap)
            {
               deltaDepth = 0;
               world.mouse.iDragObject = null;
            }
            else if(!world.mouse.iDragObjectIsLocked)
            {
               world.mouse.lockDragObject();
               (world as IsoWorld).isoObjectBuyObjectSignal.signal(this);
            }
            if(world)
            {
               (world as IsoWorld).isoObjectStopDragSignal.signal(this);
            }
         }
         this.stopDragAction();
         this._draggedAtLeastOneTile = false;
      }
      
      protected function stopDragAction() : void
      {
      }
      
      public function dragMove(param1:Point) : void
      {
         if(!this._dragOffset)
         {
            this._dragOffset = new Point(0,0);
         }
         var _loc2_:Rectangle = new Rectangle(0,0,isoObjectVO.getRotatedWidth(),isoObjectVO.getRotatedHeight());
         var _loc3_:Point = world.map.grid.getNextPosOnMap(param1,_loc2_,this._dragOffset);
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         if(!oldIsoPos.equals(_loc3_))
         {
            if(!this._draggedAtLeastOneTile)
            {
               this.onDraggedFirstTile();
               this._draggedAtLeastOneTile = true;
               (world as IsoWorld).isoObjectStartDragSignal.signal(this);
            }
            if(world.map.collisionMap.isAreaFree(_loc2_))
            {
               if(isHidden)
               {
                  show();
                  (world as IsoWorld).isoObjectNewObjectOnMapSignal.signal(this);
                  deltaDepth = 0.9;
                  changeIsoPos(_loc3_,false);
               }
               if(!_loc3_.equals(isoGridPos))
               {
                  deltaDepth = 0.9;
                  changeIsoPos(_loc3_,false);
                  this.dragMoveAction();
               }
            }
            return;
         }
      }
      
      protected function onDraggedFirstTile() : void
      {
      }
      
      protected function dragMoveAction() : void
      {
      }
      
      public function get removeAllowed() : Boolean
      {
         return true;
      }
      
      public function get mouseY() : int
      {
         return this._mouseY;
      }
   }
}

