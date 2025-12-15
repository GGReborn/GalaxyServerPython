package com.goodgamestudios.galaxy.world.objects.notification
{
   import com.goodgamestudios.galaxy.world.vo.notification.XPNotificationVO;
   
   public class XPNotification extends BasicNotification
   {
      
      public function XPNotification()
      {
         super();
      }
      
      override protected function createDisp() : void
      {
         var _loc1_:XPResourceNotificationAsset = new XPResourceNotificationAsset();
         _loc1_.itemContainer.addChild(new Icon_XP());
         _loc1_.txt_amount.text = this.xpNotificationVO.xp.toString();
         objectLayer.addChild(_loc1_);
         startTweenNotification();
      }
      
      override protected function get delay() : Number
      {
         return 0.7;
      }
      
      protected function get xpNotificationVO() : XPNotificationVO
      {
         return vo as XPNotificationVO;
      }
   }
}

