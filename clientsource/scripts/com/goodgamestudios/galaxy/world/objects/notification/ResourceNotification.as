package com.goodgamestudios.galaxy.world.objects.notification
{
   import com.goodgamestudios.galaxy.world.vo.notification.ResourceNotificationVO;
   
   public class ResourceNotification extends BasicNotification
   {
      
      public function ResourceNotification()
      {
         super();
      }
      
      override protected function createDisp() : void
      {
         var _loc1_:XPResourceNotificationAsset = new XPResourceNotificationAsset();
         _loc1_.txt_amount.text = this.resourceNotificationVO.amount.toString();
         objectLayer.addChild(_loc1_);
         switch(this.resourceNotificationVO.resourceType)
         {
            case "S":
               _loc1_.itemContainer.addChild(new Icon_Silicon());
               break;
            case "T":
               _loc1_.itemContainer.addChild(new Icon_Titan());
               break;
            case "E":
               _loc1_.itemContainer.addChild(new Icon_Energy());
         }
         objectLayer.addChild(_loc1_);
         startTweenNotification();
      }
      
      override protected function get delay() : Number
      {
         return 0.5;
      }
      
      protected function get resourceNotificationVO() : ResourceNotificationVO
      {
         return vo as ResourceNotificationVO;
      }
   }
}

