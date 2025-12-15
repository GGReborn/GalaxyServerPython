package com.goodgamestudios.galaxy.world.objects.building.basic
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.constants.shared.BuildingState;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.helper.BitmapClipLoaderHelper;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties.IVisualProperties;
   import com.goodgamestudios.galaxy.world.objects.building.states.ABuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.BattleState;
   import com.goodgamestudios.galaxy.world.objects.building.states.BuildInProgressBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.BuildStoppedBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.CompleteBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.IBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.RepairInProgressBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.SpyState;
   import com.goodgamestudios.galaxy.world.objects.building.states.ToRemoveState;
   import com.goodgamestudios.galaxy.world.objects.building.states.UpgradeInProgressBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.UpgradeStoppedBuildingState;
   import com.goodgamestudios.galaxy.world.objects.building.states.WaitForServerBuildingState;
   import com.goodgamestudios.galaxy.world.objects.components.IProgressBarComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AssetComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BattleActionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ConnectionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.isocore.IsoWorld;
   import com.goodgamestudios.isocore.helper.IsoGraphicHelper;
   import com.goodgamestudios.isocore.signal.isoobject.IsoObjectSignal;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalTexturePackerClipSource;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import com.goodgamestudios.utils.DictionaryUtil;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class BasicBuilding extends GalaxyInteractiveFloorObject implements IIngameUICapable
   {
      
      public static const BUILDINGSTATE_BATTLE:int = 999;
      
      public static const BUILDINGSTATE_SPY:int = 1000;
      
      private var stateDict:Dictionary = new Dictionary();
      
      private var _state:IBuildingState;
      
      public var buildingBar:IProgressBarComponent;
      
      protected var previewClip:IGoodgameClip;
      
      public var objectClipSource:IExternalClipSource;
      
      protected var _hasRingMenu:Boolean = false;
      
      protected var _focusArea:Sprite;
      
      protected var _targetArea:Sprite;
      
      private var _isVisualDestroyed:Boolean = false;
      
      private var _isTransparent:Boolean = false;
      
      protected var fxLayer:Sprite;
      
      public var frameworkBackLayer:Sprite;
      
      protected var tubeBackLayer:Sprite;
      
      protected var tubeBackConnectionLayer:Sprite;
      
      protected var tubeFrontLayer:Sprite;
      
      protected var tubeFrontConnectionLayer:Sprite;
      
      public var frameworkFrontLayer:Sprite;
      
      protected var colorMatrix:ColorMatrix = new ColorMatrix();
      
      public var isoObjectPositionChangedSignal:IsoObjectSignal = new IsoObjectSignal();
      
      private const FOCUSCOLOR:uint = 4172277;
      
      private const AREABLOCKEDCOLOR:uint = 16470331;
      
      private const AREAFREECOLOR:uint = 5238121;
      
      private const PVE_SUFFIX:String = "Gorox";
      
      public function BasicBuilding()
      {
         this.stateDict[BuildingState.COMPLETE] = CompleteBuildingState;
         this.stateDict[BuildingState.BUILDINPROGRESS] = BuildInProgressBuildingState;
         this.stateDict[BuildingState.BUILDSTOPPED] = BuildStoppedBuildingState;
         this.stateDict[BuildingState.REPAIRINPROGRESS] = RepairInProgressBuildingState;
         this.stateDict[BuildingState.UPGRADEINPROGRESS] = UpgradeInProgressBuildingState;
         this.stateDict[BuildingState.UPGRADESTOPPED] = UpgradeStoppedBuildingState;
         this.stateDict[BuildingState.WAITFORSERVER] = WaitForServerBuildingState;
         this.stateDict[BuildingState.TOREMOVE] = ToRemoveState;
         this.stateDict[BUILDINGSTATE_BATTLE] = BattleState;
         this.stateDict[BUILDINGSTATE_SPY] = SpyState;
         super();
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
         disp.mouseEnabled = false;
         addBackgroundLayer();
         this.addObjectContainer();
         this.initLayer();
         addStaticIconLayer();
         this.loadPreviewClip();
         addMouseHandler();
         this.addEventListener();
         if(GalaxyModel.stationData.isUserStation)
         {
            this.setState(this.build.buildingState);
         }
         else
         {
            this.setState(BUILDINGSTATE_SPY);
         }
      }
      
      override protected function addObjectContainer() : void
      {
         this.tubeBackConnectionLayer = new Sprite();
         disp.addChild(this.tubeBackConnectionLayer);
         this.tubeBackConnectionLayer.mouseChildren = false;
         this.tubeBackConnectionLayer.mouseEnabled = false;
         this.frameworkBackLayer = new Sprite();
         disp.addChild(this.frameworkBackLayer);
         this.frameworkBackLayer.mouseChildren = false;
         this.frameworkBackLayer.mouseEnabled = false;
         this.tubeBackLayer = new Sprite();
         disp.addChild(this.tubeBackLayer);
         this.tubeBackLayer.mouseChildren = false;
         this.tubeBackLayer.mouseEnabled = false;
         objectContainer = new BitmapClipContainer();
         disp.addChild(objectContainer.asDisplayObject());
         objectContainer.mouseEnabled = false;
         Sprite(objectContainer).mouseChildren = false;
         this.tubeFrontLayer = new Sprite();
         disp.addChild(this.tubeFrontLayer);
         this.tubeFrontLayer.mouseChildren = false;
         this.tubeFrontLayer.mouseEnabled = false;
         this.tubeFrontConnectionLayer = new Sprite();
         disp.addChild(this.tubeFrontConnectionLayer);
         this.tubeFrontConnectionLayer.mouseChildren = false;
         this.tubeFrontConnectionLayer.mouseEnabled = false;
         this.frameworkFrontLayer = new Sprite();
         disp.addChild(this.frameworkFrontLayer);
         this.frameworkFrontLayer.mouseChildren = false;
         this.frameworkFrontLayer.mouseEnabled = false;
         createHitArea();
      }
      
      override protected function initLayer() : void
      {
         this.fxLayer = new Sprite();
         this.fxLayer.mouseChildren = false;
         this.fxLayer.mouseEnabled = false;
         disp.addChild(this.fxLayer);
         damageLayer = new Sprite();
         damageLayer.mouseChildren = false;
         damageLayer.mouseEnabled = false;
         damageLayer.x = world.map.grid.tileW;
         damageLayer.y = world.map.grid.tileH * (this.buildingVO.height / 2);
         disp.addChild(damageLayer);
      }
      
      override protected function addEventListener() : void
      {
         super.addEventListener();
         vo.updateValuesFromServerSignal.add(this.onValueObjectChange);
         if(GalaxyModel.stationData.isUserStation)
         {
            this.build.buildProgressSignal.add(this.onBuildProgressChanged);
         }
         this.build.buildStateSignal.add(this.onBuildStateChanged);
         interactiveAnimation.startAnimationSignal.add(this.onStartAnimation);
         GalaxyModel.gfxData.gfxAnimatedStateChangeSignal.add(onAnimationStateChanged);
         var _loc1_:HealthComponent = this.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc1_)
         {
            _loc1_.updateHitpointsSignal.add(this.onChangeHitPoints);
         }
      }
      
      override protected function removeEventListener() : void
      {
         var _loc1_:HealthComponent = null;
         vo.updateValuesFromServerSignal.remove(this.onValueObjectChange);
         this.state.destroy();
         if(this.objectClipSource)
         {
            this.objectClipSource.clipLoadedAndConverted.removeAll();
         }
         if(this.buildingVO.composite)
         {
            if(this.build)
            {
               this.build.buildProgressSignal.remove(this.onBuildProgressChanged);
               this.build.buildStateSignal.remove(this.onBuildStateChanged);
            }
            if(interactiveAnimation)
            {
               interactiveAnimation.startAnimationSignal.remove(this.onStartAnimation);
            }
            _loc1_ = this.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(_loc1_)
            {
               _loc1_.updateHitpointsSignal.remove(this.onChangeHitPoints);
            }
         }
         GalaxyModel.gfxData.gfxAnimatedStateChangeSignal.remove(onAnimationStateChanged);
         super.removeEventListener();
      }
      
      override public function disableEvents() : void
      {
         this.removeEventListener();
         removeMouseHandler();
      }
      
      protected function loadPreviewClip() : void
      {
         var _loc1_:String = this.previewAssetClipClassName;
         var _loc2_:String = this.previewAssetClipAssetFileUr;
         this.objectClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc1_,_loc2_,null,ExternalTexturePackerClipSource,null,false,Constants_LoadingPriority.LOADING_PRIORITY_HIGH);
         if(!this.objectClipSource.isLoaded)
         {
            this.objectClipSource.clipLoadedAndConverted.addOnce(this.objectPreviewBitmapClipIsLoaded);
            this.previewClip = new GoodgameBitmapClipExternal(this.objectClipSource,interactiveAnimation.frameRate,GalaxyModel.gfxData.animationActive && wasOnMap && !interactiveAnimation.isScriptAnimated);
            this.previewClip.isInteractive = interactiveAnimation.isInteractive;
            this.previewClip.mouseEnabled = false;
            Sprite(this.previewClip).mouseChildren = false;
            objectContainer.addItem(this.previewClip);
            return;
         }
         this.objectPreviewBitmapClipIsLoaded(this.objectClipSource);
      }
      
      protected function objectPreviewBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         this.updateOriginImageSize(param1);
         this.setTexturePackerObjectClipPosition(this.previewClip);
         this.loadObjectClip();
      }
      
      override protected function loadObjectClip() : void
      {
         var _loc1_:String = this.mainAssetClipClassName;
         var _loc2_:String = this.mainAssetClipAssetFileUr;
         this.objectClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc1_,_loc2_,null,ExternalTexturePackerClipSource,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
         objectClip = new GoodgameBitmapClipExternal(this.objectClipSource,interactiveAnimation.frameRate,this.autoPlay);
         objectClip.isInteractive = interactiveAnimation.isInteractive;
         objectClip.mouseEnabled = false;
         Sprite(objectClip).mouseChildren = false;
         objectContainer.addItem(objectClip);
         if(!this.objectClipSource.isLoaded)
         {
            this.objectClipSource.clipLoadedAndConverted.addOnce(this.objectMainBitmapClipIsLoaded);
         }
         else
         {
            this.objectMainBitmapClipIsLoaded(this.objectClipSource);
         }
      }
      
      protected function objectMainBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         this.updateOriginImageSize(param1);
         this.setTexturePackerObjectClipPosition(objectClip);
         if(this.buildingBar)
         {
            refreshBounds();
            this.buildingBar.updatePosition();
         }
         objectContainer.removeItem(this.previewClip);
         if(!this._isVisualDestroyed)
         {
            objectBitmapClipIsLoaded(param1);
         }
      }
      
      public function updateOriginImageSize(param1:IExternalClipSource) : void
      {
         var _loc2_:AssetComponent = worldObjectVO.getComponent(AssetComponent.TYPE) as AssetComponent;
         _loc2_.originImageSizeW = (param1 as ExternalTexturePackerClipSource).sourceSizeW;
         _loc2_.originImageSizeH = (param1 as ExternalTexturePackerClipSource).sourceSizeH;
      }
      
      override protected function addAdditionalClips() : void
      {
         var _loc1_:String = this.mainAssetClipAssetFileUr;
         var _loc2_:BuildingStringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as BuildingStringComponent;
         if(getObjectClipClassName.indexOf("Preview") == -1)
         {
            this.addAdditionalClip(this.tubeBackLayer,"tubeBackLayer",_loc1_,_loc2_.getTexturePackerTubeBackClipClassName,Constants_Basic.FRAME_RATE,false,1,true);
            this.addAdditionalClip(this.tubeFrontLayer,"tubeFrontLayer",_loc1_,_loc2_.getTexturePackerTubeFrontClipClassName,Constants_Basic.FRAME_RATE,false,1,true);
            this.loadBuildingConnectionTubes();
         }
      }
      
      protected function loadBuildingConnectionTubes() : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc1_:String = "";
         if(GalaxyModel.stationData.stationType == BaseType.PVE)
         {
            _loc1_ = this.PVE_SUFFIX;
         }
         _loc2_ = "Tube" + _loc1_ + "_Building_On_Building_To_Left_" + this.buildingVO.width + "To" + this.buildingVO.height + "_Tube" + _loc1_;
         _loc3_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(_loc2_);
         this.addAdditionalClip(this.tubeBackConnectionLayer,"tubeBackConnectionLayer",_loc3_,_loc2_,24,false,1,true);
         _loc2_ = "Tube" + _loc1_ + "_Building_On_Building_To_Right_" + this.buildingVO.width + "To" + this.buildingVO.height + "_Tube" + _loc1_;
         _loc3_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(_loc2_);
         this.addAdditionalClip(this.tubeFrontConnectionLayer,"tubeFrontConnectionLayer",_loc3_,_loc2_,24,false,1,true);
      }
      
      override protected function addAdditionalClip(param1:Sprite, param2:String, param3:String, param4:String, param5:int = 24, param6:Boolean = true, param7:Number = 1, param8:Boolean = false) : void
      {
         var _loc9_:IGoodgameClip = null;
         var _loc10_:IExternalClipSource = null;
         if(additionalClips[param4] == null)
         {
            _loc10_ = GoodgameBitmapEngine.clipFactory.getExternalClipSource(param4,param3,null,ExternalTexturePackerClipSource,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
            if(!_loc10_.isLoaded)
            {
               _loc10_.clipLoadedAndConverted.addOnce(additionalClipLoaded);
            }
            else
            {
               additionalClipLoaded(_loc10_);
            }
            _loc9_ = new GoodgameBitmapClipExternal(_loc10_,param5,param6);
            _loc9_.isInteractive = false;
            _loc9_.mouseEnabled = false;
            this.setTexturePackerObjectClipPosition(_loc9_);
            param1.name = param2;
            param1.addChild(_loc9_.asDisplayObject());
            additionalClips[param4] = _loc9_;
         }
      }
      
      public function showFinishFrameWork() : void
      {
         (this.state as ABuildingState).showFinishFrameWork();
      }
      
      public function onVisualDestroyed() : void
      {
      }
      
      protected function removeAdditionalClipByClassName(param1:String, param2:String) : void
      {
         var _loc4_:IGoodgameClip = null;
         var _loc5_:int = 0;
         var _loc3_:DisplayObjectContainer = disp.getChildByName(param1) as DisplayObjectContainer;
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.numChildren)
            {
               _loc4_ = _loc3_.getChildAt(_loc5_) as IGoodgameClip;
               _loc4_.dispose();
               _loc3_.removeChildAt(_loc5_);
               delete additionalClips[param2];
               _loc5_++;
            }
         }
      }
      
      override protected function bitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         if(Boolean(this.buildingVO) && Boolean(this.buildingVO.composite))
         {
            super.bitmapClipIsLoaded(param1);
         }
      }
      
      public function setTexturePackerObjectClipPosition(param1:IGoodgameClip) : void
      {
         var _loc2_:AssetComponent = worldObjectVO.getComponent(AssetComponent.TYPE) as AssetComponent;
         if(param1)
         {
            param1.x = -_loc2_.originImageSizeW / 2 + 40;
            param1.y = -_loc2_.originImageSizeH / 2 + world.map.grid.tileH * this.buildingVO.height / 2;
         }
      }
      
      override public function remove() : void
      {
         galaxyIsoWorld.hideMenuSignal.signal(this);
         this.removeEventListener();
         destroy();
         super.remove();
      }
      
      public function drawFocusArea() : void
      {
         this.removeHitArea();
         this._focusArea = new Sprite();
         this._focusArea = IsoGraphicHelper.getIsoRectangle(isoObjectVO.width,isoObjectVO.height,world.map.grid.tileW,this.FOCUSCOLOR);
         this._focusArea.alpha = 0.3;
         this._focusArea.x += world.map.grid.tileW;
         this._focusArea.mouseEnabled = false;
         this._focusArea.mouseChildren = false;
         backgroundLayer.addChild(this._focusArea);
         backgroundLayer.setChildIndex(this._focusArea,0);
      }
      
      public function removeHitArea() : void
      {
         if(this._focusArea)
         {
            this._focusArea.filters = [];
            backgroundLayer.removeChild(this._focusArea);
            this._focusArea = null;
         }
      }
      
      public function drawTargetArea() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         if(this._targetArea)
         {
            return;
         }
         this._targetArea = new Sprite();
         this._targetArea.mouseChildren = false;
         this._targetArea.mouseEnabled = false;
         _loc1_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("GridAssets");
         _loc2_ = "Target_" + this.buildingVO.width;
         BitmapClipLoaderHelper.loadBitmap(this._targetArea,_loc1_,_loc2_,false);
         backgroundLayer.addChild(this._targetArea);
         backgroundLayer.setChildIndex(this._targetArea,backgroundLayer.numChildren - 1);
         this.colorMatrix.fill(4172277);
         this._targetArea.filters = [this.colorMatrix.filter];
      }
      
      public function removeTargetArea() : void
      {
         if(Boolean(this._targetArea) && !this._focusArea)
         {
            backgroundLayer.removeChild(this._targetArea);
            this._targetArea.filters = [];
            this._targetArea = null;
         }
      }
      
      public function drawBattleHitArea() : void
      {
         if(this._focusArea)
         {
            return;
         }
         GTweener.removeTweens(this._focusArea);
         this._focusArea = new Sprite();
         this._focusArea = IsoGraphicHelper.getIsoRectangle(isoObjectVO.width,isoObjectVO.height,world.map.grid.tileW,this.AREABLOCKEDCOLOR);
         this._focusArea.alpha = 0;
         this._focusArea.x += world.map.grid.tileW;
         this._focusArea.mouseEnabled = false;
         this._focusArea.mouseChildren = false;
         backgroundLayer.addChild(this._focusArea);
         backgroundLayer.setChildIndex(this._focusArea,0);
         GTweener.to(this._focusArea,0.3,{"alpha":0.25});
      }
      
      public function removeBattleHitArea() : void
      {
         GTweener.removeTweens(this._focusArea);
         this.removeHitArea();
      }
      
      protected function onValueObjectChange(param1:VisualVO) : void
      {
         var _loc2_:ConnectionComponent = this.buildingVO.getComponent(ConnectionComponent.TYPE) as ConnectionComponent;
         this.tubeBackConnectionLayer.visible = false;
         this.tubeFrontConnectionLayer.visible = false;
         this.tubeFrontLayer.visible = false;
         this.tubeBackLayer.visible = false;
         if(_loc2_.isConnected)
         {
            if(_loc2_.directionLeft)
            {
               this.tubeBackLayer.visible = true;
               if(_loc2_.connectedDirectly)
               {
                  this.tubeBackConnectionLayer.visible = true;
               }
            }
            else
            {
               this.tubeFrontLayer.visible = true;
               if(_loc2_.connectedDirectly)
               {
                  this.tubeFrontConnectionLayer.visible = true;
               }
            }
         }
         _draggedAtLeastOneTile = false;
         changeIsoPos(isoGridPos);
         world.map.updateCollisionMap();
      }
      
      protected function onBuildProgressChanged(param1:AComponent) : void
      {
         this.state.update(param1);
      }
      
      protected function onBuildStateChanged(param1:int) : void
      {
         if(!GalaxyModel.battleData.inBattle && this.state != BattleState)
         {
            this.setState(param1);
         }
      }
      
      protected function onStartAnimation() : void
      {
         if(objectClip && GalaxyModel.gfxData.animationActive && animationActive)
         {
            objectClip.gotoAndPlay(1,(objectClip as GoodgameBitmapClipExternal).endFrame,1);
         }
      }
      
      private function onChangeHitPoints(param1:HealthComponent) : void
      {
         this.state.update(param1);
      }
      
      override protected function onBattleHPChange(param1:BattleActionComponent) : void
      {
         var _loc2_:String = GalaxyModel.battleData.isPlayerAttacker ? Constants_Basic.STYLE_DARK : Constants_Basic.STYLE_RED;
         var _loc3_:HealthComponent = this.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         this.drawHitpoints(_loc3_.battleHPValues(param1.changedHP),_loc2_);
         _loc3_.updateHitpoints = param1.changedHP;
         if(_loc3_.isDeadByHitPoints)
         {
            addExplosionEffect();
         }
         else
         {
            displayHitAni(param1);
         }
      }
      
      public function forceDisplayDestroyed() : void
      {
         var _loc1_:HealthComponent = this.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(!_loc1_.isDeadByHitPoints)
         {
            this.removeBuildingBar();
            (this.state as BattleState).loadDebris();
            addExplosionEffect();
         }
      }
      
      public function drawHitpoints(param1:Array, param2:String) : void
      {
         (this.state as BattleState).drawHitpoints(param1,param2);
      }
      
      override protected function onMouseUpRun(param1:MouseEvent) : void
      {
         if(!GalaxyModel.stationData.isUserStation)
         {
            return;
         }
         this.showRingMenu();
         GalaxyLayoutManager.getInstance().showBuildingInfo.signal(this.buildingVO);
      }
      
      override protected function onMouseUpDeko(param1:MouseEvent) : void
      {
         if(!_draggedAtLeastOneTile)
         {
            this.showRingMenu();
         }
      }
      
      override protected function onMouseDownDeko(param1:MouseEvent) : void
      {
         super.onMouseDownDeko(param1);
         if(this._targetArea)
         {
            this.drawTargetArea();
         }
         GalaxyLayoutManager.getInstance().showBuildingInfo.signal(this.buildingVO);
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         refreshBounds();
         galaxyIsoWorld.infoToolTipSignal.signal([false,this]);
         super.onMouseDown(param1);
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
         if(world.mouse.isWorldDragging)
         {
            return;
         }
         if(!isSelected && !world.mouse.iDragObject)
         {
            galaxyIsoWorld.infoToolTipSignal.signal([true,this]);
            if(!this.state is BattleState)
            {
               this.drawTargetArea();
            }
         }
         super.onRollOver(param1);
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         galaxyIsoWorld.infoToolTipSignal.signal([false,this]);
         this.removeTargetArea();
         super.onRollOut(param1);
      }
      
      override public function dragMove(param1:Point) : void
      {
         if(!_dragOffset)
         {
            _dragOffset = new Point(0,0);
         }
         var _loc2_:Rectangle = new Rectangle(0,0,isoObjectVO.getRotatedWidth(),isoObjectVO.getRotatedHeight());
         var _loc3_:Point = world.map.grid.getNextPosOnMap(param1,_loc2_,_dragOffset);
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         this.drawTargetArea();
         if(!oldIsoPos.equals(_loc3_))
         {
            if(!_draggedAtLeastOneTile)
            {
               this.onDraggedFirstTile();
               world.bringObjectToFront(this,world.objectCollection.getObjectsByGroup(group));
               alpha = 0.7;
               _draggedAtLeastOneTile = true;
               (world as IsoWorld).isoObjectStartDragSignal.signal(this);
            }
         }
         if(world.map.collisionMap.isAreaFreeOnBuildingground(_loc2_))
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
               this.isoObjectPositionChangedSignal.signal(this);
               dragMoveAction();
               _loc2_.x = isoGridPos.x;
               _loc2_.y = isoGridPos.y;
               this.setDragGlow(_loc2_);
            }
         }
         else
         {
            this.setDragGlow(_loc2_);
         }
      }
      
      override protected function onDraggedFirstTile() : void
      {
         this.hideRingMenu();
      }
      
      protected function setDragGlow(param1:Rectangle) : void
      {
         galaxyIsoWorld.isoObjectDragUpdateSignal.signal(this);
         if(!this._focusArea)
         {
            this.drawFocusArea();
            return;
         }
         if(world.map.collisionMap.isAreaFree(param1))
         {
            if(GalaxyModel.tutorialData.active && wodId == GalaxyModel.tutorialData.currentStep.toCreateElementWodId)
            {
               if(!GalaxyModel.tutorialData.currentStep.validateUserAction({
                  "X":param1.x,
                  "Y":param1.y
               }))
               {
                  this.colorMatrix.fill(this.AREABLOCKEDCOLOR);
                  this._focusArea.alpha = 0.5;
               }
               else
               {
                  this.colorMatrix.fill(this.AREAFREECOLOR);
                  this._focusArea.alpha = 0.3;
               }
            }
            else
            {
               this.colorMatrix.fill(this.AREAFREECOLOR);
               this._focusArea.alpha = 0.3;
            }
         }
         else
         {
            this.colorMatrix.fill(this.AREABLOCKEDCOLOR);
            this._focusArea.alpha = 0.5;
         }
         this._focusArea.filters = [this.colorMatrix.filter];
         this._targetArea.filters = [this.colorMatrix.filter];
      }
      
      override protected function stopDragAction() : void
      {
         if(backgroundLayer)
         {
            backgroundLayer.filters = [];
         }
         this.removeTargetArea();
         alpha = 1;
         if(world)
         {
            (world as IsoWorld).isoZSortObjectSignal.signal(this);
         }
      }
      
      public function setState(param1:int) : void
      {
         if(DictionaryUtil.containsKey(this.stateDict,param1))
         {
            this._state = new this.stateDict[param1](this);
            this._state.init();
            return;
         }
         throw new Error("STATE UNKNOWN " + param1);
      }
      
      protected function showRingMenu() : void
      {
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_BUILD_ENERGY_BUILDING)
         {
            return;
         }
         this.hasRingMenu = true;
         galaxyIsoWorld.showMenuSignal.signal(this);
         this.removeBuildingBar();
      }
      
      public function hideRingMenu() : void
      {
         galaxyIsoWorld.hideMenuSignal.signal(this);
         this.hasRingMenu = false;
         this.state.update(this.build);
      }
      
      public function removeBuildingBar() : void
      {
         if(this.buildingBar)
         {
            this.buildingBar.remove();
            this.buildingBar = null;
         }
         staticIconLayer.clear();
      }
      
      protected function addInfoIcon(param1:Class) : void
      {
         if(!this.hasRingMenu && GalaxyModel.stationData.isUserStation)
         {
            staticIconLayer.replaceIcon(param1);
         }
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(Boolean(this.buildingBar) && !this.hasRingMenu)
         {
            if(disp && disp.height == 0 && disp.width == 0)
            {
               this.buildingBar.hide();
            }
         }
         super.executeUpdate(param1);
      }
      
      public function setAssetColor(param1:ColorMatrix, param2:Number) : void
      {
         if(objectContainer.asDisplayObject())
         {
            objectContainer.asDisplayObject().alpha = param2;
            objectContainer.asDisplayObject().filters = [param1.filter];
         }
      }
      
      public function addStaticItemByType(param1:String, param2:IVisualProperties = null) : void
      {
      }
      
      public function removeStaticItemByType(param1:String) : void
      {
      }
      
      public function set transparency(param1:Boolean) : void
      {
         if(param1)
         {
            disp.alpha = 0.5;
         }
         else
         {
            disp.alpha = 1;
         }
         this._isTransparent = param1;
      }
      
      override public function get visualObjectMiddlePoint() : Point
      {
         return world.map.grid.gridPosToPixelPos(new Point(x + this.buildingVO.width / 2,y + this.buildingVO.height / 2));
      }
      
      public function get uiPos() : Point
      {
         return new Point(disp.x,disp.y);
      }
      
      protected function get autoPlay() : Boolean
      {
         return GalaxyModel.gfxData.animationActive && wasOnMap && !interactiveAnimation.isScriptAnimated;
      }
      
      protected function get mainAssetClipClassName() : String
      {
         var _loc1_:StringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         return _loc1_.getTexturePackerObjectClipClassName;
      }
      
      protected function get mainAssetClipAssetFileUr() : String
      {
         var _loc1_:StringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         return _loc1_.texturePackerAssetFileURL;
      }
      
      protected function get previewAssetClipClassName() : String
      {
         var _loc1_:StringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         return _loc1_.getTexturePackerPreviewObjectClipClassName;
      }
      
      protected function get previewAssetClipAssetFileUr() : String
      {
         var _loc1_:StringComponent = worldObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         return _loc1_.texturePackerPreviewAssetFileURL;
      }
      
      public function get isTransparent() : Boolean
      {
         return this._isTransparent;
      }
      
      public function get uiDisp() : DisplayObject
      {
         return disp;
      }
      
      public function get hasRingMenu() : Boolean
      {
         return this._hasRingMenu;
      }
      
      public function set hasRingMenu(param1:Boolean) : void
      {
         this._hasRingMenu = param1;
         galaxyIsoWorld.zSortWorld();
         this.state.update(this.build);
         if(this.buildingBar)
         {
            this.buildingBar.show();
         }
      }
      
      public function get buildingVO() : GalaxyWorldObjectVO
      {
         return vo as GalaxyWorldObjectVO;
      }
      
      public function get build() : BuildComponent
      {
         return this.buildingVO.getComponent(BuildComponent.TYPE) as BuildComponent;
      }
      
      public function get state() : IBuildingState
      {
         return this._state;
      }
      
      public function set state(param1:IBuildingState) : void
      {
         this._state = param1;
      }
      
      public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.TYPE_BASIC;
      }
      
      public function set isVisualDestroyed(param1:Boolean) : void
      {
         this._isVisualDestroyed = param1;
      }
   }
}

