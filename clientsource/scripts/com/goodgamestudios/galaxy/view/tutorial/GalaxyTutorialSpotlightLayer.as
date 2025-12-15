package com.goodgamestudios.galaxy.view.tutorial
{
   import com.flashdynamix.motion.TweensyGroup;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import fl.motion.easing.Linear;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyTutorialSpotlightLayer extends GalaxyFlashUIComponent
   {
      
      public static const NAME:String = "GalaxyTutorialSpotlightPanel";
      
      private var spotlight:TutorialSpotlightAsset = new TutorialSpotlightAsset();
      
      private var lastTween:TweensyGroup;
      
      private var toScaleValue:Number = 1;
      
      private var offsetX:Number = 0;
      
      private var offsetY:Number = 0;
      
      public var currentTarget:DisplayObject;
      
      public function GalaxyTutorialSpotlightLayer()
      {
         super(new Sprite());
         this.spotlight.cacheAsBitmap = true;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.tutorialData.updateTutorialLayoutSignal.add(this.updatePosition);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.tutorialData.updateTutorialLayoutSignal.remove(this.updatePosition);
         super.removeEventsOnHide();
      }
      
      public function spotOnElement(param1:DisplayObject, param2:Number = 1, param3:int = 0, param4:int = 0) : void
      {
         this.stop();
         this.currentTarget = param1;
         this.highlightDisp(param1,param2,param3,param4);
      }
      
      public function stop() : void
      {
         this.spotlight.target = null;
         this.removeTween();
      }
      
      public function highlightDisp(param1:DisplayObject, param2:Number = 1, param3:int = 0, param4:int = 0, param5:Boolean = false) : void
      {
         if(!param1)
         {
            param1 = this.spotlight.target ? this.spotlight.target : this.currentTarget;
         }
         if(!param5)
         {
            this.removeHighlight();
            this.spotlight.target = param1;
            this.layer.addChild(this.spotlight);
            show();
         }
         var _loc6_:Point = this.getGlobalPos(param1);
         this.toScaleValue = param2;
         this.offsetX = param3;
         this.offsetY = param4;
         if(this.spotlight.x)
         {
            this.lastTween = new TweensyGroup();
            this.lastTween.to(this.spotlight,{
               "x":_loc6_.x + param3,
               "y":_loc6_.y + param4,
               "scaleX":this.toScaleValue,
               "scaleY":this.toScaleValue,
               "alpha":0.8
            },0.35,Linear.easeInOut,0,null,this.removeTween);
         }
         else
         {
            this.spotlight.x = _loc6_.x;
            this.spotlight.y = _loc6_.y;
            this.spotlight.scaleX = param2;
            this.spotlight.scaleY = param2;
         }
      }
      
      private function removeTween() : void
      {
         if(this.lastTween)
         {
            this.lastTween.dispose();
            this.lastTween = null;
         }
      }
      
      private function updateHighlight() : void
      {
         if(this.spotlight.parent && this.spotlight.target && !this.lastTween)
         {
            this.highlightDisp(this.spotlight.target,this.toScaleValue,this.offsetX,this.offsetY,true);
         }
      }
      
      public function removeHighlight() : void
      {
         if(this.lastTween)
         {
            this.lastTween.dispose();
         }
         if(this.spotlight.parent)
         {
            this.spotlight.parent.removeChild(this.spotlight);
         }
         hide();
      }
      
      protected function getGlobalPos(param1:DisplayObject) : Point
      {
         var _loc2_:Rectangle = param1.getBounds(param1);
         var _loc3_:Number = (_loc2_.left + _loc2_.right) / 2;
         var _loc4_:Number = (_loc2_.top + _loc2_.bottom) / 2;
         return param1.localToGlobal(new Point(_loc3_,_loc4_));
      }
      
      override public function updatePosition() : void
      {
         super.updatePosition();
         if(!this.lastTween)
         {
            this.updateHighlight();
         }
      }
      
      override public function destroy() : void
      {
         this.removeHighlight();
         super.destroy();
      }
      
      public function get layer() : Sprite
      {
         return disp as Sprite;
      }
   }
}

