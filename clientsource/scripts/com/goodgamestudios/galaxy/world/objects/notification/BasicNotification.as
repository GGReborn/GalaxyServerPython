package com.goodgamestudios.galaxy.world.objects.notification
{
   import com.goodgamestudios.galaxy.world.vo.notification.BasicNotificationVO;
   import com.goodgamestudios.isocore.objects.FloorObject;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.utils.getTimer;
   
   public class BasicNotification extends FloorObject
   {
      
      protected var tweenStartX:Number;
      
      protected var tweenStartY:Number;
      
      public function BasicNotification()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         objectLayer = new Sprite();
         disp.addChild(objectLayer);
         disp.mouseChildren = true;
         this.createTweenStartposition();
         this.createDisp();
         disp.cacheAsBitmap = false;
         isMutable = true;
      }
      
      protected function createTweenStartposition() : void
      {
         this.tweenStartX = initialX;
         this.tweenStartY = initialY;
      }
      
      override public function set visualX(param1:Number) : void
      {
         disp.y = this.tweenStartX;
      }
      
      override public function set visualY(param1:Number) : void
      {
         disp.y = this.tweenStartY;
      }
      
      protected function createDisp() : void
      {
         var _loc1_:TextField = new TextField();
         objectLayer.addChild(_loc1_);
         this.startTweenNotification();
      }
      
      protected function startTweenNotification(param1:Number = 1) : void
      {
         this.disp.x = this.tweenStartX;
         this.disp.y = this.tweenStartY;
         GTweener.to(this.disp,param1,{
            "x":this.tweenStartX,
            "y":this.tweenStartY - 30
         },{"onComplete":this.onTweenComplete});
      }
      
      protected function get delay() : Number
      {
         return 0.3;
      }
      
      protected function onTweenComplete(param1:GTween) : void
      {
         die(getTimer());
      }
      
      protected function get notificationVO() : BasicNotificationVO
      {
         return vo as BasicNotificationVO;
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(this.disp);
         super.remove();
      }
   }
}

