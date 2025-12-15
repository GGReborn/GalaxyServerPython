package com.goodgamestudios.galaxy.view.panels
{
   import flash.display.DisplayObject;
   
   public class GalaxyBlendPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBlendPanel";
      
      public function GalaxyBlendPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_BLEND;
         this.panel.mouseChildren = false;
         this.panel.mouseEnabled = false;
         this.panel.top.mouseChildren = false;
         this.panel.top.mouseEnabled = false;
         this.panel.bottom.mouseChildren = false;
         this.panel.bottom.mouseEnabled = false;
      }
      
      override public function show() : void
      {
         super.show();
         this.panel.visible = false;
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            this.panel.top.x = disp.stage.stageWidth / 2;
            this.panel.top.width = disp.stage.stageWidth;
            this.panel.top.y = 0;
            this.panel.bottom.x = disp.stage.stageWidth / 2;
            this.panel.bottom.width = disp.stage.stageWidth;
            this.panel.bottom.y = disp.stage.stageHeight;
         }
      }
      
      protected function get panel() : BlendPanel
      {
         return disp as BlendPanel;
      }
   }
}

