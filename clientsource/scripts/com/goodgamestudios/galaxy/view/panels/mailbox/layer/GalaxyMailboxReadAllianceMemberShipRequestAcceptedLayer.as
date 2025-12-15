package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.AllianceSpecialMessageVO;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer extends GalaxyCategorySubLayer
   {
      
      public var messageDeletedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var closeLayerSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         unlocked();
         this.readContainer.btn_reject_invite.visible = true;
         this.readContainer.btn_join_alliance.visible = false;
         textfieldManager.saveAndSetText(this.readContainer.btn_reject_invite.textField,Constants_XML_Ids.BUTTON_DELETE);
         textfieldManager.saveAndSetText(this.readContainer.txt_sender_title,Constants_XML_Ids.MAILMENU_COPY_SENDER);
         textfieldManager.saveAndSetText(this.readContainer.txt_title_subject,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
         textfieldManager.saveAndSetText(this.readContainer.txt_title_headline,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
         this.readContainer.icon_alliance_leader.toolTipText = Constants_XML_Ids.ALLIANCEINFO_COPY_LEADER;
         this.readContainer.icon_alliance_membercount.toolTipText = Constants_XML_Ids.TERMS_MEMBERCOUNT;
         this.readContainer.icon_alliance_rank.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_RANK;
         this.readContainer.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.readContainer.btn_reject_invite.toolTipText = Constants_XML_Ids.BUTTON_DELETE;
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
         switch(param1.target)
         {
            case this.readContainer.btn_reject_invite:
               this.onDeleteMessage();
               break;
            case this.readContainer.btn_back:
               this.closeLayerSignal.signal();
               break;
            case this.readContainer.btn_close:
               this.closeLayerSignal.signal();
         }
      }
      
      private function onDeleteMessage() : void
      {
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         var _loc2_:int = _loc1_.msgId;
         GalaxyModel.messageData.requestDeleting(_loc2_);
         this.messageDeletedSignal.signal();
      }
      
      private function parseMessageVO() : void
      {
         var _loc1_:AllianceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as AllianceSpecialMessageVO;
         textfieldManager.setText(this.readContainer.txt_sender_alliance,_loc1_.fromPlayerName,false);
         textfieldManager.saveAndSetText(this.readContainer.txt_copy_invitation_message,Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_INVITATION_CONFIRM);
         textfieldManager.setText(this.readContainer.txt_copy_alliance_leader,_loc1_.leaderName,false);
         textfieldManager.setText(this.readContainer.txt_copy_alliance_rank,String(_loc1_.allianceRank),false);
         textfieldManager.saveAndSetText(this.readContainer.txt_alliance_application_message,Constants_XML_Ids.ALLIANCEAPPLICATION_COPY_APPLICATION_ACCEPTED,[_loc1_.fromPlayerName]);
         textfieldManager.setText(this.readContainer.txt_copy_alliance_membercount,String(_loc1_.memberCount),false);
         textfieldManager.setText(this.readContainer.txt_date,_loc1_.sendDate + " | " + _loc1_.sendTime,false);
      }
      
      public function get readContainer() : GalaxyMessageInbox_Read_AllianceInvite
      {
         return disp as GalaxyMessageInbox_Read_AllianceInvite;
      }
   }
}

