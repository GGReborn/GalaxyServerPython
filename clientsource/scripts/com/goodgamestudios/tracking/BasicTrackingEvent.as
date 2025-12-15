package com.goodgamestudios.tracking
{
   import flash.net.URLVariables;
   
   public class BasicTrackingEvent
   {
      
      protected var referrer:String;
      
      public function BasicTrackingEvent(param1:String)
      {
         super();
         this.referrer = param1;
      }
      
      public function getVars() : Object
      {
         return null;
      }
      
      public function getURLVariables() : URLVariables
      {
         var _loc3_:String = null;
         var _loc1_:URLVariables = new URLVariables();
         var _loc2_:Object = this.getVars();
         for(_loc3_ in _loc2_)
         {
            _loc1_[_loc3_] = _loc2_[_loc3_];
         }
         return _loc1_;
      }
   }
}

