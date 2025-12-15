package com.goodgamestudios.rendering
{
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class AnimationManager
   {
      
      private var clips:Dictionary = new Dictionary(true);
      
      private var stageReference:Stage;
      
      private var lastFrameTime:int;
      
      private var isPlaying:Boolean;
      
      private var preTime:int;
      
      private var _pause:Boolean = false;
      
      public function AnimationManager(param1:Stage)
      {
         super();
         this.stageReference = param1;
      }
      
      public function dispose() : void
      {
         this.clips = new Dictionary(true);
         this.stageReference.removeEventListener(Event.ENTER_FRAME,this.handleEnterFrame);
         this.stageReference = null;
      }
      
      public function register(param1:IGoodgameClip) : void
      {
         if(!this.isPlaying)
         {
            this.stageReference.addEventListener(Event.ENTER_FRAME,this.handleEnterFrame);
            this.preTime = getTimer();
            this.isPlaying = true;
         }
         this.clips[param1] = param1;
      }
      
      public function unregister(param1:IGoodgameClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:IGoodgameClip = null;
         if(this.clips[param1])
         {
            delete this.clips[param1];
            _loc2_ = 0;
            for each(_loc3_ in this.clips)
            {
               _loc2_++;
            }
            if(_loc2_ <= 0 && this.isPlaying)
            {
               this.stageReference.removeEventListener(Event.ENTER_FRAME,this.handleEnterFrame);
               this.isPlaying = false;
            }
         }
      }
      
      public function set pause(param1:Boolean) : void
      {
         this._pause = param1;
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         var _loc2_:IGoodgameClip = null;
         this.lastFrameTime = getTimer() - this.preTime;
         for each(_loc2_ in this.clips)
         {
            if(!this._pause || this._pause && _loc2_.playOnPause)
            {
               _loc2_.updateFrame(this.lastFrameTime);
            }
         }
         this.preTime = getTimer();
      }
   }
}

