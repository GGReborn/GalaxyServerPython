package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceMembershipRequestAcceptedVO;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceMembershipRequestDeclinedVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.AllianceSpecialMessageVO;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyMailboxReadAllianceMembershipRequest extends GalaxyCategorySubLayer
   {
      
      public var messageDeletedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var closeLayerSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyMailboxReadAllianceMembershipRequest(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         textfieldManager.saveAndSetText(this.readContainer.txt_sender_title,Constants_XML_Ids.MAILMENU_COPY_SENDER);
         textfieldManager.saveAndSetText(this.readContainer.txt_copy_application_message,Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_REQUEST);
         textfieldManager.saveAndSetText(this.readContainer.txt_title_subject,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
         this.readContainer.icon_applicant_level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.readContainer.icon_applicant_rank.toolTipText = Constants_XML_Ids.TERMS_USER_RANK;
         this.readContainer.icon_applicant_sector.toolTipText = Constants_XML_Ids.TERMS_SECTOR;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.messageData.deleteMessageSignal.add(this.onMessageDeleted);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.messageData.deleteMessageSignal.remove(this.onMessageDeleted);
         super.removeEventsOnHide();
      }
      
      override public function show() : void
      {
         super.show();
         this.readContainer.btn_accept_application.enabled = true;
         textfieldManager.saveAndSetText(this.readContainer.txt_title_headline,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
         textfieldManager.saveAndSetText(this.readContainer.btn_accept_application.textField,Constants_XML_Ids.ALLIANCEAPPLICATION_BTN_APPLICATION_CONFIRM);
         if(GalaxyModel.ownAllianceData.memberCount >= GalaxyModel.ownAllianceData.maxMembersTotal)
         {
            this.readContainer.btn_accept_application.enableButton = false;
            this.readContainer.btn_accept_application.toolTipText = Constants_XML_Ids.ALLIANCEAPPLICATION_TT_APPLICATION_LOCKED_FULL;
         }
         else if(GalaxyModel.ownAllianceData.memberCount >= GalaxyModel.ownAllianceData.maxMembers)
         {
            this.readContainer.btn_accept_application.enableButton = false;
            this.readContainer.btn_accept_application.toolTipText = Constants_XML_Ids.ALLIANCEAPPLICATION_TT_APPLICATION_LOCKED_MEMBERS;
         }
         else
         {
            this.readContainer.btn_accept_application.toolTipText = Constants_XML_Ids.ALLIANCEAPPLICATION_TT_APPLICATION_CONFIRM;
            this.readContainer.btn_accept_application.enableButton = true;
         }
         textfieldManager.saveAndSetText(this.readContainer.btn_reject_application.textField,Constants_XML_Ids.ALLIANCEAPPLICATION_BTN_APPLICATION_CANCEL);
         this.readContainer.btn_reject_application.toolTipText = Constants_XML_Ids.ALLIANCEAPPLICATION_TT_APPLICATION_CANCEL;
         this.parseMessageVO();
      }
      
      private function parseMessageVO() : void
      {
         var _loc1_:AllianceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as AllianceSpecialMessageVO;
         textfieldManager.saveAndSetText(this.readContainer.btn_sender_info.textField,_loc1_.fromAllianceMemberName);
         textfieldManager.setText(this.readContainer.txt_copy_applicant_level,String(_loc1_.fromAllianceMemberLevel),false);
         textfieldManager.setText(this.readContainer.txt_copy_applicant_rank,String(_loc1_.fromAllianceMemberRank),false);
         textfieldManager.setText(this.readContainer.txt_copy_applicant_sector,Constants_Outerspace.getSectorNameByStationPosition(_loc1_.fromAllianceMemberSector.x,_loc1_.fromAllianceMemberSector.y),false);
         textfieldManager.setText(this.readContainer.txt_alliance_application_message,_loc1_.msgText,false);
         textfieldManager.setText(this.readContainer.txt_date,_loc1_.sendDate + " | " + _loc1_.sendTime,false);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.readContainer.btn_delete:
               this.onClickDeleteButton();
               break;
            case this.readContainer.btn_accept_application:
               this.onAcceptApp();
               break;
            case this.readContainer.btn_reject_application:
               this.onRejectApp();
               break;
            case this.readContainer.btn_back:
               this.closeLayerSignal.signal();
               break;
            case this.readContainer.btn_close:
               this.closeLayerSignal.signal();
               break;
            case this.readContainer.btn_sender_info:
               this.onShowSenderInfo();
         }
      }
      
      protected function onClickDeleteButton() : void
      {
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         var _loc2_:int = _loc1_.msgId;
         GalaxyModel.messageData.requestDeleting(_loc2_);
         this.messageDeletedSignal.signal();
      }
      
      private function onShowSenderInfo() : void
      {
         var _loc1_:AllianceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as AllianceSpecialMessageVO;
         var _loc2_:GalaxyPlayerInfoDialogProperties = new GalaxyPlayerInfoDialogProperties(_loc1_.fromPlayerId);
         GalaxyLayoutManager.getInstance().showDialog(GalaxyPlayerInfoDialog.NAME,_loc2_);
      }
      
      private function onAcceptApp() : void
      {
         var _loc1_:int = int(_params);
         var _loc2_:AllianceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_loc1_) as AllianceSpecialMessageVO;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMembershipRequestAcceptedVO({"MID":_loc2_.msgId}));
         this.readContainer.btn_accept_application.enabled = false;
      }
      
      private function onRejectApp() : void
      {
         var _loc1_:AllianceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as AllianceSpecialMessageVO;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMembershipRequestDeclinedVO({"MID":_loc1_.msgId}));
         this.closeLayerSignal.signal();
      }
      
      private function onMessageDeleted(param1:int) : void
      {
         if(param1 == _params as int)
         {
            hide();
            this.messageDeletedSignal.signal();
         }
      }
      
      public function get readContainer() : GalaxyMessageInbox_Read_AllianceApplication
      {
         return disp as GalaxyMessageInbox_Read_AllianceApplication;
      }
   }
}

