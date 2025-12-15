package com.goodgamestudios.galaxy.world.objects.notification
{
   import com.goodgamestudios.galaxy.world.vo.notification.HonorNotificationVO;
   
   public class HonorNotification extends BasicNotification
   {
      
      public function HonorNotification()
      {
         super();
      }
      
      override protected function createDisp() : void
      {
         var _loc1_:HonorNotificationAsset = new HonorNotificationAsset();
         objectLayer.addChild(_loc1_);
         startTweenNotification();
      }
      
      override protected function createTweenStartposition() : void
      {
         tweenStartX = super.initialX;
         tweenStartY = super.initialY;
      }
      
      override protected function get delay() : Number
      {
         return 0.4;
      }
      
      protected function get honorNotificationVO() : HonorNotificationVO
      {
         return vo as HonorNotificationVO;
      }
   }
}

