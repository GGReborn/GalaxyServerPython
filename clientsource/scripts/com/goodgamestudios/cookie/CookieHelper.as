package com.goodgamestudios.cookie
{
   import flash.events.NetStatusEvent;
   import flash.net.SharedObject;
   import flash.net.SharedObjectFlushStatus;
   
   public class CookieHelper
   {
      
      public function CookieHelper()
      {
         super();
      }
      
      public static function copyCookie(param1:SharedObject, param2:SharedObject) : void
      {
         var _loc3_:String = null;
         if(Boolean(param1) && Boolean(param2))
         {
            for(_loc3_ in param1.data)
            {
               param2.data[_loc3_] = param1.data[_loc3_];
            }
            CookieHelper.checkAndSaveStatus(param2);
         }
      }
      
      public static function isCookieEmpty(param1:SharedObject) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.data;
         for(_loc2_ in _loc4_)
         {
            return false;
         }
         return true;
      }
      
      public static function checkAndSaveStatus(param1:SharedObject) : void
      {
         var flushStatus:Object = null;
         var cookie:SharedObject = param1;
         try
         {
            flushStatus = cookie.flush();
         }
         catch(e:Error)
         {
         }
         if(flushStatus && flushStatus == SharedObjectFlushStatus.PENDING && !cookie.hasEventListener(NetStatusEvent.NET_STATUS))
         {
            cookie.addEventListener(NetStatusEvent.NET_STATUS,handleStatusChange);
         }
         else
         {
            cookie.close();
         }
      }
      
      private static function handleStatusChange(param1:NetStatusEvent) : void
      {
         var _loc2_:SharedObject = param1.currentTarget as SharedObject;
         switch(param1.info.code)
         {
            case "SharedObject.Flush.Failed":
               break;
            case "SharedObject.Flush.Success":
               _loc2_.removeEventListener(NetStatusEvent.NET_STATUS,handleStatusChange);
               _loc2_.close();
         }
      }
   }
}

