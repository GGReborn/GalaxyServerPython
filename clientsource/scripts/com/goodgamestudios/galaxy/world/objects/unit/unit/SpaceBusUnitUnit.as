package com.goodgamestudios.galaxy.world.objects.unit.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.tubesystem.GalaxyTubeSystem;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Sine;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.getTimer;
   
   public class SpaceBusUnitUnit extends BasicUnit
   {
      
      private var startTime:Number;
      
      private var started:Boolean = false;
      
      private const RIGHT_DIRECTION_RADIAN:Number = 0;
      
      private const LEFT_DIRECTION_RADIAN:Number = 1.5707963267948966;
      
      public function SpaceBusUnitUnit()
      {
         super();
      }
      
      override protected function loadObjectClip() : void
      {
         super.loadObjectClip();
         this.createStartTime();
      }
      
      override public function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         super.objectBitmapClipIsLoaded(param1);
         disp.mouseChildren = disp.mouseEnabled = false;
         Sprite(objectContainer).x = world.map.grid.tileW;
         this.findSpawnObject();
      }
      
      private function createStartTime() : void
      {
         this.startTime = getTimer() + MathBase.random(2,5) * Constants_Time.SEC2MILLISEC;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(param1 >= this.startTime)
         {
            if(!this.started)
            {
               this.doStart();
            }
            this.started = true;
         }
         super.executeUpdate(param1);
      }
      
      private function doStart() : void
      {
         this.findSpawnObject();
         GTweener.removeTweens(objectClip.asDisplayObject());
         GTweener.to(objectClip.asDisplayObject(),1,{"y":-20},{"onComplete":this.onStartComplete});
      }
      
      private function onStartComplete(param1:GTween) : void
      {
         move();
         var _loc2_:GTween = GTweener.getTweens(disp)[0];
         _loc2_.ease = Sine.easeInOut;
      }
      
      override protected function doZsortAtMoveEnd(param1:GTween) : void
      {
         super.doZsortAtMoveEnd(param1);
         this.doLanding(param1);
      }
      
      private function doLanding(param1:GTween) : void
      {
         this.findTargetObject();
         GTweener.removeTweens(objectClip.asDisplayObject());
         GTweener.to(objectClip.asDisplayObject(),1,{"y":0},{"onComplete":this.onLandingComplete});
      }
      
      private function findSpawnObject() : BasicTube
      {
         var _loc3_:BasicTube = null;
         var _loc1_:Point = new Point(movementComponent.x,movementComponent.y);
         var _loc2_:IsoObject = world.objectCollection.getIsoObjectByPoint(_loc1_);
         if(_loc2_)
         {
            _loc3_ = _loc2_ as BasicTube;
            if(Boolean(_loc3_) && _loc3_.basicTubeVO.isBusStation)
            {
               if(_loc3_.basicTubeVO.tubeClipClassName == GalaxyTubeSystem.TUBE_STOP_TO_RIGHT_SIZE_1_TUBE)
               {
                  rotate(this.RIGHT_DIRECTION_RADIAN);
               }
               else
               {
                  rotate(this.LEFT_DIRECTION_RADIAN);
               }
               return _loc3_;
            }
         }
         return null;
      }
      
      private function findTargetObject() : BasicTube
      {
         var _loc2_:BasicTube = null;
         var _loc1_:IsoObject = world.objectCollection.getIsoObjectByPoint(movementComponent.targetPosition);
         if(_loc1_)
         {
            _loc2_ = _loc1_ as BasicTube;
            if(Boolean(_loc2_) && _loc2_.basicTubeVO.isBusStation)
            {
               if(_loc2_.basicTubeVO.tubeClipClassName == GalaxyTubeSystem.TUBE_STOP_TO_RIGHT_SIZE_1_TUBE)
               {
                  rotate(this.RIGHT_DIRECTION_RADIAN);
               }
               else
               {
                  rotate(this.LEFT_DIRECTION_RADIAN);
               }
               return _loc2_;
            }
         }
         return null;
      }
      
      private function onLandingComplete(param1:GTween) : void
      {
         var _loc3_:Point = null;
         var _loc2_:BasicTube = this.findTargetObject();
         if(_loc2_)
         {
            _loc3_ = GalaxyModel.movingData.getOtherBusStop(_loc2_.basicTubeVO.isoPos);
            if(_loc3_)
            {
               movementComponent.x = movementComponent.targetPosition.x;
               movementComponent.y = movementComponent.targetPosition.y;
               unitVO.isoPos.x = movementComponent.targetPosition.x;
               unitVO.isoPos.y = movementComponent.targetPosition.y;
               movementComponent.targetPosition = _loc3_;
               this.createStartTime();
               this.started = false;
            }
         }
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(objectClip.asDisplayObject());
         super.remove();
      }
   }
}

