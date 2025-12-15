package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import flash.display.MovieClip;
   import flash.display.StageDisplayState;
   import flash.events.FullScreenEvent;
   import flash.text.TextField;
   
   public class GalaxyFullScreenInputBlocker implements IGalaxyViewComponent
   {
      
      private var mc:MovieClip;
      
      public function GalaxyFullScreenInputBlocker(param1:TextField)
      {
         super();
         this.mc = new GalaxyBitmapDrawer(param1.width,param1.height,0,0.5);
         GalaxyLayoutManager.getInstance().toggleFullScreenSignal.add(this.onChangeDisplayState);
         this.mc.visible = false;
         this.mc.x = param1.x;
         this.mc.y = param1.y;
         param1.parent.addChild(this.mc);
         param1.parent.setChildIndex(this.mc,param1.parent.numChildren - 1);
         if(this.mc.stage)
         {
            this.mc.stage.addEventListener(FullScreenEvent.FULL_SCREEN,this.onFullScreenChanged);
            this.onChangeDisplayState(this.mc.stage.displayState);
         }
      }
      
      protected function onFullScreenChanged(param1:FullScreenEvent) : void
      {
         if(param1.fullScreen)
         {
            this.onFullScreen();
         }
         else
         {
            this.onNormalScreen();
         }
      }
      
      protected function onChangeDisplayState(param1:String) : void
      {
         switch(param1)
         {
            case StageDisplayState.FULL_SCREEN:
               this.onFullScreen();
               break;
            case StageDisplayState.NORMAL:
               this.onNormalScreen();
         }
      }
      
      private function onFullScreen() : void
      {
         this.mc.visible = true;
      }
      
      private function onNormalScreen() : void
      {
         this.mc.visible = false;
      }
      
      public function addEventsOnInit() : void
      {
      }
      
      public function addEventsOnShow() : void
      {
      }
      
      public function removeEventsOnDestroy() : void
      {
         GalaxyLayoutManager.getInstance().toggleFullScreenSignal.remove(this.onChangeDisplayState);
         if(this.mc.stage)
         {
            this.mc.stage.removeEventListener(FullScreenEvent.FULL_SCREEN,this.onFullScreenChanged);
         }
      }
      
      public function removeEventsOnHide() : void
      {
      }
   }
}

