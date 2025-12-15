package com.goodgamestudios.textfield.textfield.signals
{
   import org.osflash.signals.Signal;
   
   public class GGSTextFieldSignal extends Signal
   {
      
      protected var mappedEventType:String;
      
      public var removed:Function;
      
      public var added:Function;
      
      public function GGSTextFieldSignal()
      {
         super();
      }
      
      override public function remove(param1:Function) : Function
      {
         this.removed.apply(null,[this.mappedEventType]);
         return super.remove(param1);
      }
      
      override public function add(param1:Function) : Function
      {
         this.added.apply(null,[this.mappedEventType]);
         return super.add(param1);
      }
   }
}

