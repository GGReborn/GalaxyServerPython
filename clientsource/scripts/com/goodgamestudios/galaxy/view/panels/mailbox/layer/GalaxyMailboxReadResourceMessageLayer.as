package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.model.components.message.ResourceSpecialMessageVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyMailboxReadResourceMessageLayer extends GalaxyCategorySubLayer
   {
      
      public var answerMessageSignal:IntSignal = new IntSignal();
      
      public var messageDeletedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var closeLayerSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyMailboxReadResourceMessageLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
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
         textfieldManager.saveAndSetText(this.readContainer.txt_headline,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
         textfieldManager.saveAndSetText(this.readContainer.txt_sender_title,Constants_XML_Ids.MAILMENU_COPY_SENDER);
         textfieldManager.saveAndSetText(this.readContainer.txt_receiver,Constants_XML_Ids.TRANSPORT_COPY_RECEIVER_BASE);
         textfieldManager.saveAndSetText(this.readContainer.txt_from,Constants_XML_Ids.TRANSPORT_COPY_SENDER_BASE);
         textfieldManager.saveAndSetText(this.readContainer.txt_subject_title,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
         textfieldManager.saveAndSetText(this.readContainer.txt_subject,Constants_XML_Ids.MAILMENU_TITLE_TRANSPORT_RESOURCE);
         textfieldManager.saveAndSetText(this.readContainer.txt_copy,Constants_XML_Ids.MAILMENU_COPY_TRANSPORT_RESOURCE);
         textfieldManager.saveAndSetText(this.readContainer.btn_answer.textField,Constants_XML_Ids.MAILMENU_BTN_MESSAGE_REPLY);
         this.readContainer.btn_answer.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_REPLY;
         this.readContainer.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.readContainer.btn_delete.toolTipText = Constants_XML_Ids.BUTTON_DELETE;
         this.readContainer.btn_ignore.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this.readContainer.btn_ignore.enableButton = false;
         this.parseMessageVO();
      }
      
      private function parseMessageVO() : void
      {
         var _loc1_:ResourceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as ResourceSpecialMessageVO;
         textfieldManager.setText(this.readContainer.txt_date,_loc1_.sendDate + " | " + _loc1_.sendTime,false);
         textfieldManager.setText(this.readContainer.txt_receiver_value,_loc1_.receiverBase,false);
         textfieldManager.setText(this.readContainer.txt_from_value,_loc1_.senderBase,false);
         textfieldManager.setText(this.readContainer.txt_silicon,String(_loc1_.receivedSilicon));
         textfieldManager.setText(this.readContainer.txt_energy,String(_loc1_.receivedEnergy));
         textfieldManager.setText(this.readContainer.txt_titan,String(_loc1_.receivedTitan));
         textfieldManager.setText(this.readContainer.btn_sender.textField,_loc1_.fromPlayerName,false);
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
            case this.readContainer.btn_answer:
               this.onAnswer();
               break;
            case this.readContainer.btn_delete:
               this.OnDelete();
               break;
            case this.readContainer.btn_back:
            case this.readContainer.btn_close:
               this.closeLayerSignal.signal();
               break;
            case this.readContainer.btn_sender:
               this.onShowSenderInfo();
         }
      }
      
      private function onAnswer() : void
      {
         this.answerMessageSignal.signal(_params as int);
      }
      
      private function OnDelete() : void
      {
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         var _loc2_:int = _loc1_.msgId;
         GalaxyModel.messageData.requestDeleting(_loc2_);
         this.messageDeletedSignal.signal();
      }
      
      private function onShowSenderInfo() : void
      {
         var _loc1_:ResourceSpecialMessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int) as ResourceSpecialMessageVO;
         var _loc2_:GalaxyPlayerInfoDialogProperties = new GalaxyPlayerInfoDialogProperties(_loc1_.fromPlayerId);
         GalaxyLayoutManager.getInstance().showDialog(GalaxyPlayerInfoDialog.NAME,_loc2_);
      }
      
      private function onMessageDeleted(param1:int) : void
      {
         if(param1 == _params as int)
         {
            hide();
            this.messageDeletedSignal.signal();
         }
      }
      
      public function get readContainer() : GalaxyMessageInbox_Read_ResourceTransport
      {
         return disp as GalaxyMessageInbox_Read_ResourceTransport;
      }
   }
}

