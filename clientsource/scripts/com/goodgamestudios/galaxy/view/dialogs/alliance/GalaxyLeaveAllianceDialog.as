package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyLeaveAllianceDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyLeaveAllianceDialog";
      
      public function GalaxyLeaveAllianceDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         if(GalaxyModel.ownAllianceData.memberCount == 1)
         {
            textFieldManager.saveAndSetText(this.alertDialog.txt_title,Constants_XML_Ids.WARNING_TITLE_ALLIANCE_LEAVE_LAST_MEMBER);
            textFieldManager.saveAndSetText(this.alertDialog.txt_copy,Constants_XML_Ids.WARNING_COPY_ALLIANCE_LEAVE_LAST_MEMBER);
            this.alertDialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
            this.alertDialog.btn_yes.toolTipText = Constants_XML_Ids.WARNING_TT_ALLIANCE_LEAVE_LAST_MEMBER;
            textFieldManager.saveAndSetText(this.alertDialog.btn_yes.textField,Constants_XML_Ids.WARNING_TT_ALLIANCE_LEAVE);
         }
         else
         {
            textFieldManager.saveAndSetText(this.alertDialog.txt_title,Constants_XML_Ids.WARNING_TITLE_ALLIANCE_LEAVE);
            textFieldManager.saveAndSetText(this.alertDialog.txt_copy,Constants_XML_Ids.WARNING_COPY_ALLIANCE_LEAVE);
            this.alertDialog.btn_yes.toolTipText = Constants_XML_Ids.WARNING_TT_ALLIANCE_LEAVE;
            textFieldManager.saveAndSetText(this.alertDialog.btn_yes.textField,Constants_XML_Ids.WARNING_BTN_ALLIANCE_LEAVE);
         }
         textFieldManager.saveAndSetText(this.alertDialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         this.alertDialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.alertDialog.btn_yes:
               hide();
               if(this.standardDialogProperties.functionYes != null)
               {
                  this.standardDialogProperties.functionYes();
               }
               break;
            case this.alertDialog.btn_close:
            case this.alertDialog.btn_no:
               hide();
         }
      }
      
      protected function get standardDialogProperties() : GalaxyStandardYesNoDialogProperties
      {
         return properties as GalaxyStandardYesNoDialogProperties;
      }
      
      protected function get alertDialog() : GalaxyStandardAlertYesNo
      {
         return disp as GalaxyStandardAlertYesNo;
      }
   }
}

