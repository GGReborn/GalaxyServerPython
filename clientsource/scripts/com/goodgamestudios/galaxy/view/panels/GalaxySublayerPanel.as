package com.goodgamestudios.galaxy.view.panels
{
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxySublayerPanel extends GalaxyPanel
   {
      
      protected var sublayers:Vector.<MovieClip>;
      
      public function GalaxySublayerPanel(param1:DisplayObject)
      {
         super(param1);
         this.sublayers = new Vector.<MovieClip>();
      }
      
      protected function hideAllSublayer() : void
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this.sublayers)
         {
            this.hideSubLayer(_loc1_);
         }
      }
      
      protected function addSublayer(param1:MovieClip) : void
      {
         this.sublayers.push(param1);
         param1.initPosY = param1.y;
         this.hideAllSublayer();
      }
      
      protected function showButtonSubLayer(param1:MovieClip, param2:int = 1) : void
      {
         if(param1.visible)
         {
            return;
         }
         this.hideAllSublayer();
         param1.visible = true;
         param1.y = param1.initPosY + 10 * param2;
         GTweener.to(param1,0.1,{"y":param1.initPosY},{"delay":0.1});
         disp.addEventListener(MouseEvent.ROLL_OUT,this.onSublayerRollOut);
      }
      
      protected function hideSubLayer(param1:MovieClip) : void
      {
         param1.visible = false;
         disp.removeEventListener(MouseEvent.ROLL_OUT,this.onSublayerRollOut);
      }
      
      protected function onSublayerRollOut(param1:MouseEvent) : void
      {
         this.hideAllSublayer();
      }
   }
}

