package com.goodgamestudios.galaxy.view.panels.ingameevents.primeoffers.primeaction
{
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primeaction.GalaxyEventPrimeActionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primeaction.GalaxyEventPrimeActionDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyIconPanelWithDynamicPositionInTopHud;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyEventPrimeActionPanel extends GalaxyPanel implements IGalaxyIconPanelWithDynamicPositionInTopHud
   {
      
      public static const NAME:String = "EventPrimeActionPanel";
      
      private const POSITION_PRIORITY:int = 3;
      
      private var _offsetX:Number;
      
      public function GalaxyEventPrimeActionPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_PANELWITHDYNAMICPOSITIONINTOPHUD;
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.btn_open.mouseChildren = false;
         this.panel.btn_open.buttonMode = true;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.featureProperties.featureProxy.timerChangedSignal.add(this.onChangeTime);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.featureProperties.featureProxy.timerChangedSignal.remove(this.onChangeTime);
         super.removeEventsOnHide();
      }
      
      private function onChangeTime(param1:String) : void
      {
         textFieldManager.setText(this.panel.btn_open.txt_timer,param1);
         this.panel.btn_open.toolTipText = param1;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_open:
               layoutManager.showDialog(GalaxyEventPrimeActionDialog.NAME,properties as GalaxyEventPrimeActionDialogProperties);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 66;
            disp.x = disp.stage.stageWidth / 2 + this.offsetX;
         }
      }
      
      public function set offsetX(param1:Number) : void
      {
         this._offsetX = param1;
      }
      
      public function get offsetX() : Number
      {
         return this._offsetX;
      }
      
      public function get priority() : int
      {
         return this.POSITION_PRIORITY;
      }
      
      protected function get featureProperties() : GalaxyEventPrimeActionDialogProperties
      {
         return properties as GalaxyEventPrimeActionDialogProperties;
      }
      
      protected function get panel() : EventPrimeActionPanel
      {
         return disp as EventPrimeActionPanel;
      }
   }
}

