package com.goodgamestudios.galaxy.world.objects.unit.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.tubesystem.GalaxyTubeSystem;
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.math.Random;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import fl.motion.easing.Sine;
   import flash.geom.Point;
   import flash.utils.getTimer;
   
   public class SpaceCarUnitUnit extends BasicUnit
   {
      
      private var startTime:Number;
      
      private var ported:Boolean = false;
      
      private var waitingFinished:Boolean = false;
      
      private var randomCarIndex:int;
      
      public function SpaceCarUnitUnit()
      {
         super();
         this.randomCarIndex = Random.integer(1,3);
      }
      
      override protected function loadObjectClip() : void
      {
         super.loadObjectClip();
         disp.visible = false;
         disp.cacheAsBitmap = true;
         this.createStartTime();
      }
      
      override protected function get getObjectClipClassName() : String
      {
         return super.getObjectClipClassName + "_" + this.randomCarIndex;
      }
      
      override public function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         super.objectBitmapClipIsLoaded(param1);
         disp.mouseChildren = disp.mouseEnabled = false;
         disp.visible = false;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(param1 >= this.startTime)
         {
            if(!this.ported && !this.waitingFinished)
            {
               this.doStart();
               return;
            }
            if(this.waitingFinished)
            {
               this.doFlyBack();
               return;
            }
         }
         super.executeUpdate(param1);
      }
      
      private function doStart() : void
      {
         disp.visible = true;
         this.startTime = int.MAX_VALUE;
         this.ported = true;
         displayPortalEffect();
      }
      
      override protected function onFadeInTwenComplete(param1:GTween) : void
      {
         super.onFadeInTwenComplete(param1);
         if(this.ported)
         {
            disp.alpha = 1;
            this.initUnit();
            this.onPorted();
            return;
         }
         disp.visible = false;
         this.initUnit();
      }
      
      private function onPorted() : void
      {
         rotateUnitToTarget();
         this.startTime = int.MAX_VALUE;
         move();
         var _loc1_:GTween = GTweener.getTweens(disp)[0];
         _loc1_.ease = Sine.easeOut;
      }
      
      override protected function doZsortAtMoveEnd(param1:GTween) : void
      {
         super.doZsortAtMoveEnd(param1);
         if(!this.ported && !this.waitingFinished)
         {
            this.doWaiting();
            return;
         }
         if(this.waitingFinished)
         {
            this.doFadeOut();
            return;
         }
      }
      
      private function doWaiting() : void
      {
         this.swapPositions();
         var _loc1_:Point = GalaxyModel.movingData.portPosition;
         movementComponent.targetPosition = _loc1_;
         this.createStartTime();
         this.waitingFinished = true;
      }
      
      private function swapPositions() : void
      {
         movementComponent.x = movementComponent.targetPosition.x;
         movementComponent.y = movementComponent.targetPosition.y;
         unitVO.isoPos.x = movementComponent.targetPosition.x;
         unitVO.isoPos.y = movementComponent.targetPosition.y;
      }
      
      private function doFlyBack() : void
      {
         this.startTime = int.MAX_VALUE;
         rotateUnitToTarget();
         move();
         var _loc1_:GTween = GTweener.getTweens(disp)[0];
         _loc1_.ease = Sine.easeIn;
      }
      
      private function doFadeOut() : void
      {
         this.startTime = int.MAX_VALUE;
         displayPortalEffect();
         this.swapPositions();
      }
      
      private function initUnit() : void
      {
         var _loc1_:Array = world.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         var _loc2_:BasicBuilding = _loc1_[Random.integer(0,_loc1_.length - 1)] as BasicBuilding;
         movementComponent.targetPosition = new Point();
         if(_loc2_ != null)
         {
            movementComponent.targetPosition.x = _loc2_.buildingVO.isoPos.x + Math.floor(_loc2_.buildingVO.width / 2);
            movementComponent.targetPosition.y = _loc2_.buildingVO.isoPos.y + Math.floor(_loc2_.buildingVO.width / 2);
         }
         else
         {
            movementComponent.targetPosition.x = GalaxyTubeSystem.VERTICAL_HQ_TUBE_X + GalaxyTubeSystem.HQ_WIDTH_OFFSET;
            movementComponent.targetPosition.y = GalaxyTubeSystem.VERTICAL_HQ_TUBE_X + GalaxyTubeSystem.HQ_WIDTH_OFFSET;
         }
         this.createStartTime();
         this.waitingFinished = false;
         this.ported = false;
         rotateUnitToTarget();
      }
      
      private function createStartTime() : void
      {
         this.startTime = getTimer() + MathBase.random(2,15) * Constants_Time.SEC2MILLISEC;
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(objectClip.asDisplayObject());
         super.remove();
      }
   }
}

