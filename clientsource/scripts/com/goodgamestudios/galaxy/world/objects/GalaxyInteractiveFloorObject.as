package com.goodgamestudios.galaxy.world.objects
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.battleSystem.GalaxyBattleExplosionEffectManager;
   import com.goodgamestudios.galaxy.world.battleSystem.GalaxyBattleWeaponEffectManager;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BattleActionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.InteractiveAnimationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.galaxy.world.vo.weaponeffect.BasicWeaponEffectVO;
   import com.goodgamestudios.isocore.IIsoWorld;
   import com.goodgamestudios.isocore.helper.IsoGraphicHelper;
   import com.goodgamestudios.isocore.objects.FloorObject;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.observer.IUpdatable;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.analyse.LayerInfo;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.DisplayObjectClipSource;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import com.goodgamestudios.rendering.container.IClipContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyInteractiveFloorObject extends FloorObject implements IUpdatable
   {
      
      public var bounds:Rectangle;
      
      public var objectContainer:IClipContainer;
      
      public var objectClip:IGoodgameClip;
      
      protected var hitArea:Sprite;
      
      public var damageLayer:Sprite;
      
      public var staticIconLayer:GoodgameMovieClip;
      
      protected var backgroundLayer:Sprite;
      
      protected var clipLayerInfo:ClipLayerInfo;
      
      protected var _objectBounds:Rectangle = new Rectangle();
      
      protected var _startBounds:Rectangle = new Rectangle();
      
      protected var additionalClips:Dictionary = new Dictionary();
      
      protected var _rotationSteps:int = 16;
      
      private var fallbackRotationFrame:int;
      
      private var radiansToFrameList:Vector.<Vector.<Number>>;
      
      protected var animationActive:Boolean;
      
      private var nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int = 1000;
      
      public function GalaxyInteractiveFloorObject()
      {
         super();
         isMutable = true;
      }
      
      override public function initialize(param1:VisualVO, param2:IIsoWorld) : void
      {
         super.initialize(param1,param2);
         this.updateInterval = 500;
      }
      
      protected function addBackgroundLayer() : void
      {
         this.backgroundLayer = new Sprite();
         this.backgroundLayer.mouseEnabled = false;
         this.backgroundLayer.mouseChildren = false;
         disp.addChild(this.backgroundLayer);
      }
      
      protected function createHitArea() : void
      {
         this.hitArea = IsoGraphicHelper.getIsoRectangle(isoObjectVO.width,isoObjectVO.height,world.map.grid.tileW,16711680,0);
         this.hitArea.x = world.map.grid.tileW;
         this.hitArea.mouseChildren = this.hitArea.mouseEnabled = this.interactiveAnimation.isInteractive;
         disp.addChild(this.hitArea);
         disp.setChildIndex(this.hitArea,disp.numChildren - 1);
      }
      
      protected function addStaticIconLayer() : void
      {
         this.staticIconLayer = new GoodgameMovieClip();
         this.staticIconLayer.x = world.map.grid.tileW;
         this.staticIconLayer.y = world.map.grid.tileH * (this.worldObjectVO.height / 2);
         disp.addChild(this.staticIconLayer);
      }
      
      protected function addObjectContainer() : void
      {
         this.objectContainer = new BitmapClipContainer();
         this.objectContainer.mouseEnabled = false;
         Sprite(this.objectContainer).mouseChildren = false;
         disp.addChild(this.objectContainer.asDisplayObject());
         this.createHitArea();
      }
      
      protected function initLayer() : void
      {
      }
      
      protected function refreshBounds() : void
      {
         this._objectBounds = this.objectContainer.asDisplayObject().getBounds(disp);
      }
      
      public function get uiBounds() : Rectangle
      {
         this._objectBounds = this.objectContainer.asDisplayObject().getBounds(disp);
         return this._objectBounds;
      }
      
      public function get startBounds() : Rectangle
      {
         return this._startBounds;
      }
      
      protected function addMouseHandler() : void
      {
         if(this.hitArea)
         {
            this.hitArea.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            this.hitArea.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            this.hitArea.addEventListener(MouseEvent.MOUSE_OVER,this.onRollOver);
            this.hitArea.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
            this.hitArea.addEventListener(MouseEvent.MOUSE_OUT,this.onRollOut);
         }
      }
      
      protected function removeMouseHandler() : void
      {
         if(this.hitArea)
         {
            this.hitArea.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            this.hitArea.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            this.hitArea.removeEventListener(MouseEvent.MOUSE_OVER,this.onRollOver);
            this.hitArea.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
            this.hitArea.removeEventListener(MouseEvent.MOUSE_OUT,this.onRollOut);
         }
      }
      
      protected function addEventListener() : void
      {
      }
      
      public function disableEvents() : void
      {
      }
      
      protected function loadObjectClip() : void
      {
         var _loc1_:String = this.getObjectClipAssetFileUrl;
         var _loc2_:String = this.getObjectClipClassName;
         var _loc3_:IExternalClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc2_,_loc1_);
         if(!_loc3_.isLoaded)
         {
            _loc3_.clipLoadedAndConverted.addOnce(this.objectBitmapClipIsLoaded);
         }
         else
         {
            this.objectBitmapClipIsLoaded(_loc3_);
         }
         this.objectClip = new GoodgameBitmapClipExternal(_loc3_,this.interactiveAnimation.frameRate,GalaxyModel.gfxData.animationActive);
         this.objectClip.isInteractive = false;
         this.objectContainer.addItem(this.objectClip);
      }
      
      public function removeObjectClip() : void
      {
         this.objectContainer.removeItem(this.objectClip);
      }
      
      protected function get getObjectClipClassName() : String
      {
         var _loc1_:StringComponent = this.worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         return _loc1_.objectClipClassName;
      }
      
      protected function get getObjectClipAssetFileUrl() : String
      {
         var _loc1_:StringComponent = this.worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         return _loc1_.assetFileURL;
      }
      
      public function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         this.clipLayerInfo = (param1 as DisplayObjectClipSource).layerInfo;
         this.bitmapClipIsLoaded(param1);
      }
      
      protected function bitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         this.addAdditionalClips();
         this.refreshBounds();
         this.animationActive = true;
         this._startBounds = this.objectContainer.asDisplayObject().getBounds(disp);
      }
      
      protected function addAdditionalClip(param1:Sprite, param2:String, param3:String, param4:String, param5:int = 24, param6:Boolean = true, param7:Number = 1, param8:Boolean = false) : void
      {
      }
      
      public function removeAllAdditionalClips() : void
      {
         var _loc1_:IGoodgameClip = null;
         for each(_loc1_ in this.additionalClips)
         {
            if(_loc1_.asDisplayObject().parent)
            {
               _loc1_.asDisplayObject().parent.removeChild(_loc1_.asDisplayObject());
            }
            _loc1_.dispose();
            _loc1_ = null;
         }
      }
      
      protected function removeAdditionalClips(param1:String) : void
      {
         var _loc3_:LayerInfo = null;
         var _loc4_:IGoodgameClip = null;
         if(!this.clipLayerInfo)
         {
            return;
         }
         var _loc2_:Vector.<LayerInfo> = this.clipLayerInfo.getLayerByName(param1);
         for each(_loc3_ in _loc2_)
         {
            if(this.additionalClips[_loc3_] != null)
            {
               _loc4_ = this.additionalClips[_loc3_];
               _loc4_.dispose();
               if(_loc4_.asDisplayObject().parent)
               {
                  _loc4_.asDisplayObject().parent.removeChild(_loc4_.asDisplayObject());
               }
               delete this.additionalClips[_loc3_];
            }
         }
      }
      
      protected function addAdditionalClips() : void
      {
      }
      
      protected function additionalClipLoaded(param1:IExternalClipSource) : void
      {
         this.refreshBounds();
         this.animationActive = true;
         this._startBounds = this.objectContainer.asDisplayObject().getBounds(disp);
      }
      
      public function rotate(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:Vector.<Number> = null;
         if(!this.worldObjectVO.wasOnMap || !this.objectClip)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < this._rotationSteps)
         {
            _loc6_ = this.radiansToFrameList[_loc5_] as Vector.<Number>;
            _loc2_ = _loc6_[0];
            _loc3_ = _loc6_[1];
            if(param1 >= _loc2_ && param1 < _loc3_)
            {
               _loc4_ = true;
               break;
            }
            _loc5_++;
         }
         if(_loc4_)
         {
            this.objectClip.gotoAndStop(_loc5_ + 1);
         }
         else
         {
            this.objectClip.gotoAndStop(this.fallbackRotationFrame + 1);
         }
      }
      
      public function objectRadian(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param2;
         var _loc6_:Number = param3 - param4;
         return Math.atan2(_loc6_,_loc5_);
      }
      
      private function initRotateSteps() : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Vector.<Number> = null;
         this.radiansToFrameList = new Vector.<Vector.<Number>>();
         var _loc1_:Number = Math.PI * 2;
         var _loc2_:Number = _loc1_ / this._rotationSteps;
         var _loc3_:Number = _loc2_ * 2;
         var _loc4_:Number = Math.PI * -1;
         var _loc8_:int = 0;
         while(_loc8_ < this._rotationSteps)
         {
            _loc7_ = new Vector.<Number>();
            _loc5_ = _loc4_ + _loc3_;
            if(_loc5_ >= Math.PI)
            {
               _loc5_ -= _loc1_;
            }
            _loc7_.push(_loc5_);
            _loc6_ = _loc5_ + _loc2_;
            if(_loc6_ > Math.PI)
            {
               _loc6_ -= _loc1_;
            }
            _loc7_.push(_loc6_);
            this.radiansToFrameList.push(_loc7_);
            _loc4_ += _loc2_;
            _loc8_++;
         }
         this.fallbackRotationFrame = this._rotationSteps - this._rotationSteps / 8;
      }
      
      public function fire(param1:BattleActionFireVO) : BattleActionFireVO
      {
         var _loc2_:BasicWeaponEffectVO = GalaxyBattleWeaponEffectManager.instance().createEffectVO(param1) as BasicWeaponEffectVO;
         world.addLevelElement(_loc2_);
         param1.weaponEffectDelay = _loc2_.time;
         return param1;
      }
      
      public function processWeaponImpact(param1:BattleActionFireVO) : void
      {
         var _loc2_:BattleActionComponent = null;
         var _loc3_:HealthComponent = this.worldObjectVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc3_)
         {
            _loc3_.battleHPChangeSignal.addOnce(this.onBattleHPChange);
         }
         if(this.worldObjectVO.getComponent(BattleActionComponent.TYPE) == null)
         {
            _loc2_ = new BattleActionComponent();
            this.worldObjectVO.addComponent(_loc2_,true);
         }
         else
         {
            _loc2_ = this.worldObjectVO.getComponent(BattleActionComponent.TYPE) as BattleActionComponent;
         }
         _loc2_.weaponEffectDelay = param1.weaponEffectDelay;
         _loc2_.changedHP = param1.effectedTargetBattleActionHpVO.hp;
         _loc2_.ammoHitAssetClassName = param1.ammo.ammoHitAssetClassName;
         _loc2_.hitAni = param1.ammo.hitAni;
      }
      
      protected function onBattleHPChange(param1:BattleActionComponent) : void
      {
      }
      
      protected function displayHitAni(param1:BattleActionComponent) : void
      {
         var _loc2_:Class = null;
         var _loc3_:MovieClip = null;
         if(param1.hitAni)
         {
            _loc2_ = getDefinitionByName(param1.ammoHitAssetClassName) as Class;
            _loc3_ = new _loc2_();
            _loc3_.gotoAndPlay(1);
            this.damageLayer.addChild(_loc3_);
         }
      }
      
      protected function addExplosionEffect() : void
      {
         this.damageLayer.addChild(GalaxyBattleExplosionEffectManager.instance().createEffectAsset("Explosion",group));
      }
      
      protected function onAnimationStateChanged(param1:Boolean) : void
      {
         if(param1)
         {
            this.startAllAnimations();
         }
         else
         {
            this.stopAllAnimations();
         }
      }
      
      public function startAllAnimations() : void
      {
         var _loc1_:IGoodgameClip = null;
         this.animationActive = true;
         if(GalaxyModel.gfxData.animationActive && wasOnMap && (this.interactiveAnimation && !this.interactiveAnimation.isScriptAnimated))
         {
            if(this.objectClip)
            {
               this.objectClip.play();
            }
            if(this.additionalClips)
            {
               for each(_loc1_ in this.additionalClips)
               {
                  _loc1_.play();
               }
            }
         }
      }
      
      public function stopAllAnimations() : void
      {
         var _loc1_:IGoodgameClip = null;
         this.animationActive = false;
         if(this.objectClip)
         {
            this.objectClip.stop();
         }
         if(this.additionalClips)
         {
            for each(_loc1_ in this.additionalClips)
            {
               _loc1_.stop();
            }
         }
      }
      
      override public function update(param1:Number) : void
      {
         if(param1 > this.nextUpdateInterval)
         {
            this.nextUpdateInterval = param1 + this._updateInterval;
            executeUpdate(param1);
         }
      }
      
      public function get updateInterval() : int
      {
         return this._updateInterval;
      }
      
      public function set updateInterval(param1:int) : void
      {
         this._updateInterval = param1;
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         this.galaxyIsoWorld.isoObjectMouseDownSignal.signal(this);
         switch(this.galaxyIsoWorld.worldState)
         {
            case GalaxyIsoWorld.WORLDSTATE_RUN:
               this.onMouseDownRun(param1);
               break;
            case GalaxyIsoWorld.WORLDSTATE_DECOMODE:
               this.onMouseDownDeko(param1);
         }
      }
      
      protected function onMouseDownRun(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseDownDeko(param1:MouseEvent) : void
      {
         if(isMovable)
         {
            startDrag();
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         this.galaxyIsoWorld.isoObjectMouseUpSignal.signal(this);
         switch(this.galaxyIsoWorld.worldState)
         {
            case GalaxyIsoWorld.WORLDSTATE_RUN:
               if(!world.mouse.isWorldDragging)
               {
                  this.onMouseUpRun(param1);
               }
               break;
            case GalaxyIsoWorld.WORLDSTATE_DECOMODE:
               this.onMouseUpDeko(param1);
         }
      }
      
      protected function onMouseUpRun(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseUpDeko(param1:MouseEvent) : void
      {
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         this.galaxyIsoWorld.mouse.objectUnderMouse = this;
         this.galaxyIsoWorld.isoObjectMouseOverSignal.signal(this);
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         switch(this.galaxyIsoWorld.worldState)
         {
            case GalaxyIsoWorld.WORLDSTATE_RUN:
               this.onRollOutRun(param1);
               break;
            case GalaxyIsoWorld.WORLDSTATE_DECOMODE:
               this.onRollOutDeko(param1);
         }
      }
      
      protected function onRollOutRun(param1:MouseEvent) : void
      {
         this.galaxyIsoWorld.mouse.objectUnderMouse = null;
         this.galaxyIsoWorld.isoObjectMouseOutSignale.signal(this);
      }
      
      protected function onRollOutDeko(param1:MouseEvent) : void
      {
         this.galaxyIsoWorld.mouse.objectUnderMouse = null;
         this.galaxyIsoWorld.isoObjectMouseOutSignale.signal(this);
      }
      
      public function get isDragging() : Boolean
      {
         return world.mouse.iDragObject == this;
      }
      
      public function get visualObjectMiddlePoint() : Point
      {
         return new Point();
      }
      
      protected function get galaxyIsoWorld() : GalaxyIsoWorld
      {
         return world as GalaxyIsoWorld;
      }
      
      public function get interactiveAnimation() : InteractiveAnimationComponent
      {
         return this.worldObjectVO.getComponent(InteractiveAnimationComponent.TYPE) as InteractiveAnimationComponent;
      }
      
      protected function removeEventListener() : void
      {
         var _loc1_:HealthComponent = this.worldObjectVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc1_)
         {
            _loc1_.battleHPChangeSignal.remove(this.onBattleHPChange);
         }
      }
      
      public function destroy() : void
      {
         if(this.objectContainer)
         {
            this.objectContainer.dispose();
         }
         this.removeAllAdditionalClips();
         this.removeEventListener();
         this.worldObjectVO.destroy();
         this.removeMouseHandler();
      }
      
      public function get worldObjectVO() : GalaxyWorldObjectVO
      {
         return vo as GalaxyWorldObjectVO;
      }
      
      public function get rotationSteps() : int
      {
         return this._rotationSteps;
      }
      
      public function set rotationSteps(param1:int) : void
      {
         this.radiansToFrameList = new Vector.<Vector.<Number>>();
         this._rotationSteps = param1;
         this.initRotateSteps();
      }
   }
}

