package com.goodgamestudios.galaxy.world.objects.weaponeffect
{
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Quintic;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.utils.getTimer;
   
   public class RailgunWeaponEffect extends BasicWeaponEffect
   {
      
      private const NUM_PULSES:int = 20;
      
      private const RAY_COLOR:uint = 16711680;
      
      private const PULSE_COLOR:uint = 16777215;
      
      private const RAY_ALPHA:Number = 0.6;
      
      private const PULSE_ALPHA:Number = 0.8;
      
      private const PULSE_TIME_OFFSET:Number = 0.4;
      
      private var _railHelper:Object = {"pos":0};
      
      private var _pulseVector:Vector.<RailPulse> = new Vector.<RailPulse>();
      
      private var _distance:Number;
      
      private var _glow:GlowFilter = new GlowFilter(this.RAY_COLOR,1,15,15,3,1);
      
      public function RailgunWeaponEffect()
      {
         super();
      }
      
      override protected function createDisp() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Point = movementComponent.targetPosition;
         _loc1_.x -= 50;
         this._distance = Point.distance(new Point(initialX,initialY),_loc1_);
         _loc2_ = weaponEffectVO.angle - 135;
         this.initPulses();
         super.visualX = initialX + 50;
         super.visualY = initialY;
         disp.rotationZ = _loc2_;
         this.startTehMightyRailgun();
      }
      
      private function startTehMightyRailgun() : void
      {
         this._railHelper.pos = 0;
         this.drawFX(null);
         GTweener.to(this._railHelper,1,{"pos":1},{
            "ease":Quintic.easeIn,
            "onComplete":this.onTweenComplete
         });
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         disp.mouseChildren = false;
         disp.cacheAsBitmap = false;
         isMutable = true;
         disp.filters = [this._glow];
         this.createDisp();
      }
      
      private function drawFX(param1:GTween) : void
      {
         var _loc4_:RailPulse = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(!disp)
         {
            return;
         }
         var _loc2_:Graphics = disp.graphics;
         _loc2_.clear();
         var _loc3_:Number = Number(this._railHelper.pos);
         _loc2_.beginFill(this.RAY_COLOR,this.RAY_ALPHA);
         if(_loc3_ < this.PULSE_TIME_OFFSET)
         {
            _loc2_.drawRect(-0.5,0,1,-(this._distance / this.PULSE_TIME_OFFSET * _loc3_));
            _loc2_.endFill();
            return;
         }
         _loc2_.drawRect(-0.5,0,1,-this._distance);
         _loc2_.endFill();
         _loc2_.beginFill(this.PULSE_COLOR,this.PULSE_ALPHA);
         for each(_loc4_ in this._pulseVector)
         {
            _loc5_ = 1 - _loc4_.timeOffset;
            _loc6_ = _loc3_ - _loc4_.timeOffset;
            _loc2_.drawCircle(0,-(this._distance * _loc6_ / _loc5_),10 - 8 * (_loc6_ / _loc5_));
         }
         _loc2_.endFill();
      }
      
      override protected function onTweenComplete(param1:GTween) : void
      {
         if(disp)
         {
            disp.filters = [];
         }
         this._pulseVector = null;
         die(getTimer());
         super.onTweenComplete(param1);
      }
      
      private function initPulses() : void
      {
         var _loc2_:RailPulse = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.NUM_PULSES)
         {
            _loc2_ = new RailPulse();
            _loc2_.pos = 0;
            _loc2_.timeOffset = this.PULSE_TIME_OFFSET / this.NUM_PULSES * _loc1_;
            this._pulseVector.push(_loc2_);
            _loc1_++;
         }
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(this._railHelper);
         super.remove();
      }
   }
}

class RailPulse
{
   
   public var timeOffset:Number;
   
   public var pos:Number;
   
   public function RailPulse()
   {
      super();
   }
}
