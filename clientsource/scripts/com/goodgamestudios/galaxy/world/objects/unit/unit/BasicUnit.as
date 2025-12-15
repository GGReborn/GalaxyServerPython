package com.goodgamestudios.galaxy.world.objects.unit.unit
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BattleActionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.FightComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.graphics.utils.ColorUtils;
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.DisplayObjectClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalDisplayObjectClipSource;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BasicUnit extends GalaxyInteractiveFloorObject
   {
      
      public static const UNIT_Y_POS_OFFSET:int = 0;
      
      private var hpInfo:HP_ProgressInfo_Component_Unit;
      
      private var _unitMoveCount:int = 0;
      
      private var _failedUnitMoveTrys:int = 0;
      
      private var unitGlow:GlowFilter = new GlowFilter(16777215,1,20,20,3,1);
      
      private var unitColorMatrix:ColorMatrix = new ColorMatrix();
      
      private var _glowHelper:Object;
      
      private var objectClipSource:IExternalClipSource;
      
      public function BasicUnit()
      {
         super();
         rotationSteps = 16;
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
         addObjectContainer();
         this.initLayer();
         this.addStaticIconLayer();
         this.loadObjectClip();
         this.addEventListener();
      }
      
      override protected function addStaticIconLayer() : void
      {
         staticIconLayer = new GoodgameMovieClip();
         staticIconLayer.y = world.map.grid.tileH * (worldObjectVO.height / 2);
         disp.addChild(staticIconLayer);
      }
      
      override protected function initLayer() : void
      {
         damageLayer = new Sprite();
         damageLayer.mouseChildren = false;
         damageLayer.mouseEnabled = false;
         disp.addChild(damageLayer);
      }
      
      override protected function loadObjectClip() : void
      {
         var _loc1_:String = this.getObjectClipClassName;
         var _loc2_:String = this.getObjectClipAssetFileUrl;
         this.objectClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc1_,_loc2_,null,ExternalDisplayObjectClipSource);
         objectClip = new GoodgameBitmapClipExternal(this.objectClipSource,interactiveAnimation.frameRate,false,null);
         objectClip.isInteractive = interactiveAnimation.isInteractive;
         objectContainer.addItem(objectClip);
         Sprite(objectContainer).y = world.map.grid.tileH / 4;
         if(!this.objectClipSource.isLoaded)
         {
            this.objectClipSource.clipLoadedAndConverted.addOnce(this.objectBitmapClipIsLoaded);
         }
         else
         {
            this.objectBitmapClipIsLoaded(this.objectClipSource);
         }
      }
      
      override public function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         clipLayerInfo = (param1 as DisplayObjectClipSource).layerInfo;
         this.bitmapClipIsLoaded(param1);
         disp.visible = true;
         var _loc2_:FightComponent = this.unitVO.getComponent(FightComponent.TYPE) as FightComponent;
         if(Boolean(_loc2_) && !_loc2_.alreadyPorted)
         {
            this.rotateUnitToTarget();
            this.displayPortalEffect();
         }
      }
      
      override protected function addEventListener() : void
      {
         super.addEventListener();
         var _loc1_:HealthComponent = this.unitVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc1_)
         {
            _loc1_.updateHitpointsSignal.add(this.onChangeHitPoints);
         }
      }
      
      protected function displayPortalEffect() : void
      {
         this._glowHelper = {
            "blurX":0,
            "blurY":0,
            "glowAlpha":0,
            "alpha":0,
            "strength":0,
            "colorAlpha":1
         };
         GTweener.removeTweens(this._glowHelper);
         GTweener.to(this._glowHelper,0.2,{
            "blurX":60,
            "blurY":20,
            "glowAlpha":1,
            "alpha":1,
            "strength":6,
            "colorAlpha":1
         },{
            "onComplete":this.onFadeInTwenComplete,
            "onChange":this.onWarp
         });
      }
      
      protected function onWarp(param1:GTween) : void
      {
         if(disp)
         {
            this.unitGlow.alpha = this._glowHelper.glowAlpha;
            this.unitGlow.blurX = this._glowHelper.blurX;
            this.unitGlow.blurY = this._glowHelper.blurY;
            this.unitGlow.strength = this._glowHelper.strength;
            disp.alpha = this._glowHelper.alpha;
            this.unitColorMatrix.reset();
            this.unitColorMatrix.colorize(16777215,this._glowHelper.colorAlpha);
            this.unitColorMatrix.adjustBrightness(this._glowHelper.colorAlpha * 400,this._glowHelper.colorAlpha * 400,this._glowHelper.colorAlpha * 400);
            disp.filters = [this.unitColorMatrix.filter,this.unitGlow];
         }
      }
      
      protected function onFadeInTwenComplete(param1:GTween) : void
      {
         GTweener.removeTweens(this._glowHelper);
         GTweener.to(this._glowHelper,0.5,{
            "blurX":0,
            "blurY":0,
            "glowAlpha":0,
            "alpha":1,
            "strength":2,
            "colorAlpha":0
         },{
            "onComplete":this.removeFilters,
            "onChange":this.onWarp
         });
      }
      
      private function removeFilters(param1:GTween = null) : void
      {
         if(disp)
         {
            disp.filters = [];
            disp.alpha = 1;
         }
      }
      
      override protected function get getObjectClipClassName() : String
      {
         return name + "_" + type;
      }
      
      override protected function get getObjectClipAssetFileUrl() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getObjectClipClassName);
      }
      
      override protected function bitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         if(objectClip)
         {
            objectClip.gotoAndStop(3);
         }
         worldObjectVO.wasOnMap = true;
         super.bitmapClipIsLoaded(param1);
      }
      
      public function move() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc1_:SpeedComponent = this.unitVO.getComponent(SpeedComponent.TYPE) as SpeedComponent;
         if(this.movementComponent == null || this.movementComponent.targetPosition == null)
         {
            ++this._failedUnitMoveTrys;
         }
         else
         {
            ++this._unitMoveCount;
            _loc2_ = this.distanceBetweenObjects(new Point(this.movementComponent.x,this.movementComponent.y),this.movementComponent.targetPosition);
            _loc3_ = _loc2_ / (_loc1_.speed * GalaxyModel.battleData.unitsSpeedBoost / Constants_Basic.TILE_TO_COMBAT_SIZE);
            _loc4_ = world.map.grid.gridPosToPixelPos(new Point(this.movementComponent.x,this.movementComponent.y));
            _loc5_ = world.map.grid.gridPosToPixelPos(this.movementComponent.targetPosition);
            this.rotateUnitToTarget();
            if(_loc4_.x != _loc5_.x || _loc4_.y != _loc5_.y - UNIT_Y_POS_OFFSET)
            {
               GTweener.removeTweens(disp);
               GTweener.to(disp,_loc3_,{
                  "x":int(_loc5_.x),
                  "y":int(_loc5_.y - UNIT_Y_POS_OFFSET)
               },{"onComplete":this.doZsortAtMoveEnd});
               galaxyIsoWorld.zSortWorld(this.unitVO.group);
            }
         }
      }
      
      public function resume(param1:Point) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Point = null;
         var _loc2_:SpeedComponent = this.unitVO.getComponent(SpeedComponent.TYPE) as SpeedComponent;
         if(!this.movementComponent.targetPosition)
         {
            ++this._failedUnitMoveTrys;
         }
         else
         {
            ++this._unitMoveCount;
            _loc3_ = this.distanceBetweenObjects(param1,this.movementComponent.targetPosition);
            if(_loc3_ == 0)
            {
               _loc3_ = 1;
            }
            _loc4_ = _loc3_ / (_loc2_.speed * GalaxyModel.battleData.unitsSpeedBoost / Constants_Basic.TILE_TO_COMBAT_SIZE);
            _loc5_ = world.map.grid.gridPosToPixelPos(this.movementComponent.targetPosition);
            this.rotateUnitToTarget();
            if(param1.x != _loc5_.x || param1.y != _loc5_.y - UNIT_Y_POS_OFFSET)
            {
               GTweener.removeTweens(disp);
               GTweener.to(disp,_loc4_,{
                  "x":int(_loc5_.x),
                  "y":int(_loc5_.y - UNIT_Y_POS_OFFSET)
               },{"onComplete":this.doZsortAtMoveEnd});
               galaxyIsoWorld.zSortWorld(this.unitVO.group);
            }
         }
      }
      
      public function stop() : void
      {
         GTweener.removeTweens(disp);
      }
      
      protected function rotateUnitToTarget() : void
      {
         var _loc1_:Number = NaN;
         if(Boolean(this.movementComponent) && Boolean(this.movementComponent.targetPosition))
         {
            _loc1_ = objectRadian(this.movementComponent.targetPosition.x,this.movementComponent.x,this.movementComponent.targetPosition.y,this.movementComponent.y);
            rotate(_loc1_);
         }
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         super.executeUpdate(param1);
         if(GTweener.getTweens(disp) != null)
         {
            this.updateVO();
         }
      }
      
      protected function updateVO() : void
      {
         var _loc1_:Point = world.map.grid.pixelPosToGridPos(new Point(disp.x,disp.y));
         this.unitVO.x = _loc1_.x;
         this.unitVO.y = _loc1_.y;
      }
      
      protected function doZsortAtMoveEnd(param1:GTween) : void
      {
         if(disp)
         {
            galaxyIsoWorld.zSortWorld(this.unitVO.group);
         }
      }
      
      private function distanceBetweenObjects(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = NaN;
         return MathBase.distance(param1.x,param2.x,param1.y,param2.y);
      }
      
      override protected function removeEventListener() : void
      {
         var _loc1_:HealthComponent = null;
         super.removeEventListener();
         if(this.objectClipSource)
         {
            this.objectClipSource.clipLoadedAndConverted.remove(this.objectBitmapClipIsLoaded);
         }
         if(this.unitVO.composite)
         {
            _loc1_ = this.unitVO.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(_loc1_)
            {
               _loc1_.updateHitpointsSignal.remove(this.onChangeHitPoints);
            }
         }
      }
      
      public function onChangeHitPoints(param1:HealthComponent) : void
      {
         var _loc3_:Rectangle = null;
         if(this.hpInfo == null)
         {
            this.hpInfo = new HP_ProgressInfo_Component_Unit();
            _loc3_ = uiBounds;
            this.hpInfo.x = 0;
            this.hpInfo.y = _loc3_.y - 5;
            staticIconLayer.addChild(this.hpInfo);
         }
         this.hpInfo.barMc.scaleX = param1.hitpointsInPercent;
         var _loc2_:ColorMatrix = new ColorMatrix();
         if(param1.hitpointsInPercent > Constants_Basic.NORMAL_HP_MIN)
         {
            _loc2_.colorize(ColorUtils.toColor(Constants_Basic.NORMAL_HP_COLOR),1);
         }
         else if(param1.hitpointsInPercent > Constants_Basic.MID_HP_MIN)
         {
            _loc2_.colorize(ColorUtils.toColor(Constants_Basic.MID_HP_COLOR),1);
         }
         else
         {
            _loc2_.colorize(ColorUtils.toColor(Constants_Basic.LOW_HP_COLOR),1);
         }
         this.hpInfo.barMc.filters = [_loc2_.filter];
         if(param1.isDeadByHitPoints)
         {
            if(this.hpInfo)
            {
               staticIconLayer.removeChild(this.hpInfo);
               this.hpInfo = null;
            }
            GTweener.removeTweens(disp);
            GTweener.removeTweens(this._glowHelper);
            BasicController.getInstance().soundController.playSoundEffectByName("SoundEffect_Explosion_Unit");
            if(objectClip)
            {
               (objectClip as DisplayObject).visible = false;
            }
         }
      }
      
      override protected function onBattleHPChange(param1:BattleActionComponent) : void
      {
         var _loc2_:String = GalaxyModel.battleData.isPlayerAttacker ? Constants_Basic.STYLE_RED : Constants_Basic.STYLE_DARK;
         var _loc3_:HealthComponent = this.unitVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         this.drawHitpoints(_loc3_.battleHPValues(param1.changedHP),_loc2_);
         _loc3_.updateHitpoints = param1.changedHP;
         GalaxyModel.battleData.changeUnitsHPSignal.signal(this.unitVO);
         if(_loc3_.isDeadByHitPoints)
         {
            addExplosionEffect();
            GalaxyModel.constructedUnitsData.removeUnitByUnitDeath(wodId);
         }
         else
         {
            displayHitAni(param1);
         }
      }
      
      public function drawHitpoints(param1:Array, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         switch(param2)
         {
            case Constants_Basic.STYLE_RED:
               _loc3_ = new HPNotificationAssetRed();
               break;
            case Constants_Basic.STYLE_DARK:
               _loc3_ = new HPNotificationAssetDark();
         }
         _loc3_.y = -30;
         damageLayer.addChild(_loc3_);
         _loc3_.txt_amount.text = param1[1];
         _loc3_.bg.width = _loc3_.txt_amount.textWidth + 15;
         this.startTweenNotification(_loc3_);
      }
      
      private function startTweenNotification(param1:MovieClip) : void
      {
         GTweener.to(param1,1.5,{
            "x":param1.x,
            "y":param1.y - 30
         },{"onComplete":this.onTweenComplete});
      }
      
      private function onTweenComplete(param1:GTween) : void
      {
         GTweener.to(param1.target,1,{"alpha":0},{"onComplete":this.onAlphaTweenComplete});
      }
      
      protected function onAlphaTweenComplete(param1:GTween) : void
      {
         damageLayer.removeChild(param1.target as MovieClip);
      }
      
      override public function drawToIsoPos() : void
      {
         visualX = world.map.grid.gridPosToPixelPos(this.movementComponent.objectPostion).x;
         visualY = world.map.grid.gridPosToPixelPos(this.movementComponent.objectPostion).y - UNIT_Y_POS_OFFSET;
      }
      
      override public function get initialX() : Number
      {
         return world.map.grid.gridPosToPixelPos(this.movementComponent.objectPostion).x;
      }
      
      override public function get initialY() : Number
      {
         return world.map.grid.gridPosToPixelPos(this.movementComponent.objectPostion).y - UNIT_Y_POS_OFFSET;
      }
      
      override public function remove() : void
      {
         this.destroy();
         GTweener.removeTweens(disp);
         GTweener.removeTweens(this._glowHelper);
         this.removeFilters();
         removeAllAdditionalClips();
         this.removeEventListener();
         super.remove();
      }
      
      override public function destroy() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < damageLayer.numChildren)
         {
            _loc2_ = damageLayer.getChildAt(_loc1_) as MovieClip;
            GTweener.removeTweens(_loc2_);
            _loc1_++;
         }
         super.destroy();
      }
      
      override public function get visualObjectMiddlePoint() : Point
      {
         return new Point(visualX,visualY + world.map.grid.tileH / 4);
      }
      
      protected function get movementComponent() : MovementComponent
      {
         return this.unitVO.getComponent(MovementComponent.TYPE) as MovementComponent;
      }
      
      public function get unitVO() : GalaxyWorldObjectVO
      {
         return vo as GalaxyWorldObjectVO;
      }
   }
}

