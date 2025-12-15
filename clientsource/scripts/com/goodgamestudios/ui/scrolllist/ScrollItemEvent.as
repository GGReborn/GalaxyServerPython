package com.goodgamestudios.ui.scrolllist
{
   import flash.events.Event;
   
   public class ScrollItemEvent extends Event
   {
      
      public static const CLICK:String = "click";
      
      public static const ROLL_OVER:String = "roll_over";
      
      public static const ROLL_OUT:String = "roll_out";
      
      public static const ON_SCROLL:String = "on_scroll";
      
      public var scrollItem:ScrollItem;
      
      public var originTarget:Object;
      
      public function ScrollItemEvent(param1:String, param2:ScrollItem, param3:Object, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         this.scrollItem = param2;
         this.originTarget = param3;
      }
   }
}

