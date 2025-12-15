package com.goodgamestudios.galaxy.view.tutorial
{
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GalaxyTutorialArrowLayer extends GalaxyFlashUIComponent
   {
      
      private var tutorialArrow:TutorialArrow;
      
      private var arrowPosition:Point;
      
      private var itemBounds:Rectangle;
      
      private var itemLocalPoint:Point;
      
      private var item:DisplayObjectContainer;
      
      private var offsetX:int;
      
      private var offsetY:int;
      
      private var mirror:Boolean;
      
      private var flip:Boolean;
      
      private var useBounds:Boolean;
      
      public function GalaxyTutorialArrowLayer(param1:DisplayObject)
      {
         super(param1);
         this.arrowPosition = new Point();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         layoutManager.toggleFullScreenSignal.add(this.onToogleFullscreen);
         GalaxyModel.tutorialData.updateTutorialLayoutSignal.add(this.updatePosition);
      }
      
      override public function removeEventsOnHide() : void
      {
         layoutManager.toggleFullScreenSignal.remove(this.onToogleFullscreen);
         GalaxyModel.tutorialData.updateTutorialLayoutSignal.remove(this.updatePosition);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.removeTutorialArrow();
         super.destroy();
      }
      
      public function addTutorialArrow(param1:DisplayObjectContainer, param2:TutorialArrowMirrowEnum = null, param3:TutorialArrowFlipEnum = null, param4:int = 0, param5:int = 0, param6:TutorialArrowUseBoundsEnum = null, param7:Number = 1) : void
      {
         if(!this.tutorialArrow)
         {
            this.tutorialArrow = new TutorialArrow();
            this.tutorialArrow.mouseEnabled = false;
            this.tutorialArrow.mouseChildren = false;
         }
         this.item = param1;
         this.offsetX = param4;
         this.offsetY = param5;
         this.mirror = param2 ? param2.bool : false;
         this.flip = param3 ? param3.bool : false;
         this.useBounds = param6 ? param6.bool : false;
         this.setArrowPosition();
         this.tutorialArrow.mouseEnabled = this.tutorialArrow.mouseChildren = false;
         this.tutorialArrow.scaleX *= param7;
         this.tutorialArrow.scaleY *= param7;
         this.tutorialArrow.play();
         this.layer.addChild(this.tutorialArrow);
         this.updatePosition();
      }
      
      private function calcItemPosition() : void
      {
         this.itemBounds = this.item.getBounds(null);
         this.itemLocalPoint = this.item.localToGlobal(new Point(0,0));
         this.arrowPosition.x = this.itemLocalPoint.x + this.offsetX;
         this.arrowPosition.y = this.itemLocalPoint.y + this.offsetY;
         this.mirrorArrow();
         this.flipArrow();
      }
      
      private function setArrowPosition() : void
      {
         this.calcItemPosition();
         this.tutorialArrow.x = this.arrowPosition.x;
         this.tutorialArrow.y = this.arrowPosition.y;
      }
      
      private function mirrorArrow() : void
      {
         if(this.mirror)
         {
            this.tutorialArrow.scaleX = -1;
            if(!this.useBounds)
            {
               this.arrowPosition.x += this.itemBounds.width / 2;
            }
         }
         else
         {
            this.tutorialArrow.scaleX = 1;
            if(!this.useBounds)
            {
               this.arrowPosition.x -= this.itemBounds.width / 2;
            }
         }
      }
      
      private function flipArrow() : void
      {
         if(this.flip)
         {
            this.tutorialArrow.scaleY = -1;
            if(!this.useBounds)
            {
               this.arrowPosition.y += this.itemBounds.height / 2;
            }
         }
         else
         {
            this.tutorialArrow.scaleY = 1;
            if(!this.useBounds)
            {
               this.arrowPosition.y -= this.itemBounds.height / 2;
            }
         }
      }
      
      public function removeTutorialArrow() : void
      {
         if(this.tutorialArrow)
         {
            if(this.layer.contains(this.tutorialArrow))
            {
               this.layer.removeChild(this.tutorialArrow);
            }
            this.tutorialArrow = null;
         }
      }
      
      public function get hasTutorialArrow() : Boolean
      {
         return this.tutorialArrow != null;
      }
      
      public function isTutorialArrowOnThisItem(param1:DisplayObject) : Boolean
      {
         return this.tutorialArrow != null && param1 == this.item;
      }
      
      private function onToogleFullscreen(param1:String) : void
      {
         this.updatePosition();
      }
      
      override public function updatePosition() : void
      {
         if(this.tutorialArrow)
         {
            this.setArrowPosition();
         }
      }
      
      private function get layer() : Sprite
      {
         return disp as Sprite;
      }
      
      public function get target() : DisplayObjectContainer
      {
         return this.item;
      }
   }
}

