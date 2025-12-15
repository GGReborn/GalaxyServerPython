package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationDialog;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyVerificationPanel extends GalaxyPanel implements IGalaxyIconPanelWithDynamicPositionInTopHud
   {
      
      public static const NAME:String = "GalaxyVerificationPanel";
      
      private const POSITION_PRIORITY:int = 1;
      
      private var _offsetX:Number;
      
      public function GalaxyVerificationPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_PANELWITHDYNAMICPOSITIONINTOPHUD;
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.btn_notification.toolTipText = Constants_XML_Ids.EMAILVERIFICATION_TT_ICON;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_notification:
               layoutManager.showDialog(GalaxyMailVerificationDialog.NAME);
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
      
      protected function get panel() : NotificationPanel
      {
         return disp as NotificationPanel;
      }
   }
}

