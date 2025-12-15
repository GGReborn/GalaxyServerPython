package com.goodgamestudios.galaxy.world.objects.notification
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.notification.HQDestroyedNotificationVO;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.text.TextFieldAutoSize;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HQDestroyedNotification extends BasicNotification
   {
      
      private var timer:Timer;
      
      public function HQDestroyedNotification()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         objectLayer = new Sprite();
         disp.addChild(objectLayer);
         disp.mouseChildren = true;
         this.createDisp();
         disp.cacheAsBitmap = false;
         isMutable = true;
      }
      
      override protected function createDisp() : void
      {
         var _loc1_:HonorTeaserLabel = new HonorTeaserLabel();
         if(Math.random() > 0.5)
         {
            WodPicHelper.addWodPicWithClassName("Npc_7_Preview",_loc1_.charHolder,0,0,0.85);
         }
         else
         {
            WodPicHelper.addWodPicWithClassName("Npc_8_Preview",_loc1_.charHolder,0,0,0.85);
         }
         var _loc2_:String = this.hqdestroyedVO.isDefender ? Constants_XML_Ids.COMBAT_COPY_HONOR_BATTLELABEL_DEFEAT : Constants_XML_Ids.COMBAT_COPY_HONOR_BATTLELABEL_VICTORY;
         textFieldManager.saveAndSetText(_loc1_.txt_teaser,_loc2_);
         _loc1_.txt_teaser.autoSize = TextFieldAutoSize.LEFT;
         this.scaleBGByTextWidth(_loc1_);
         objectLayer.addChild(_loc1_);
         this.startDisplayTimer();
      }
      
      private function scaleBGByTextWidth(param1:HonorTeaserLabel) : void
      {
         var _loc2_:Number = 9;
         if(param1.txt_teaser.x + param1.txt_teaser.width + _loc2_ > param1.bg.x + param1.bg.width)
         {
            param1.bg.width = param1.txt_teaser.width + (param1.txt_teaser.x - param1.bg.x) + _loc2_;
         }
      }
      
      private function startDisplayTimer() : void
      {
         this.timer = new Timer(2000,1);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimeFinished);
         this.timer.start();
      }
      
      override public function set visualX(param1:Number) : void
      {
         disp.x = param1;
      }
      
      override public function set visualY(param1:Number) : void
      {
         disp.y = param1;
      }
      
      private function onTimeFinished(param1:TimerEvent) : void
      {
         this.timer.stop();
         die(getTimer());
      }
      
      override public function remove() : void
      {
         if(this.timer)
         {
            this.timer.stop();
            this.timer.removeEventListener(TimerEvent.TIMER,this.onTimeFinished);
            this.timer = null;
         }
         super.remove();
      }
      
      private function get hqdestroyedVO() : HQDestroyedNotificationVO
      {
         return vo as HQDestroyedNotificationVO;
      }
   }
}

