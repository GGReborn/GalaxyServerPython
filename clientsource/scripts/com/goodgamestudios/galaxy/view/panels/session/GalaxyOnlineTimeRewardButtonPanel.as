package com.goodgamestudios.galaxy.view.panels.session
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.session.GalaxyOnlineTimeRewardDialog;
   import com.goodgamestudios.galaxy.view.dialogs.session.properties.GalaxyOnlineTimeRewardDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyOnlineTimeRewardButtonPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyOnlineTimeRewardButtonPanel";
      
      public function GalaxyOnlineTimeRewardButtonPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_ONLINETIMEREWARDBUTTON;
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.btn_open.toolTipText = Constants_XML_Ids.ONLINESESSION_TT_ICON_BONUS_WAIT;
         this.panel.btn_openReady.toolTipText = Constants_XML_Ids.ONLINESESSION_TT_ICON_BONUS_READY;
      }
      
      override public function show() : void
      {
         super.show();
         this.onOnlineTimeRewardReady();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.sessionData.currentOnlineTimeReward.pickedUpSignal.add(this.onOnlineTimeRewardPickedup);
         GalaxyModel.sessionData.currentOnlineTimeReward.timerChangedSignal.add(this.onOnlineTimeTimerChanged);
         GalaxyModel.sessionData.currentOnlineTimeReward.readySignal.add(this.onOnlineTimeRewardReady);
      }
      
      override public function removeEventsOnHide() : void
      {
         if(GalaxyModel.sessionData.currentOnlineTimeReward)
         {
            GalaxyModel.sessionData.currentOnlineTimeReward.pickedUpSignal.remove(this.onOnlineTimeRewardPickedup);
            GalaxyModel.sessionData.currentOnlineTimeReward.timerChangedSignal.remove(this.onOnlineTimeTimerChanged);
            GalaxyModel.sessionData.currentOnlineTimeReward.readySignal.remove(this.onOnlineTimeRewardReady);
         }
         super.removeEventsOnHide();
      }
      
      private function onOnlineTimeRewardPickedup() : void
      {
         this.panel.btn_open.visible = true;
         this.panel.btn_openReady.visible = false;
         hide();
      }
      
      private function onOnlineTimeTimerChanged(param1:String) : void
      {
         this.panel.btn_open.visible = true;
         this.panel.btn_openReady.visible = false;
         textFieldManager.setText(this.panel.btn_open.timeLayer.txt_timer,param1);
      }
      
      private function onOnlineTimeRewardReady() : void
      {
         if(GalaxyModel.sessionData.currentOnlineTimeReward.onlineTimeRewardVO.ready)
         {
            this.panel.btn_open.visible = false;
            this.panel.btn_openReady.visible = true;
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_open:
            case this.panel.btn_openReady:
               layoutManager.showDialog(GalaxyOnlineTimeRewardDialog.NAME,new GalaxyOnlineTimeRewardDialogProperties(GalaxyModel.sessionData.currentOnlineTimeReward.onlineTimeRewardVO));
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      protected function get panel() : OnlineTimePanel
      {
         return disp as OnlineTimePanel;
      }
   }
}

