package com.goodgamestudios.galaxy.world.vo.notification
{
   public class ResourceNotificationVO extends BasicNotificationVO
   {
      
      public var resourceType:String;
      
      public var amount:int;
      
      public function ResourceNotificationVO()
      {
         super();
         name = "Resource";
      }
   }
}

