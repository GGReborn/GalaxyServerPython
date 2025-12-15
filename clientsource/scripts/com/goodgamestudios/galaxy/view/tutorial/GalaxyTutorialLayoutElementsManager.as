package com.goodgamestudios.galaxy.view.tutorial
{
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public class GalaxyTutorialLayoutElementsManager
   {
      
      private var tutorialLayer:Sprite;
      
      private var tutorialArrowLayer:GalaxyTutorialArrowLayer;
      
      private var spotlightLayer:GalaxyTutorialSpotlightLayer;
      
      public function GalaxyTutorialLayoutElementsManager(param1:Sprite)
      {
         super();
         this.tutorialLayer = param1;
         this.init();
      }
      
      public function init() : void
      {
         this.spotlightLayer = new GalaxyTutorialSpotlightLayer();
         this.tutorialLayer.addChildAt(this.spotlightLayer.layer,0);
         this.tutorialArrowLayer = new GalaxyTutorialArrowLayer(this.tutorialLayer);
         this.tutorialArrowLayer.show();
      }
      
      public function updatePosition() : void
      {
         this.tutorialArrowLayer.updatePosition();
      }
      
      public function swapLayerWithOtherLayer(param1:Sprite) : void
      {
         this.tutorialLayer.parent.swapChildren(this.tutorialLayer,param1);
      }
      
      public function addTutorialArrow(param1:DisplayObjectContainer, param2:TutorialArrowMirrowEnum = null, param3:TutorialArrowFlipEnum = null, param4:int = 0, param5:int = 0, param6:TutorialArrowUseBoundsEnum = null, param7:Number = 1) : void
      {
         this.tutorialArrowLayer.addTutorialArrow(param1,param2,param3,param4,param5,param6,param7);
      }
      
      public function isTutorialArrowOnThisItem(param1:DisplayObject) : Boolean
      {
         return this.tutorialArrowLayer.isTutorialArrowOnThisItem(param1);
      }
      
      public function removeTutorialArrow() : void
      {
         this.tutorialArrowLayer.removeTutorialArrow();
      }
      
      public function spotOnElement(param1:DisplayObject, param2:Number = 1, param3:int = 0, param4:int = 0) : void
      {
         this.spotlightLayer.spotOnElement(param1,param2,param3,param4);
      }
      
      public function removeHighlight() : void
      {
         this.spotlightLayer.removeHighlight();
      }
      
      public function show() : void
      {
         this.tutorialArrowLayer.show();
      }
      
      public function hide() : void
      {
         this.tutorialArrowLayer.hide();
      }
      
      public function destroy() : void
      {
         var _loc1_:DisplayObject = null;
         if(this.tutorialArrowLayer)
         {
            this.tutorialArrowLayer.destroy();
         }
         if(this.spotlightLayer)
         {
            this.spotlightLayer.destroy();
         }
         for each(_loc1_ in this.tutorialLayer)
         {
            if(_loc1_ is GalaxyPanel)
            {
            }
         }
      }
   }
}

