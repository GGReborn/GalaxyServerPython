package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.component.AComposite;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.shared.BuffType;
   import com.goodgamestudios.message.IMessageManager;
   import com.goodgamestudios.signal.ComponentSignal;
   import flash.utils.getTimer;
   
   public class BuffComponent extends AComponent
   {
      
      public static const TYPE:String = "BUFF";
      
      private var _buffDuration:Number;
      
      private var _buffEndTime:Number;
      
      private var _buffType:int;
      
      public var buffChangeSignal:ComponentSignal = new ComponentSignal();
      
      public function BuffComponent()
      {
         super();
      }
      
      public function get buffDuration() : Number
      {
         return this._buffDuration;
      }
      
      public function set buffDuration(param1:Number) : void
      {
         this._buffDuration = param1 * Constants_Time.SEC2MILLISEC;
         this._buffEndTime = param1 * Constants_Time.SEC2MILLISEC + getTimer();
      }
      
      public function get buffType() : int
      {
         return this._buffType;
      }
      
      public function set buffType(param1:int) : void
      {
         this._buffType = param1;
      }
      
      public function get buffComplete() : Boolean
      {
         return this._buffDuration + getTimer() >= this._buffEndTime;
      }
      
      override protected function onInit() : void
      {
         var _loc1_:AComposite = null;
         var _loc2_:IMessageManager = null;
         switch(this.buffType)
         {
            case BuffType.UNDEFINED:
               break;
            case BuffType.EMP:
               _loc1_ = getRoot();
               _loc2_ = _loc1_.messageManager;
         }
      }
      
      override protected function onRemove() : void
      {
         var _loc1_:AComposite = null;
         var _loc2_:IMessageManager = null;
         switch(this.buffType)
         {
            case BuffType.UNDEFINED:
               break;
            case BuffType.EMP:
               _loc1_ = getRoot();
               _loc2_ = _loc1_.messageManager;
         }
      }
      
      override public function update(param1:int) : void
      {
         if(this._buffDuration + param1 >= this._buffEndTime)
         {
            this.buffChangeSignal.signal(this);
            parentNode.remove(this);
         }
      }
   }
}

