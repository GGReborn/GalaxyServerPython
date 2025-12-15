package com.goodgamestudios.galaxy.view
{
   import com.adobe.utils.DictionaryUtil;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   
   public class GalaxyNotificationManager
   {
      
      public static const PORTAL_USED_NOTIFY:String = "PORTAL_USED_NOTIFY";
      
      public static const ASSEMBLE_UNITS_NOTIFY:String = "ASSEMBLE_UNITS_NOTIFY";
      
      private var layer:Sprite;
      
      private var notifications:Dictionary;
      
      private var notifyDistance:int;
      
      public function GalaxyNotificationManager(param1:Sprite)
      {
         super();
         this.layer = param1;
         param1.mouseChildren = false;
         param1.mouseEnabled = false;
         this.dispose();
      }
      
      public function addDebugNotification(param1:String, param2:String) : void
      {
         var _loc3_:NotificationItem = new NotificationItem();
         this.notifyDistance = _loc3_.height + 1;
         this.textFieldManager.setText(_loc3_.txt_copy,param1);
         this.notifications[param2] = _loc3_;
         this.layer.addChild(_loc3_);
         _loc3_.name = param2;
         _loc3_.x = this.centerPosX;
         _loc3_.y = this.centerPosY;
         this.displayNotification(_loc3_);
      }
      
      public function addPortalUsedNotification() : void
      {
         var _loc1_:PortalUsedNotification = new PortalUsedNotification();
         this.textFieldManager.saveAndSetText(_loc1_.animation.textField.txt_label,Constants_XML_Ids.PORTALWARPS_COPY_USED);
         this.notifyDistance = 0;
         _loc1_.x = this.centerPosX;
         _loc1_.y = this.centerPosY;
         this.notifications[PORTAL_USED_NOTIFY] = _loc1_;
         this.layer.addChild(_loc1_);
         MovieClipHelper.watchAnimationEnd(_loc1_.animation,this.onWatchAnimationEnd);
      }
      
      private function displayNotification(param1:MovieClip) : void
      {
         GTweener.to(param1,0.5,{"alpha":1},{
            "delay":1,
            "onComplete":this.onTweenOutComplete
         });
      }
      
      private function onTweenOutComplete(param1:GTween) : void
      {
         this.removeNotifyById((param1.target as MovieClip).name);
      }
      
      private function onWatchAnimationEnd(param1:MovieClip) : void
      {
         this.removeNotifyById(PORTAL_USED_NOTIFY);
      }
      
      private function deleteNotification() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:Array = DictionaryUtil.getValues(this.notifications);
         if(_loc1_.length > 0)
         {
            _loc2_ = _loc1_[0];
            this.layer.removeChild(_loc2_);
            _loc2_ = null;
         }
         this.notifications = new Dictionary();
      }
      
      public function removeNotifyById(param1:String) : void
      {
         var _loc2_:MovieClip = this.notifications[param1];
         if(!_loc2_)
         {
            return;
         }
         GTweener.removeTweens(_loc2_);
         if(this.layer.contains(_loc2_))
         {
            this.layer.removeChild(_loc2_);
         }
         _loc2_ = null;
      }
      
      public function dispose() : void
      {
         var _loc1_:DisplayObject = null;
         while(this.layer.numChildren > 0)
         {
            _loc1_ = this.layer.getChildAt(0);
            GTweener.removeTweens(_loc1_);
            this.layer.removeChild(_loc1_);
            _loc1_ = null;
         }
         this.notifications = new Dictionary();
      }
      
      private function get centerPosX() : int
      {
         return this.layer.stage.stageWidth / 2;
      }
      
      private function get centerPosY() : int
      {
         return this.layer.stage.stageHeight / 2;
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

