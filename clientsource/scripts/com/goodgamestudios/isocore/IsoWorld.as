package com.goodgamestudios.isocore
{
   import com.goodgamestudios.input.Input;
   import com.goodgamestudios.isocore.map.IsoMap;
   import com.goodgamestudios.isocore.objects.IDraggable;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.objects.backgrond.BasicBackground;
   import com.goodgamestudios.isocore.signal.isoobject.IsoObjectSignal;
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.isocore.vo.LevelVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.isocore.vo.WorldVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.Sprite;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   
   public class IsoWorld extends Sprite implements IIsoWorld
   {
      
      public static const ZSORTTYPE_TILEBASED:int = 1;
      
      public static const ZSORTTYPE_OBJECTBASED:int = 2;
      
      public static const BACKGROUND_POSITIONTYPE_FIXED:int = 1;
      
      public static const BACKGROUND_POSITIONTYPE_DYNAMIC:int = 2;
      
      public var isoWorldMouseDownSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isoWorldMouseUpSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isoWorldClickSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isoBuyExpansionSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var isoZSortObjectSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoZSortWorldSignal:NoneValueSignal = new NoneValueSignal();
      
      public var isoObjectStartDragSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectStopDragSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectRotateSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectNewObjectOnMapSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectBuyObjectSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectSetWalkableSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoObjectSetBlockedSignal:IsoObjectSignal = new IsoObjectSignal();
      
      public var isoWorldZoomSignal:NoneValueSignal = new NoneValueSignal();
      
      protected var _background:BasicBackground;
      
      private var _levelData:LevelVO;
      
      protected var _zSortThisFrame:Boolean = false;
      
      protected var _objectCollection:IsoWorldObjectCollection;
      
      protected var _layerCollection:IsoWorldLayerCollection;
      
      protected var _map:IsoMap;
      
      private var _mouse:IsoMouse;
      
      private var _camera:IsoCamera;
      
      private var _running:Boolean = false;
      
      private var _pause:Boolean = false;
      
      private var _lastUpdate:Number = 0;
      
      protected var _updateInterval:int = 200;
      
      private var _worldLayer:Sprite;
      
      private var _input:Input;
      
      public function IsoWorld()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      public function initWorld() : void
      {
         this._worldLayer = new Sprite();
         addChild(this._worldLayer);
         this.addLayerCollection();
         this.addObjectCollection();
         this.isoObjectStartDragSignal.add(this.onIsoObjectStartDrag);
         this.isoObjectStopDragSignal.add(this.onIsoObjectStopDrag);
         this.isoZSortWorldSignal.add(this.onZsortWorld);
         this.isoZSortObjectSignal.add(this.onZsortObject);
         this.isoObjectSetWalkableSignal.add(this.onIsoObjectSetWalkable);
         this.isoObjectSetBlockedSignal.add(this.onIsoObjectSetBlocked);
      }
      
      protected function addLayerCollection() : void
      {
         this._layerCollection = new IsoWorldLayerCollection(this._worldLayer);
      }
      
      protected function addObjectCollection() : void
      {
         this._objectCollection = new IsoWorldObjectCollection();
      }
      
      private function onIsoObjectSetWalkable(param1:IsoObject) : void
      {
         this.setObjectPosWalkable(param1);
      }
      
      private function onIsoObjectSetBlocked(param1:IsoObject) : void
      {
         this.setObjectPosBlocked(param1);
      }
      
      protected function onIsoObjectStartDrag(param1:IsoObject) : void
      {
         this.setObjectPosWalkable(param1);
      }
      
      protected function onIsoObjectStopDrag(param1:IsoObject) : void
      {
         this.setObjectPosBlocked(param1);
      }
      
      protected function setObjectPosWalkable(param1:IsoObject) : void
      {
         if(param1.isoGridPos)
         {
            this.map.collisionMap.setAreaWalkable(param1.getBlockedPointAncor(),param1.getBlockedPoints());
            this.map.walkMap.setAreaWalkable(param1.getBlockedPointAncor(),param1.getBlockedPoints());
         }
      }
      
      protected function setObjectPosBlocked(param1:IsoObject) : void
      {
         this.map.collisionMap.setAreaBlocked(param1.getBlockedPointAncor(),param1.getBlockedPoints());
         this.map.walkMap.setAreaBlocked(param1.getBlockedPointAncor(),param1.getWalkPoints());
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         stage.scaleMode = StageScaleMode.NO_SCALE;
         this.initWorld();
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
         stage.addEventListener(Event.RESIZE,this.onResize);
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      public function destroyWorld() : void
      {
         this.isoWorldMouseDownSignal.removeAll();
         this.isoWorldMouseUpSignal.removeAll();
         this.isoWorldClickSignal.removeAll();
         this.isoBuyExpansionSignal.removeAll();
         this.isoZSortObjectSignal.removeAll();
         this.isoZSortWorldSignal.removeAll();
         this.isoObjectStartDragSignal.removeAll();
         this.isoObjectStopDragSignal.removeAll();
         this.isoObjectRotateSignal.removeAll();
         this.isoObjectNewObjectOnMapSignal.removeAll();
         this.isoObjectBuyObjectSignal.removeAll();
         this.isoObjectSetWalkableSignal.removeAll();
         this.isoObjectSetBlockedSignal.removeAll();
         this.isoWorldZoomSignal.removeAll();
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
         if(stage)
         {
            stage.removeEventListener(Event.RESIZE,this.onResize);
         }
         removeEventListener(Event.RENDER,this.onRender);
         this.stopWorld();
         this._mouse.deactivate();
      }
      
      public function buildWorldFromLevelVO(param1:WorldVO) : Boolean
      {
         return false;
      }
      
      protected function loadObjects() : void
      {
         var _loc2_:VisualVO = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._levelData.mapObjects.length)
         {
            _loc2_ = this._levelData.mapObjects[_loc1_] as VisualVO;
            this.addLevelElement(_loc2_);
            _loc1_++;
         }
         this._objectCollection.handleObjectDependencies();
         this._map.updateCollisionMap();
      }
      
      protected function loadBackground() : void
      {
         this._background = this.addLevelElement(this.levelData.background) as BasicBackground;
         this.updateBackgroundPos();
      }
      
      protected function updateBackgroundPos() : void
      {
         var _loc1_:Point = null;
         if(!this._background)
         {
            return;
         }
         switch(this.levelData.backgroundPositionType)
         {
            case BACKGROUND_POSITIONTYPE_FIXED:
               this._background.visualX = this.levelData.backgroundOffsetX;
               this._background.visualY = this.levelData.backgroundOffsetY;
               break;
            case BACKGROUND_POSITIONTYPE_DYNAMIC:
               _loc1_ = this.map.grid.gridPosToPixelPos(this.map.grid.getTopLeftGridPoint());
               this._background.visualX = _loc1_.x + this.levelData.backgroundOffsetX;
               this._background.visualY = _loc1_.y + this.levelData.backgroundOffsetY;
         }
      }
      
      public function addLevelElement(param1:VisualVO) : VisualElement
      {
         var _loc2_:Class = getDefinitionByName(this.getDefinitionName(param1)) as Class;
         var _loc3_:VisualElement = new _loc2_();
         _loc3_.initialize(param1,this);
         this._objectCollection.addObject(_loc3_);
         this.addVisualElement(_loc3_);
         if(_loc3_ is IsoObject)
         {
            this.zSortObjectbasedSingleObject(_loc3_ as IsoObject);
            this.setObjectPosBlocked(_loc3_ as IsoObject);
         }
         return _loc3_;
      }
      
      protected function getDefinitionName(param1:VisualVO) : String
      {
         return this.objectClassPath + param1.group.toLowerCase() + "::" + param1.name + param1.group;
      }
      
      protected function addVisualElement(param1:VisualElement) : void
      {
         param1.addDispToLayer(this._layerCollection.getLayerForObject(param1.group));
      }
      
      public function removeVisualElement(param1:VisualElement) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1 is IsoObject)
         {
            this.setObjectPosWalkable(param1 as IsoObject);
         }
         this._objectCollection.removeObject(param1);
         param1.removeDispFromWorld();
         param1.remove();
      }
      
      public function removeObjectByID(param1:int) : void
      {
         var _loc2_:VisualElement = this._objectCollection.getIsoObjectById(param1);
         this.removeVisualElement(_loc2_);
      }
      
      public function removeAllObjectsByGroup(param1:String) : void
      {
         var _loc4_:VisualElement = null;
         var _loc5_:VisualElement = null;
         var _loc2_:Array = this._objectCollection.getObjectsByGroup(param1);
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            _loc3_.push(_loc4_);
         }
         for each(_loc5_ in _loc3_)
         {
            this.removeVisualElement(_loc5_);
         }
      }
      
      public function removeAllObjects() : void
      {
         var _loc3_:VisualElement = null;
         var _loc4_:VisualElement = null;
         var _loc1_:Array = this._objectCollection.allObjects;
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(_loc3_);
         }
         for each(_loc4_ in _loc2_)
         {
            this.removeVisualElement(_loc4_);
         }
      }
      
      public function updateBuilddingground() : void
      {
         this.updateBackgroundPos();
         this.camera.zoom100pCenter();
         this._map.updateCollisionMap();
         this._zSortThisFrame = true;
      }
      
      public function get objectCollection() : IsoWorldObjectCollection
      {
         return this._objectCollection;
      }
      
      public function get layerCollection() : IsoWorldLayerCollection
      {
         return this._layerCollection;
      }
      
      public function doAction(param1:int, param2:Array = null) : void
      {
      }
      
      public function addDragIsoObject(param1:VisualVO) : void
      {
         var _loc2_:IDraggable = this.addLevelElement(param1) as IDraggable;
         _loc2_.startDrag();
      }
      
      private function pauseWorld() : void
      {
         this._pause = true;
      }
      
      private function unPauseWorld() : void
      {
         this._lastUpdate = getTimer();
         this._pause = false;
      }
      
      public function startWorld() : void
      {
         addEventListener(Event.ENTER_FRAME,this.update);
         this._running = true;
      }
      
      public function stopWorld() : void
      {
         removeEventListener(Event.ENTER_FRAME,this.update);
         this._running = false;
      }
      
      private function update(param1:Event = null) : void
      {
         var _loc2_:Number = getTimer();
         if(_loc2_ > this._lastUpdate)
         {
            this._lastUpdate = _loc2_ + this._updateInterval;
            this.executeUpdate();
         }
      }
      
      private function executeUpdate() : void
      {
         this.handleInput();
         if(this._pause)
         {
            return;
         }
         addEventListener(Event.RENDER,this.onRender);
         if(stage)
         {
            stage.invalidate();
         }
      }
      
      private function onRender(param1:Event) : void
      {
         removeEventListener(Event.RENDER,this.onRender);
         var _loc2_:int = getTimer();
         this.updateDisplay(_loc2_);
      }
      
      public function updateDisplay(param1:Number) : void
      {
         this.updateLayerElements(param1,this._objectCollection.allMutableReferences);
         if(this._zSortThisFrame)
         {
            this.zSortWorld();
            this._zSortThisFrame = false;
         }
      }
      
      private function updateLayerElements(param1:Number, param2:Array) : int
      {
         var _loc3_:VisualElement = null;
         var _loc4_:int = 0;
         for each(_loc3_ in param2)
         {
            _loc3_.update(param1);
            if(_loc3_.isDead(param1))
            {
               this.removeVisualElement(_loc3_);
            }
         }
         return _loc4_;
      }
      
      protected function onZsortWorld() : void
      {
         this._zSortThisFrame = true;
      }
      
      protected function onZsortObject(param1:IsoObject) : void
      {
         switch(this.levelData.zsortType)
         {
            case ZSORTTYPE_TILEBASED:
               param1.updateIsoDepth();
               this._zSortThisFrame = false;
               break;
            case ZSORTTYPE_OBJECTBASED:
               this.zSortObjectbasedSingleObject(param1);
         }
      }
      
      public function zSortWorld(param1:String = null) : void
      {
         var _loc2_:Array = null;
         switch(this.levelData.zsortType)
         {
            case ZSORTTYPE_TILEBASED:
               this.zSortTilebased();
               break;
            case ZSORTTYPE_OBJECTBASED:
               this.zSortObjectbased(param1);
         }
         this.zSortDisplayList(param1);
      }
      
      protected function zSortTilebased() : void
      {
         this._objectCollection.isoObjects.sortOn("isoDepth",Array.NUMERIC);
      }
      
      protected function zSortObjectbasedSingleObject(param1:IsoObject) : void
      {
         var _loc2_:IsoObject = null;
         var _loc6_:int = 0;
         var _loc3_:Array = this._objectCollection.isoObjects;
         var _loc4_:int = 0;
         var _loc5_:int = int(_loc3_.length);
         if(_loc5_ >= 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc2_ = _loc3_[_loc6_];
               if(_loc2_ != param1)
               {
                  if(param1.x > _loc2_.x2 || param1.y > _loc2_.y2)
                  {
                     if(!(_loc2_.x > param1.x2 || _loc2_.y > param1.y2))
                     {
                        _loc4_ = Math.max(_loc4_,this._layerCollection.objectLayer.getChildIndex(_loc2_.disp) + 1);
                     }
                  }
                  else if(param1.x >= _loc2_.x && param1.y >= _loc2_.y && param1.x2 <= _loc2_.x2 && param1.y2 <= _loc2_.y2)
                  {
                     _loc4_ = Math.max(_loc4_,this._layerCollection.objectLayer.getChildIndex(_loc2_.disp) + 1);
                  }
               }
               _loc6_++;
            }
         }
         if(Boolean(param1.disp) && this._layerCollection.objectLayer.contains(param1.disp))
         {
            _loc4_ = Math.min(_loc5_ - 1,_loc4_);
            this._layerCollection.objectLayer.setChildIndex(param1.disp,_loc4_);
         }
      }
      
      public function bringObjectToFront(param1:IsoObject, param2:Array) : void
      {
         if(!param1 || !param1.disp)
         {
            return;
         }
         this._layerCollection.objectLayer.setChildIndex(param1.disp,this._layerCollection.objectLayer.numChildren - 1);
      }
      
      protected function zSortObjectbased(param1:String = null) : void
      {
         var _loc2_:IsoObject = null;
         var _loc3_:IsoObject = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         _loc4_ = param1 ? this._objectCollection.getObjectsByGroup(param1) : this._objectCollection.isoObjects;
         var _loc5_:int = int(_loc4_.length - 1);
         var _loc6_:int = 0;
         while(_loc6_ <= _loc5_)
         {
            _loc2_ = _loc4_[_loc6_];
            _loc7_ = _loc6_ + 1;
            while(_loc7_ <= _loc5_)
            {
               _loc3_ = _loc4_[_loc7_];
               if(_loc2_.x > _loc3_.x2 || _loc2_.y > _loc3_.y2)
               {
                  if(!(_loc3_.x > _loc2_.x2 || _loc3_.y > _loc2_.y2))
                  {
                     _loc4_[_loc7_] = _loc2_;
                     _loc2_ = _loc4_[_loc6_] = _loc3_;
                  }
               }
               else if(_loc2_.x >= _loc3_.x && _loc2_.y >= _loc3_.y && _loc2_.x2 <= _loc3_.x2 && _loc2_.y2 <= _loc3_.y2)
               {
                  _loc4_[_loc7_] = _loc2_;
                  _loc2_ = _loc4_[_loc6_] = _loc3_;
               }
               _loc7_++;
            }
            _loc6_++;
         }
      }
      
      protected function zSortDisplayList(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc6_:Sprite = null;
         _loc2_ = param1 ? this._objectCollection.getObjectsByGroup(param1) : this._objectCollection.isoObjects;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Sprite = this._layerCollection.getLayerForObject(param1);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_].disp;
            if(_loc4_.contains(_loc6_))
            {
               if(_loc4_.getChildIndex(_loc6_) != _loc5_)
               {
                  _loc4_.setChildIndex(_loc6_,_loc5_);
               }
            }
            _loc5_++;
         }
      }
      
      protected function onResize(param1:Event) : void
      {
         if(stage)
         {
            this._camera.resizeViewPort(stage.stageWidth,stage.stageHeight);
         }
      }
      
      private function handleInput() : void
      {
      }
      
      public function levelDataUpdate() : void
      {
      }
      
      public function get voClassPath() : String
      {
         return "";
      }
      
      public function get objectClassPath() : String
      {
         return "";
      }
      
      public function get map() : IsoMap
      {
         return this._map;
      }
      
      public function get mouse() : IsoMouse
      {
         return this._mouse;
      }
      
      public function get camera() : IsoCamera
      {
         return this._camera;
      }
      
      public function set map(param1:IsoMap) : void
      {
         this._map = param1;
      }
      
      public function set mouse(param1:IsoMouse) : void
      {
         this._mouse = param1;
      }
      
      public function set camera(param1:IsoCamera) : void
      {
         this._camera = param1;
      }
      
      public function get input() : Input
      {
         return this._input;
      }
      
      public function get worldLayer() : Sprite
      {
         return this._worldLayer;
      }
      
      public function get levelData() : LevelVO
      {
         return this._levelData;
      }
      
      public function set levelData(param1:LevelVO) : void
      {
         this._levelData = param1;
      }
      
      public function get lastUpdateTimestamp() : Number
      {
         return this._lastUpdate;
      }
      
      public function get isRunning() : Boolean
      {
         return this._running;
      }
   }
}

