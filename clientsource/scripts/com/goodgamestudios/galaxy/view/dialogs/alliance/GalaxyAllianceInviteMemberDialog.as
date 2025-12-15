package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceInviteMemberVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceInviteMemberDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardYesNoDialog;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceInviteMemberDialog extends GalaxyStandardYesNoDialog
   {
      
      public static const NAME:String = "GalaxyAllianceInviteMemberDialog";
      
      public function GalaxyAllianceInviteMemberDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,Constants_XML_Ids.REQUEST_BTN_ALLIANCE_MEMBER_INVITE);
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_MEMBER_INVITE);
         if(GalaxyModel.ownAllianceData.memberCount >= GalaxyModel.ownAllianceData.maxMembers)
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_MEMBER_INVITE_FULL,[this.dialogProperties.inviteName]);
         }
         else
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_MEMBER_INVITE,[this.dialogProperties.inviteName]);
         }
         this.dialog.btn_yes.toolTipText = Constants_XML_Ids.REQUEST_TT_ALLIANCE_MEMBER_INVITE;
         this.dialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
            case this.dialog.btn_no:
               break;
            case this.dialog.btn_yes:
               this.onConfirmInvite();
         }
      }
      
      public function get dialog() : GalaxyStandardYesNo
      {
         return disp as GalaxyStandardYesNo;
      }
      
      public function get dialogProperties() : GalaxyAllianceInviteMemberDialogProperties
      {
         return properties as GalaxyAllianceInviteMemberDialogProperties;
      }
      
      private function onConfirmInvite() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceInviteMemberVO({"PID":this.dialogProperties.ownerInfo.playerID}));
      }
   }
}

