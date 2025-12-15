package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.getTimer;
   
   public class InteractiveAnimationComponent extends AComponent
   {
      
      public static const TYPE:String = "INTERACTIVEANIMATION";
      
      private var _isInteractive:Boolean;
      
      private var _frameRate:int;
      
      private var _scriptAnimationDelay:int;
      
      private var _remainingScriptAnimation:Number;
      
      private var _frameworkOffset:int;
      
      public var startAnimationSignal:NoneValueSignal = new NoneValueSignal();
      
      public function InteractiveAnimationComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get frameworkOffset() : int
      {
         return this._frameworkOffset;
      }
      
      public function set frameworkOffset(param1:int) : void
      {
         this._frameworkOffset = param1;
      }
      
      public function get isInteractive() : Boolean
      {
         return this._isInteractive;
      }
      
      public function set isInteractive(param1:Boolean) : void
      {
         this._isInteractive = param1;
      }
      
      public function get frameRate() : int
      {
         return this._frameRate;
      }
      
      public function set frameRate(param1:int) : void
      {
         this._frameRate = param1;
      }
      
      public function get isScriptAnimated() : Boolean
      {
         return this._scriptAnimationDelay > 0;
      }
      
      public function set scriptAnimationDelayInMS(param1:int) : void
      {
         this._scriptAnimationDelay = param1;
         this.setRemainingScriptAnimation(this._scriptAnimationDelay);
      }
      
      private function setRemainingScriptAnimation(param1:int) : void
      {
         this._remainingScriptAnimation = param1 + getTimer();
      }
      
      override public function update(param1:int) : void
      {
         if(this.isScriptAnimated && param1 >= this._remainingScriptAnimation)
         {
            this.startAnimationSignal.signal();
            this.setRemainingScriptAnimation(this._scriptAnimationDelay);
         }
      }
   }
}

