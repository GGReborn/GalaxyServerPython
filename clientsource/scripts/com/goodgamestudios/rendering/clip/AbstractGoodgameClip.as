package com.goodgamestudios.rendering.clip
{
   import com.goodgamestudios.rendering.AnimationManager;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   
   public class AbstractGoodgameClip extends Sprite
   {
      
      public static const LOOPS_INFINITE:int = -1;
      
      protected var animationManager:AnimationManager;
      
      protected var _currentFrame:uint = 1;
      
      protected var _numFrames:uint;
      
      protected var _tagetFps:uint;
      
      protected var timePerFrame:int;
      
      protected var animationLength:int;
      
      protected var expiredAnimationTime:int;
      
      protected var _startFrame:int;
      
      protected var _endFrame:int;
      
      protected var _loops:int = -1;
      
      protected var _playedLoops:int;
      
      protected var _paused:Boolean = false;
      
      protected var _playOnPause:Boolean = false;
      
      protected var _running:Boolean;
      
      protected var _clipSizeComponent:ClipSizeComponent;
      
      public function AbstractGoodgameClip()
      {
         super();
      }
      
      public function get currentFrame() : uint
      {
         return this._currentFrame;
      }
      
      public function get numFrames() : uint
      {
         return this._numFrames;
      }
      
      public function set targetFps(param1:uint) : void
      {
         this._tagetFps = param1;
         this.timePerFrame = 1000 / this._tagetFps;
         this.animationLength = this.timePerFrame * this._numFrames;
      }
      
      protected function get startFrame() : int
      {
         return this._startFrame;
      }
      
      public function get endFrame() : int
      {
         return this._endFrame;
      }
      
      public function get playedLoops() : int
      {
         return this._playedLoops;
      }
      
      public function get paused() : Boolean
      {
         return this._paused;
      }
      
      public function togglePause() : void
      {
         this._paused = !this._paused;
      }
      
      public function get playOnPause() : Boolean
      {
         return this._playOnPause;
      }
      
      public function set playOnPause(param1:Boolean) : void
      {
         this._playOnPause = param1;
      }
      
      public function get running() : Boolean
      {
         return this._running;
      }
      
      public function get clipSizeComponent() : ClipSizeComponent
      {
         return this._clipSizeComponent;
      }
      
      public function set clipSizeComponent(param1:ClipSizeComponent) : void
      {
         this._clipSizeComponent = param1;
      }
      
      public function play() : void
      {
         if(this._tagetFps < 1)
         {
            this.jumpToFrame(1);
            return;
         }
         this._running = true;
         this._numFrames = this.endFrame - this.startFrame + 1;
         this.animationLength = this.timePerFrame * this._numFrames;
         this.animationManager.register(this as IGoodgameClip);
      }
      
      public function stop() : void
      {
         this._running = false;
         this.expiredAnimationTime = 0;
         this.animationManager.unregister(this as IGoodgameClip);
      }
      
      public function gotoAndPlay(param1:int, param2:int = -1, param3:int = -1) : void
      {
         this.stop();
         this._loops = param3;
         if(param2 == -1)
         {
            param2 = int(this.numFrames);
         }
         this.setStartAndEndFrame(param1,param2);
         if(param1 != param2)
         {
            this.play();
         }
         else
         {
            this.stop();
         }
      }
      
      public function gotoAndStop(param1:int) : void
      {
         this.stop();
         this.setStartAndEndFrame(param1,param1);
         this.jumpToFrame(param1);
      }
      
      private function setStartAndEndFrame(param1:int, param2:int) : void
      {
         this._startFrame = param1;
         this._endFrame = param2;
      }
      
      public function updateFrame(param1:int) : void
      {
         if(this._paused)
         {
            return;
         }
         this.expiredAnimationTime += param1;
         this._playedLoops = Math.floor(this.expiredAnimationTime / this.animationLength);
         var _loc2_:int = Math.max(1,Math.ceil((this.expiredAnimationTime - this.animationLength * this._playedLoops) / this.timePerFrame) + this.startFrame - 1);
         if(this._loops != LOOPS_INFINITE && this._playedLoops >= this._loops)
         {
            this.stop();
         }
         else
         {
            this.jumpToFrame(_loc2_);
         }
      }
      
      protected function jumpToFrame(param1:int) : void
      {
      }
      
      public function asDisplayObject() : DisplayObject
      {
         return this;
      }
   }
}

