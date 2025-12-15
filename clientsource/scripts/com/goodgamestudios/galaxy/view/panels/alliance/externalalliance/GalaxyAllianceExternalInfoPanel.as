package com.goodgamestudios.galaxy.view.panels.alliance.externalalliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceExternalInfoRequestVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers.GalaxyAllianceExternalMailComponent;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers.GalaxyAllianceExternalMemberlistComponent;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers.GalaxyAllianceExternalOverviewComponent;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceExternalInfoPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyAllianceExternalInfoPanel";
      
      private var memberComponent:GalaxyAllianceExternalMemberlistComponent;
      
      private var overviewComponent:GalaxyAllianceExternalOverviewComponent;
      
      private var mailComponent:GalaxyAllianceExternalMailComponent;
      
      public function GalaxyAllianceExternalInfoPanel(param1:DisplayObject)
      {
         super(param1);
         this.memberComponent = new GalaxyAllianceExternalMemberlistComponent(this.panel.memberlistComponent);
         this.overviewComponent = new GalaxyAllianceExternalOverviewComponent(this.panel.overviewComponent);
         this.mailComponent = new GalaxyAllianceExternalMailComponent(this.panel);
         index = PANEL_INDEX_EXTERNAL_ALLIANCE_INFO;
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.ALLIANCEINFO_TITLE_ALLIANCEINFO);
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         this.memberComponent.show();
         var _loc1_:int = GalaxyAllianceExternalInfoPanelProperties(properties).allianceId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceExternalInfoRequestVO({"AID":_loc1_}));
         this.panel.btn_close.toolTiptText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.add(this.onExternalInfoLoaded);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.remove(this.onExternalInfoLoaded);
         super.removeEventsOnHide();
      }
      
      private function onExternalInfoLoaded() : void
      {
         this.panel.icon_fraction.gotoAndStop(GalaxyModel.externalAllianceData.faction);
         this.panel.icon_fraction.toolTipText = GalaxyModel.externalAllianceData.faction + Constants_XML_Ids.NAMES_FACTION;
         this.panel.icon_fraction.mouseChildren = false;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_close:
               hide();
               break;
            case this.panel.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.55;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      public function get panel() : AllianceExternalInfoPanel
      {
         return disp as AllianceExternalInfoPanel;
      }
   }
}

