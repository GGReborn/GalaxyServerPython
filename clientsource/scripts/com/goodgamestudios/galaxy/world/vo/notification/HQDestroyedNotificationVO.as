package com.goodgamestudios.galaxy.world.vo.notification
{
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   
   public class HQDestroyedNotificationVO extends IsoObjectVO
   {
      
      public var isDefender:Boolean;
      
      public function HQDestroyedNotificationVO()
      {
         super();
         name = "HQDestroyed";
         group = "Notification";
         type = "";
         height = 1;
         width = 1;
      }
   }
}

