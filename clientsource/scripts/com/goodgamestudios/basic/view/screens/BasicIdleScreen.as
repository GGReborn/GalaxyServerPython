package com.goodgamestudios.basic.view.screens
{
   import com.goodgamestudios.basic.event.LanguageDataEvent;
   import com.goodgamestudios.basic.view.BasicLanguageFontManager;
   import com.goodgamestudios.graphics.animation.SimplePreloadAnim;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class BasicIdleScreen extends BasicScreen
   {
      
      public static const NAME:String = "BasicIdleScreen";
      
      private var idleScreenBackground:Sprite;
      
      private var loadingAnimation:SimplePreloadAnim;
      
      public function BasicIdleScreen(param1:Sprite)
      {
         super(param1);
      }
      
      private function drawBackground() : void
      {
         this.idleScreenBackground.graphics.clear();
         this.idleScreenBackground.graphics.beginFill(0,0.5);
         this.idleScreenBackground.graphics.drawRect(0,0,disp.stage.stageWidth,disp.stage.stageHeight);
         this.idleScreenBackground.graphics.endFill();
      }
      
      override protected function applyProperties() : void
      {
         this.idleScreenBackground = new Sprite();
         this.idleScreen.addChild(this.idleScreenBackground);
         this.loadingAnimation = new SimplePreloadAnim();
         BasicLanguageFontManager.getInstance().addEventListener(LanguageDataEvent.FONT_LOAD_START,this.showScreen);
         BasicLanguageFontManager.getInstance().addEventListener(LanguageDataEvent.FONT_LOAD_COMPLETE,this.hideScreen);
      }
      
      override public function show() : void
      {
         super.show();
         this.idleScreenBackground.addChild(this.loadingAnimation);
      }
      
      override public function hide() : void
      {
         if(Boolean(this.idleScreenBackground) && this.idleScreenBackground.contains(this.loadingAnimation))
         {
            this.idleScreenBackground.removeChild(this.loadingAnimation);
         }
         super.hide();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      private function hideScreen(param1:LanguageDataEvent) : void
      {
         this.hide();
      }
      
      override protected function onResize(param1:Event) : void
      {
         super.onResize(param1);
         this.drawBackground();
      }
      
      public function showScreen(param1:LanguageDataEvent) : void
      {
         this.drawBackground();
         this.show();
      }
      
      private function get idleScreen() : Sprite
      {
         return disp as Sprite;
      }
   }
}

