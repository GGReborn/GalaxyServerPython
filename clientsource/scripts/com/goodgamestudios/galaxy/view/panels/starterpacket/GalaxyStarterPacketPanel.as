package com.goodgamestudios.galaxy.view.panels.starterpacket
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.dialogs.starterpacket.GalaxyStarterPacketDialog;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyIconPanelWithDynamicPositionInTopHud;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyStarterPacketPanel extends GalaxyPanel implements IGalaxyIconPanelWithDynamicPositionInTopHud
   {
      
      public static const NAME:String = "GalaxyStarterPacketPanel";
      
      private const POSITION_PRIORITY:int = 2;
      
      private var _offsetX:Number;
      
      public function GalaxyStarterPacketPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_PANELWITHDYNAMICPOSITIONINTOPHUD;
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
         this.panel.btn_open.toolTipText = Constants_XML_Ids.STARTERPACK_TT_ICON_BUY + GalaxyToolTipManager.ID_PARAM_SEPERATOR + param1;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_open:
               layoutManager.showDialog(GalaxyStarterPacketDialog.NAME,this.featureProperties);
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
      
      protected function get featureProperties() : GalaxyStarterPacketProperties
      {
         return properties as GalaxyStarterPacketProperties;
      }
      
      protected function get panel() : StarterPackagePanel
      {
         return disp as StarterPackagePanel;
      }
   }
}

