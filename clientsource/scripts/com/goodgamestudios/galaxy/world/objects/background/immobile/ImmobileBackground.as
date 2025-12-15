package com.goodgamestudios.galaxy.world.objects.background.immobile
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.vo.background.ImmobileBackgroundVO;
   import com.goodgamestudios.isocore.objects.backgrond.BasicBackground;
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.math.Random;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class ImmobileBackground extends BasicBackground
   {
      
      private var oldBGPosX:Number;
      
      private var oldBGPosY:Number;
      
      private var backgroundHolder:Sprite;
      
      private var asteroidHolder:Sprite;
      
      private const ISOBACKGROUNDCLASSNAME:String = "IsoBackground";
      
      private const ISOBACKGROUNDGOROXCLASSNAME:String = "IsoBackgroundGorox";
      
      private const ISOBACKGROUNDPARTSCLASSNAME:String = "IsoBackgroundParts";
      
      private const ISOBACKGROUNDPLANETCLASSNAME:String = "IsoBackgroundPlanetAsset";
      
      private const ISOBACKGROUNDGOROXPLANETCLASSNAME:String = "IsoBackgroundGoroxPlanetAsset";
      
      private const ASTEROID_PARALLAX_OFFSET:Number = 1.5;
      
      public var ASSETPOSXFACTOR:Number = 3.5;
      
      public var ASSETPOSYFACTOR:Number = 15;
      
      public var planetContainer:Sprite;
      
      public function ImmobileBackground()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
      }
      
      public function addBackground() : void
      {
         var _loc6_:String = null;
         var _loc8_:Class = null;
         var _loc9_:Sprite = null;
         var _loc10_:GoodgameDisplayObjectClipExternal = null;
         var _loc1_:int = 3760;
         var _loc2_:int = 6680;
         this.backgroundVO.pixelSizeX = _loc1_;
         this.backgroundVO.pixelSizeY = _loc2_;
         this.initVisualRep();
         if(this.backgroundHolder)
         {
            this.onMoveWorldLayer();
            return;
         }
         this.backgroundHolder = new Sprite();
         var _loc3_:Sprite = new Sprite();
         if(this.isPVEBaseType)
         {
            _loc3_.graphics.beginFill(135444,1);
         }
         else
         {
            _loc3_.graphics.beginFill(657691,1);
         }
         _loc3_.graphics.drawRect(-_loc1_ / 1.25,-_loc2_ / 2,_loc1_ * 1.5,_loc2_);
         _loc3_.graphics.endFill();
         _loc3_.mouseEnabled = true;
         this.backgroundHolder.addChild(_loc3_);
         disp.cacheAsBitmap = true;
         var _loc4_:Vector.<Class> = new Vector.<Class>();
         _loc4_.push(StarA);
         _loc4_.push(StarB);
         _loc4_.push(StarC);
         var _loc5_:int = 0;
         while(_loc5_ < 3000)
         {
            _loc8_ = _loc4_[Random.integer(0,_loc4_.length)] as Class;
            _loc9_ = new _loc8_();
            _loc9_.x = MathBase.random(-_loc1_,_loc1_);
            _loc9_.y = MathBase.random(-_loc2_,_loc2_);
            this.backgroundHolder.addChild(_loc9_);
            _loc5_++;
         }
         this.setBackgroundPosition();
         disp.addChild(this.backgroundHolder);
         _loc6_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.backgroudClassName + "Asset");
         var _loc7_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(this.backgroudClassName,_loc6_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
         this.backgroundHolder.addChild(_loc7_ as DisplayObject);
         this.loadPlanet();
         if(!this.isPVEBaseType)
         {
            this.asteroidHolder = new Sprite();
            this.asteroidHolder.x = this.backgroundVO.pixelSizeX / this.ASSETPOSXFACTOR;
            this.asteroidHolder.y = this.backgroundVO.pixelSizeY / this.ASSETPOSYFACTOR;
            disp.addChild(this.asteroidHolder);
            _loc6_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("IsoBackgroundPartsAsset");
            _loc10_ = new GoodgameDisplayObjectClipExternal(this.ISOBACKGROUNDPARTSCLASSNAME,_loc6_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
            this.asteroidHolder.addChild(_loc10_ as DisplayObject);
         }
         this.oldBGPosX = disp.x;
         this.oldBGPosY = disp.y;
         this.onLayerPosition();
         this.saveOldBackgroundPosition();
         (world as GalaxyIsoWorld).isoWorldPositionSignal.add(this.onMoveWorldLayer);
      }
      
      public function setBackgroundPosition() : void
      {
         this.backgroundHolder.x = this.backgroundVO.pixelSizeX / this.ASSETPOSXFACTOR;
         this.backgroundHolder.y = this.backgroundVO.pixelSizeY / this.ASSETPOSYFACTOR;
      }
      
      private function loadPlanet() : void
      {
         this.planetContainer = new Sprite();
         if(this.isPVEBaseType)
         {
            this.planetContainer.x = this.backgroundVO.pixelSizeX / 30;
            this.planetContainer.y = 1450;
         }
         else
         {
            this.planetContainer.x = this.backgroundVO.pixelSizeX / 2.2;
            this.planetContainer.y = -350;
         }
         disp.addChild(this.planetContainer);
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.backgroundPlanetClassName);
         var _loc2_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(this.backgroundPlanetClassName,_loc1_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
         this.planetContainer.addChild(_loc2_ as DisplayObject);
      }
      
      public function funnyMoon() : void
      {
         var _loc1_:MovieClip = this.planetContainer.getChildAt(0) as MovieClip;
         GTweener.removeTweens(_loc1_.moon);
         GTweener.to(_loc1_.moon,20,{
            "scaleX":200,
            "scaleY":200
         });
      }
      
      private function onLayerPosition() : void
      {
         var _loc1_:Number = world.worldLayer.scaleX;
         var _loc2_:int = -1445;
         var _loc3_:int = 6000;
         disp.x = _loc2_ + world.worldLayer.x / 5.8 / _loc1_;
         disp.y = _loc3_ - world.worldLayer.y / 4.5 / _loc1_;
         this.backgroundHolder.scaleX = this.backgroundHolder.scaleY = 1 + (1 - _loc1_) * 2;
         if(this.asteroidHolder)
         {
            this.asteroidHolder.scaleX = this.asteroidHolder.scaleY = _loc1_ + 0.2;
         }
      }
      
      protected function onMoveWorldLayer() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         this.onLayerPosition();
         if(Boolean(this.asteroidHolder) && disp.x != this.oldBGPosX)
         {
            _loc1_ = (this.oldBGPosX - disp.x) / this.ASTEROID_PARALLAX_OFFSET;
            this.asteroidHolder.x += _loc1_;
         }
         if(Boolean(this.asteroidHolder) && disp.y != this.oldBGPosY)
         {
            _loc2_ = (this.oldBGPosY - disp.y) / this.ASTEROID_PARALLAX_OFFSET;
            this.asteroidHolder.y += _loc2_;
         }
         this.saveOldBackgroundPosition();
      }
      
      private function saveOldBackgroundPosition() : void
      {
         this.oldBGPosX = disp.x;
         this.oldBGPosY = disp.y;
      }
      
      override public function remove() : void
      {
         (world as GalaxyIsoWorld).isoWorldPositionSignal.remove(this.onMoveWorldLayer);
         super.remove();
      }
      
      private function get isPVEBaseType() : Boolean
      {
         return GalaxyModel.stationData.stationType == BaseType.PVE;
      }
      
      private function get backgroundPlanetClassName() : String
      {
         var _loc1_:String = null;
         if(this.isPVEBaseType)
         {
            _loc1_ = this.ISOBACKGROUNDGOROXPLANETCLASSNAME;
         }
         else
         {
            _loc1_ = this.ISOBACKGROUNDPLANETCLASSNAME;
         }
         return _loc1_;
      }
      
      private function get backgroudClassName() : String
      {
         var _loc1_:String = null;
         if(this.isPVEBaseType)
         {
            _loc1_ = this.ISOBACKGROUNDGOROXCLASSNAME;
         }
         else
         {
            _loc1_ = this.ISOBACKGROUNDCLASSNAME;
         }
         return _loc1_;
      }
      
      private function get backgroundVO() : ImmobileBackgroundVO
      {
         return vo as ImmobileBackgroundVO;
      }
   }
}

