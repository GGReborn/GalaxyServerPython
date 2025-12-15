package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.panels.alliance.GalaxyAllianceFoundingPanel;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceFoundingDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceFoundingDialog";
      
      public function GalaxyAllianceFoundingDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.allianceFoundingDialog.btn_yes.textField,Constants_XML_Ids.REQUEST_BTN_ALLIANCE_ESTABLISH);
         this.allianceFoundingDialog.btn_yes.toolTipText = Constants_XML_Ids.REQUEST_TT_ALLIANCE_ESTABLISH;
         textFieldManager.saveAndSetText(this.allianceFoundingDialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.allianceFoundingDialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_ESTABLISH);
         textFieldManager.saveAndSetText(this.allianceFoundingDialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_ESTABLISH);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.allianceFoundingDialog.btn_yes:
               this.openAllianceFoundingPanel();
               break;
            case this.allianceFoundingDialog.btn_close:
            case this.allianceFoundingDialog.btn_no:
               hide();
         }
      }
      
      private function openAllianceFoundingPanel() : void
      {
         hide();
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         layoutManager.showPanel(GalaxyAllianceFoundingPanel.NAME);
      }
      
      public function get allianceFoundingDialog() : GalaxyStandardYesNo
      {
         return disp as GalaxyStandardYesNo;
      }
   }
}

