package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceInvitationAccepted;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceInvitationDeclinedVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.AllianceSpecialMessageVO;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyMailboxReadAllianceInviteLayer extends GalaxyCategorySubLayer
   {
      
      public var messageDeletedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var closeLayerSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyMailboxReadAllianceInviteLayer(param1:DisplayObject)
      {
         super(param1);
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
         unlocked();
         this.container.btn_reject_invite.visible = true;
         this.container.btn_reject_invite.enabled = true;
         this.container.btn_join_alliance.visible = true;
         this.container.btn_join_alliance.enabled = true;
         textfieldManager.saveAndSetText(this.container.btn_join_alliance.textField,GenericTextIds.BUTTON_ACCEPT);
         textfieldManager.saveAndSetText(this.container.btn_reject_invite.textField,GenericTextIds.BUTTON_NOTACCEPT);
         this.container.btn_reject_invite.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_INVITATION_MAIL_ALLIANCE_DECLINE;
         this.container.icon_alliance_leader.toolTipText = Constants_XML_Ids.ALLIANCEINFO_COPY_LEADER;
         this.container.icon_alliance_membercount.toolTipText = Constants_XML_Ids.TERMS_MEMBERCOUNT;
         this.container.icon_alliance_rank.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_RANK;
         if(GalaxyModel.ownAllianceData.playerIsAllied)
         {
            this.container.btn_join_alliance.enableButton = false;
            this.container.btn_join_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_INVITATION_MAIL_ALLIANCE_INHERENT;
         }
         else
         {
            this.container.btn_join_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_INVITATION_MAIL_ALLIANCE_JOIN;
         }
         textfieldManager.saveAndSetText(this.container.txt_sender_title,Constants_XML_Ids.MAILMENU_COPY_SENDER);
         textfieldManager.saveAndSetText(this.container.txt_copy_invitation_message,Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_INVITATION);
         textfieldManager.saveAndSetText(this.container.txt_title_headline,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
         this.container.btn_back.toolTipText = GenericTextIds.BUTTON_GOBACK;
         this.parseMessageVO();
      }
      
      override public function hide() : void
      {
         lock();
         super.hide();
      }
      
      override protected function init() : void
      {
         lock();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(locked)
         {
            return;
         }
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.container.btn_join_alliance:
               this.onAcceptInvitation();
               break;
            case this.container.btn_reject_invite:
               this.onRejectInvitation();
               break;
            case this.container.btn_back:
               this.closeLayerSignal.signal();
               break;
            case this.container.btn_close:
               this.closeLayerSignal.signal();
         }
      }
      
      private function parseMessageVO() : void
      {
         var _loc1_:AllianceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as AllianceSpecialMessageVO;
         textfieldManager.setText(this.container.txt_sender_alliance,_loc1_.fromAllianceMemberName,false);
         textfieldManager.setText(this.container.txt_alliance_application_message,TextValide.parseChatJSONMessage(_loc1_.allianceDescription),false);
         textfieldManager.setText(this.container.txt_copy_alliance_leader,_loc1_.leaderName,false);
         textfieldManager.setText(this.container.txt_copy_alliance_rank,String(_loc1_.allianceRank),false);
         textfieldManager.saveAndSetText(this.container.txt_copy_invitation_message,Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_INVITATION);
         textfieldManager.setText(this.container.txt_copy_alliance_membercount,String(_loc1_.memberCount),false);
      }
      
      private function onAcceptInvitation() : void
      {
         var _loc1_:Object = new Object();
         var _loc2_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         _loc1_.MID = _loc2_.msgId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceInvitationAccepted(_loc1_));
      }
      
      private function onRejectInvitation() : void
      {
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         var _loc2_:int = _loc1_.msgId;
         var _loc3_:Object = new Object();
         _loc3_.MID = _loc2_;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceInvitationDeclinedVO(_loc3_));
      }
      
      private function onMessageDeleted(param1:int) : void
      {
         if(param1 == _params as int)
         {
            this.messageDeletedSignal.signal();
         }
      }
      
      public function get container() : GalaxyMessageInbox_Read_AllianceInvite
      {
         return disp as GalaxyMessageInbox_Read_AllianceInvite;
      }
   }
}

