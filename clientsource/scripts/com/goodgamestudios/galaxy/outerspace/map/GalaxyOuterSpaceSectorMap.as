package com.goodgamestudios.galaxy.outerspace.map
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerStationListVO;
   import com.goodgamestudios.galaxy.outerspace.camera.GalaxyOuterSpaceSectorMapCamera;
   import com.goodgamestudios.galaxy.outerspace.camera.IOuterSpaceMapCamera;
   import com.goodgamestudios.galaxy.outerspace.collection.IOuterSpaceLayerCollection;
   import com.goodgamestudios.galaxy.outerspace.collection.IOuterSpaceObjectCollection;
   import com.goodgamestudios.galaxy.outerspace.collection.OuterSpaceSectorLayerCollection;
   import com.goodgamestudios.galaxy.outerspace.collection.OuterSpaceSectorObjectCollection;
   import com.goodgamestudios.galaxy.outerspace.helper.OuterSpaceSectorHelper;
   import com.goodgamestudios.galaxy.outerspace.mouse.GalaxyOuterSpaceSectorMapMouse;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   import com.goodgamestudios.galaxy.outerspace.objects.sector.BasicSector;
   import com.goodgamestudios.galaxy.outerspace.vo.sector.BasicSectorVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.math.Random;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.DisplayObjectClipSource;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import com.goodgamestudios.rendering.container.IClipContainer;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.PointSignal;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyOuterSpaceSectorMap extends Sprite implements IOuterSpaceMap
   {
      
      protected var _mapLayer:Sprite;
      
      private var backgroundLayer:Sprite;
      
      protected var _mouse:GalaxyOuterSpaceSectorMapMouse;
      
      protected var _camera:IOuterSpaceMapCamera;
      
      protected var _objectCollection:IOuterSpaceObjectCollection;
      
      protected var _layerCollection:IOuterSpaceLayerCollection;
      
      private var starLayer:GoodgameMovieClip;
      
      private var crapLayer:GoodgameMovieClip;
      
      private var oldMapPosX:Number;
      
      private var oldMapPosY:Number;
      
      private const BG_PARALLAX_OFFSET:int = 20;
      
      private const CRAP_PARALLAX_OFFSET:int = 7;
      
      protected var objectContainer:IClipContainer;
      
      protected var objectClip:IGoodgameClip;
      
      protected var clipLayerInfo:ClipLayerInfo;
      
      public var onMoveSignal:PointSignal = new PointSignal();
      
      public var mapMouseDownSignal:NoneValueSignal = new NoneValueSignal();
      
      public var mapMouseUpSignal:NoneValueSignal = new NoneValueSignal();
      
      public var mapMapMouseClickSignal:NoneValueSignal = new NoneValueSignal();
      
      public var showRingMenuSignal:ArraySignal = new ArraySignal();
      
      public var showInfoToolTipSignal:ArraySignal = new ArraySignal();
      
      private var starData:BitmapData;
      
      public function GalaxyOuterSpaceSectorMap()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.initialStarData();
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         stage.scaleMode = StageScaleMode.NO_SCALE;
         this.initMap();
         stage.addEventListener(Event.RESIZE,this.onResize);
         stage.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
      }
      
      private function onRemove(param1:Event) : void
      {
         stage.removeEventListener(Event.RESIZE,this.onResize);
         stage.removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
         this.removeOuterSpaceMap();
      }
      
      private function onResize(param1:Event) : void
      {
         if(stage)
         {
            this.camera.updateViewport();
         }
      }
      
      public function initMap() : void
      {
         this.addBackground();
         this._mapLayer = new Sprite();
         addChild(this._mapLayer);
         this._mouse = new GalaxyOuterSpaceSectorMapMouse(this);
         this._camera = new GalaxyOuterSpaceSectorMapCamera(this);
         this._layerCollection = new OuterSpaceSectorLayerCollection();
         this._layerCollection.init(this._mapLayer);
         this._objectCollection = new OuterSpaceSectorObjectCollection();
      }
      
      public function startMap() : void
      {
         this.initCameraPosition();
         this.oldMapPosX = this.mapLayer.x;
         this.oldMapPosY = this.mapLayer.y;
         this.onMoveSignal.signal(this.camera.getCenteredMapPosition());
         this.centerParallaxLayer();
      }
      
      private function initCameraPosition() : void
      {
         if(GalaxyModel.outerSpaceSectorData.centerCurrentStation)
         {
            this.camera.initViewport(GalaxyModel.outerSpaceSectorData.lastStationCoordinates);
         }
         else
         {
            this.camera.initViewport(GalaxyModel.outerSpaceSectorData.cameraPos);
         }
      }
      
      private function addBackground() : void
      {
         var _loc2_:String = null;
         var _loc4_:int = 0;
         var _loc5_:IExternalClipSource = null;
         this.backgroundLayer = new Sprite();
         addChild(this.backgroundLayer);
         this.starLayer = new GoodgameMovieClip();
         addChild(this.starLayer);
         this.crapLayer = new GoodgameMovieClip();
         addChild(this.crapLayer);
         this.objectContainer = new BitmapClipContainer();
         this.backgroundLayer.addChild(this.objectContainer.asDisplayObject());
         this.backgroundLayer.addChild(this.starLayer);
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("OuterSpaceSectorAssets");
         _loc2_ = "OuterSpaceSectorBackground";
         var _loc3_:int = 0;
         while(_loc3_ < Constants_Outerspace.SECTOR_MAP_BG_COUNT)
         {
            _loc4_ = 0;
            while(_loc4_ < Constants_Outerspace.SECTOR_MAP_BG_COUNT)
            {
               _loc5_ = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc2_,_loc1_);
               this.objectClip = new GoodgameBitmapClipExternal(_loc5_,1,true);
               this.objectClip.x = _loc3_ * Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE;
               this.objectClip.y = _loc4_ * Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE;
               this.objectContainer.addItem(this.objectClip);
               if(!_loc5_.isLoaded)
               {
                  _loc5_.clipLoadedAndConverted.addOnce(this.objectBitmapClipIsLoaded);
               }
               else
               {
                  this.objectBitmapClipIsLoaded(_loc5_);
               }
               this.addStars(new Point(this.objectClip.x,this.objectClip.y));
               this.addCrapObjects(new Point(this.objectClip.x,this.objectClip.y));
               _loc4_++;
            }
            _loc3_++;
         }
         this.objectContainer.x = this.starLayer.x = this.crapLayer.x = -this.objectContainer.asDisplayObject().width / 2;
         this.objectContainer.y = this.starLayer.y = this.crapLayer.y = -this.objectContainer.asDisplayObject().height / 2;
      }
      
      private function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         this.clipLayerInfo = (param1 as DisplayObjectClipSource).layerInfo;
      }
      
      private function addCrapObjects(param1:Point) : void
      {
         var _loc2_:String = null;
         var _loc9_:GoodgameDisplayObjectClipExternal = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:GoodgameDisplayObjectClipExternal = null;
         var _loc13_:int = 0;
         var _loc3_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("OuterSpaceSectorAssets");
         var _loc4_:Array = [new Point(550,1370),new Point(1110,660),new Point(170,210)];
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = "OuterSpaceSectorCloud_" + int(_loc5_ + 1);
            _loc9_ = new GoodgameDisplayObjectClipExternal(_loc2_,_loc3_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
            this.crapLayer.addChild(_loc9_.asDisplayObject());
            _loc9_.x = param1.x + _loc4_[_loc5_].x;
            _loc9_.y = param1.y + _loc4_[_loc5_].y;
            _loc5_++;
         }
         var _loc6_:int = Math.round(Math.sqrt(Constants_Outerspace.SECTOR_MAP_RANDOM_OBJECTS_IN_ONE_BG));
         var _loc7_:int = Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE / _loc6_;
         var _loc8_:int = 1;
         while(_loc8_ < _loc6_ + 1)
         {
            _loc10_ = 1;
            while(_loc10_ < _loc6_ + 1)
            {
               _loc11_ = Random.integer(1,Constants_Outerspace.SECTOR_MAP_RANDOM_OBJECTS_COUNT);
               _loc2_ = "OuterSpaceSectorRandomObject_" + _loc11_;
               _loc12_ = new GoodgameDisplayObjectClipExternal(_loc2_,_loc3_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
               this.crapLayer.addChild(_loc12_.asDisplayObject());
               _loc13_ = Random.integer(-_loc7_ / 2,_loc7_ / 2);
               _loc12_.x = param1.x + _loc8_ * _loc7_ + _loc13_;
               _loc12_.y = param1.y + _loc10_ * _loc7_ + _loc13_;
               _loc10_++;
            }
            _loc8_++;
         }
      }
      
      private function initialStarData() : void
      {
         var _loc5_:Rectangle = null;
         var _loc6_:Point = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:BitmapData = null;
         this.starData = new BitmapData(Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE,Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE,true,Constants_Outerspace.COLOR_BG);
         this.starData.lock();
         var _loc1_:BitmapData = new BitmapData(1,1,false,54527);
         var _loc2_:BitmapData = new BitmapData(1,1,false,13396);
         var _loc3_:BitmapData = new BitmapData(3,3,false,20866);
         var _loc4_:Array = [_loc1_,_loc2_,_loc3_];
         var _loc7_:int = 0;
         while(_loc7_ < 2000)
         {
            _loc8_ = Random.integer(Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE);
            _loc9_ = Random.integer(Constants_Outerspace.SECTOR_MAP_BG_PIXELSIZE);
            _loc6_ = new Point(_loc8_,_loc9_);
            _loc10_ = _loc4_[Random.integer(_loc4_.length)] as BitmapData;
            _loc5_ = new Rectangle(0,0,_loc10_.width,_loc10_.height);
            this.starData.copyPixels(_loc10_,_loc5_,_loc6_);
            _loc7_++;
         }
         this.starData.unlock();
      }
      
      private function addStars(param1:Point) : void
      {
         var _loc2_:Bitmap = new Bitmap(this.starData);
         _loc2_.x = param1.x;
         _loc2_.y = param1.y;
         this.starLayer.addChild(_loc2_);
      }
      
      private function addVisualMapElement(param1:VisualOuterSpaceElement) : void
      {
         param1.addDispToLayer(this._layerCollection.getLayerForObject(param1));
         if(param1 is BasicSector)
         {
            this.sortSectorsOnSectorLayer();
         }
      }
      
      private function sortSectorsOnSectorLayer() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.layerCollection.sectorLayer.numChildren)
         {
            _loc1_.push(this.layerCollection.sectorLayer.getChildAt(_loc2_));
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length - 1)
         {
            _loc3_ = _loc2_ + 1;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc1_[_loc2_].y < _loc1_[_loc3_].y)
               {
                  _loc4_ = _loc1_[_loc2_];
                  _loc1_[_loc2_] = _loc1_[_loc3_];
                  _loc1_[_loc3_] = _loc4_;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            this.layerCollection.sectorLayer.setChildIndex(_loc1_[_loc2_],0);
            _loc2_++;
         }
      }
      
      public function onDragWorld() : void
      {
         this.camera.updateViewport();
         this.moveBackground();
         this.onMoveSignal.signal(this.camera.getCenteredMapPosition());
      }
      
      public function onChangeViewport() : void
      {
         var _loc1_:BasicSectorVO = null;
         this.objectCollection.getNewSectorsInViewport(this.camera.viewport);
         var _loc2_:int = 0;
         while(_loc2_ < this.objectCollection.sectorsInOldViewport.length)
         {
            _loc1_ = this.objectCollection.sectorsInOldViewport[_loc2_];
            if(!_loc1_.isInViewport(this.camera.viewport))
            {
               _loc1_.isVisibleOnMap = false;
            }
            _loc2_++;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.objectCollection.sectorsInCurrentViewport.length)
         {
            _loc1_ = this.objectCollection.sectorsInCurrentViewport[_loc3_];
            if(this.objectCollection.getSectorVEByXY(new Point(_loc1_.x,_loc1_.y)))
            {
               _loc1_.isVisibleOnMap = true;
            }
            else
            {
               this.addObjectElement(_loc1_);
            }
            _loc3_++;
         }
         GalaxyModel.outerSpaceSectorData.updateSectorViewport(this.objectCollection.sectorsInCurrentViewport,this.camera.viewport);
         this.moveBackground();
      }
      
      private function addObjectElement(param1:VisualVO) : VisualOuterSpaceElement
      {
         var _loc2_:VisualOuterSpaceElement = null;
         var _loc3_:Class = getDefinitionByName(this.objectClassPath + param1.group.toLowerCase() + "::" + param1.name + param1.group) as Class;
         _loc2_ = new _loc3_();
         _loc2_.initialize(param1,this);
         this._objectCollection.addObject(_loc2_);
         this.addVisualMapElement(_loc2_);
         return _loc2_;
      }
      
      public function centerParallaxLayer(param1:Point = null) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1)
         {
            _loc2_ = (param1.x - Constants_Outerspace.LABELS_X.length) * -10;
            _loc3_ = (param1.y - Constants_Outerspace.LABELS_Y.length) * -10;
            this.backgroundLayer.x = 0 + _loc2_;
            this.backgroundLayer.y = 0 + _loc3_;
            this.crapLayer.x = -this.objectContainer.asDisplayObject().width / 2 + _loc2_;
            this.crapLayer.y = -this.objectContainer.asDisplayObject().height / 2 + _loc3_;
         }
         else
         {
            this.backgroundLayer.x = this.backgroundLayer.y = 0;
            this.crapLayer.x = -this.objectContainer.asDisplayObject().width / 2;
            this.crapLayer.y = -this.objectContainer.asDisplayObject().height / 2;
         }
      }
      
      private function moveBackground() : void
      {
         if(this.mapLayer.x != this.oldMapPosX)
         {
            this.backgroundLayer.x -= (this.oldMapPosX - this.mapLayer.x) / this.BG_PARALLAX_OFFSET;
            this.crapLayer.x -= (this.oldMapPosX - this.mapLayer.x) / this.CRAP_PARALLAX_OFFSET;
         }
         if(this.mapLayer.y != this.oldMapPosY)
         {
            this.backgroundLayer.y -= (this.oldMapPosY - this.mapLayer.y) / this.BG_PARALLAX_OFFSET;
            this.crapLayer.y -= (this.oldMapPosY - this.mapLayer.y) / this.CRAP_PARALLAX_OFFSET;
         }
         this.oldMapPosX = this.mapLayer.x;
         this.oldMapPosY = this.mapLayer.y;
      }
      
      public function showLines(param1:Point, param2:Vector.<OwnerStationListVO>, param3:uint = 0) : void
      {
         var _loc4_:Point = null;
         var _loc5_:Sprite = null;
         var _loc6_:Point = null;
         var _loc7_:OwnerStationListVO = null;
         this.clearLines();
         if(param2.length == 0)
         {
            return;
         }
         if(this.layerCollection.lineLayer)
         {
            _loc4_ = OuterSpaceSectorHelper.objectToPixelCenter(param1);
            _loc5_ = this.layerCollection.lineLayer;
            _loc5_.graphics.lineStyle(5,param3);
            for each(_loc7_ in param2)
            {
               _loc6_ = OuterSpaceSectorHelper.objectToPixelCenter(new Point(_loc7_.x,_loc7_.y));
               if(!_loc4_.equals(_loc6_))
               {
                  _loc5_.graphics.moveTo(_loc4_.x,_loc4_.y);
                  _loc5_.graphics.lineTo(_loc6_.x,_loc6_.y);
               }
            }
         }
      }
      
      public function clearLines() : void
      {
         if(this.layerCollection.lineLayer)
         {
            this.layerCollection.lineLayer.graphics.clear();
         }
      }
      
      public function removeOuterSpaceMap() : void
      {
         if(this.starLayer)
         {
            this.starLayer.clear();
         }
         if(this.crapLayer)
         {
            this.crapLayer.clear();
         }
         this.removeAllSectors();
      }
      
      private function removeAllSectors() : void
      {
         var _loc3_:BasicSector = null;
         var _loc4_:BasicSector = null;
         var _loc1_:Array = this.objectCollection.mapSectors;
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(_loc3_);
         }
         for each(_loc4_ in _loc2_)
         {
            this.removeVisualMapElement(_loc4_);
         }
      }
      
      private function removeVisualMapElement(param1:VisualOuterSpaceElement) : void
      {
         if(!param1)
         {
            return;
         }
         param1.remove();
         param1.removeDispFromWorld();
         this._objectCollection.removeObject(param1);
      }
      
      public function removeObjectByID(param1:int) : void
      {
         var _loc2_:VisualOuterSpaceElement = this._objectCollection.getOuterSpaceObjectById(param1);
         if(_loc2_)
         {
            this.removeVisualMapElement(_loc2_);
         }
      }
      
      public function getObjectVEByXY(param1:Point) : InteractiveOuterSpaceObject
      {
         var _loc2_:BasicSector = this.objectCollection.getSectorVEByXY(param1);
         if(!_loc2_)
         {
            return null;
         }
         return _loc2_.getObjectVEByAbsolutXY(param1);
      }
      
      public function get mapLayer() : Sprite
      {
         return this._mapLayer;
      }
      
      public function get layerCollection() : OuterSpaceSectorLayerCollection
      {
         return this._layerCollection as OuterSpaceSectorLayerCollection;
      }
      
      public function get objectCollection() : OuterSpaceSectorObjectCollection
      {
         return this._objectCollection as OuterSpaceSectorObjectCollection;
      }
      
      public function get camera() : IOuterSpaceMapCamera
      {
         return this._camera as GalaxyOuterSpaceSectorMapCamera;
      }
      
      public function get mouse() : GalaxyOuterSpaceSectorMapMouse
      {
         return this._mouse;
      }
      
      private function get objectClassPath() : String
      {
         return Constants_Basic.WORLDMAP_OBJECT_CLASSPATH;
      }
   }
}

