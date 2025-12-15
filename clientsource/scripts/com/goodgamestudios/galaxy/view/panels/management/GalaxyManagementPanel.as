package com.goodgamestudios.galaxy.view.panels.management
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.management.components.GalaxyChangeFactionComponent;
   import com.goodgamestudios.galaxy.view.panels.management.components.GalaxyManageBasesComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyManagementPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyManagementPanel";
      
      private var changeFactionComponent:GalaxyChangeFactionComponent;
      
      private var manageBaseComponent:GalaxyManageBasesComponent;
      
      public function GalaxyManagementPanel(param1:DisplayObject)
      {
         index = PANEL_INDEX_MANAGEMENT;
         super(param1);
      }
      
      override protected function init() : void
      {
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.changeFactionComponent = new GalaxyChangeFactionComponent(this.panel.factionComponent);
         this.manageBaseComponent = new GalaxyManageBasesComponent(this.panel.baseComponent);
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.MANAGEMENTMENU_TITLE_MANAGEMENT);
         loadBackGround(NAME);
         super.init();
      }
      
      override public function show() : void
      {
         this.changeFactionComponent.show();
         this.manageBaseComponent.show();
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.changeFactionComponent.hide();
         this.manageBaseComponent.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_close:
               this.hide();
               break;
            case this.panel.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      private function get panel() : ManagmentPanel
      {
         return disp as ManagmentPanel;
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
   }
}