import flash.display.Sprite;
import flash.filters.GlowFilter;

class StarA extends Sprite
{
   
   public function StarA()
   {
      super();
      var _loc1_:Sprite = new Sprite();
      _loc1_.graphics.beginFill(8421265,1);
      _loc1_.graphics.drawRect(0,0,1,1);
      _loc1_.graphics.endFill();
      _loc1_.filters = [new GlowFilter(16777215,1,2,2,1,3)];
      _loc1_.cacheAsBitmap = true;
      addChild(_loc1_);
   }
}

class StarB extends Sprite
{
   
   public function StarB()
   {
      super();
      var _loc1_:Sprite = new Sprite();
      _loc1_.graphics.beginFill(7567261,1);
      _loc1_.graphics.drawRect(0,0,2,1);
      _loc1_.graphics.endFill();
      _loc1_.filters = [new GlowFilter(16777215,1,2,2,1,3)];
      _loc1_.cacheAsBitmap = true;
      addChild(_loc1_);
   }
}

class StarC extends Sprite
{
   
   public function StarC()
   {
      super();
      var _loc1_:Sprite = new Sprite();
      _loc1_.graphics.beginFill(7042981,1);
      _loc1_.graphics.drawRect(0,0,2,2);
      _loc1_.graphics.endFill();
      _loc1_.filters = [new GlowFilter(16777215,1,2,2,1,3)];
      _loc1_.cacheAsBitmap = true;
      addChild(_loc1_);
   }
}
