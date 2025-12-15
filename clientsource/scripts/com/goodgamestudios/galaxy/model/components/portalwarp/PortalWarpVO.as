package com.goodgamestudios.galaxy.model.components.portalwarp
{
   import flash.utils.getTimer;
   
   public class PortalWarpVO
   {
      
      public var id:int;
      
      private var endProgress:Number = 1800;
      
      private var _progressInSeconds:Number;
      
      private var _restInSeconds:Number;
      
      private var startProgress:Number;
      
      private var restProgress:Number;
      
      private var startTime:Number;
      
      public function PortalWarpVO()
      {
         super();
      }
      
      public function get restInSeconds() : Number
      {
         return this._restInSeconds;
      }
      
      public function updateProgress(param1:Number) : void
      {
         this._progressInSeconds = (param1 - this.startTime) / 1000 + this.startProgress;
         if(this._progressInSeconds >= this.endProgress)
         {
            this._progressInSeconds = this.endProgress;
         }
         this._restInSeconds = this.restProgress - (param1 - this.startTime) / 1000;
         if(this._restInSeconds <= 0)
         {
            this._restInSeconds = 0;
         }
      }
      
      public function setProgress(param1:Number, param2:Number) : void
      {
         this.startTime = getTimer();
         this.startProgress = param1;
         this.restProgress = param2;
         this.endProgress = param1 + param2;
         this._progressInSeconds = this.startProgress;
      }
      
      public function get progress() : Number
      {
         return this._progressInSeconds / this.endProgress;
      }
      
      public function get isLoaded() : Boolean
      {
         return this._progressInSeconds >= this.endProgress;
      }
   }
}

