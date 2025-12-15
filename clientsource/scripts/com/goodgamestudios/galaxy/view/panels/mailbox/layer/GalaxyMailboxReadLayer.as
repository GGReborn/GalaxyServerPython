package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageLocation;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageType;
   import com.goodgamestudios.galaxy.controller.commandVO.messages.C2SIgnorePlayerVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxyMailboxReadLayer extends GalaxyCategorySubLayer
   {
      
      public var answerMessageSignal:IntSignal = new IntSignal();
      
      public var messageDeletedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var closeLayerSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyMailboxReadLayer(param1:DisplayObject)
      {
         super(param1);
         this.readContainer.btn_back.toolTipText = GenericTextIds.BUTTON_GOBACK;
         this.readContainer.btn_ignore.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this.readContainer.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.readContainer.btn_ignore.enableButton = false;
         this.readContainer.btn_sender.mouseChildren = false;
      }
      
      override public function show() : void
      {
         this.parseMessageVO();
         textfieldManager.saveAndSetText(this.readContainer.btn_delete.textField,Constants_XML_Ids.BUTTON_DELETE);
         textfieldManager.saveAndSetText(this.readContainer.btn_answer.textField,Constants_XML_Ids.MAILMENU_BTN_MESSAGE_REPLY);
         textfieldManager.saveAndSetText(this.readContainer.txt_subject_title,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
         this.readContainer.btn_answer.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_REPLY;
         this.readContainer.btn_delete.toolTipText = Constants_XML_Ids.BUTTON_DELETE;
         this.readContainer.txt_message.type = TextFieldType.DYNAMIC;
         this.readContainer.txt_message.selectable = false;
         this.readContainer.txt_subject.type = TextFieldType.DYNAMIC;
         super.show();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.readContainer.btn_delete:
               this.onClickDeleteButton();
               break;
            case this.readContainer.btn_answer:
               this.onClickAnswerBtn();
               break;
            case this.readContainer.btn_ignore:
               this.onClickIgnoreBtn();
               break;
            case this.readContainer.btn_close:
            case this.readContainer.btn_back:
               this.closeLayerSignal.signal();
               break;
            case this.readContainer.btn_sender:
               this.showPlayerInfo();
         }
         super.onClick(param1);
      }
      
      private function showPlayerInfo() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         if(_loc1_.msgLocation == IngameMessageLocation.OUTBOX)
         {
            _loc2_ = _loc1_.toPlayerId;
         }
         else if(_loc1_.msgLocation == IngameMessageLocation.INBOX)
         {
            _loc2_ = _loc1_.fromPlayerId;
         }
         if(_loc2_ != -1)
         {
            layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(_loc2_));
         }
      }
      
      protected function onClickIgnoreBtn() : void
      {
         if(!this.readContainer.btn_ignore.enabled)
         {
            return;
         }
         this.readContainer.btn_ignore.enableButton = false;
         var _loc1_:Object = new Object();
         var _loc2_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         _loc1_.IPID = _loc2_.fromPlayerId;
         _loc1_.IGN = true;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SIgnorePlayerVO(_loc1_));
      }
      
      protected function onClickAnswerBtn() : void
      {
         this.answerMessageSignal.signal(_params as int);
      }
      
      protected function onClickDeleteButton() : void
      {
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         var _loc2_:int = _loc1_.msgId;
         GalaxyModel.messageData.requestDeleting(_loc2_);
         this.messageDeletedSignal.signal();
      }
      
      private function parseMessageVO() : void
      {
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         if(_loc1_.msgType == IngameMessageType.TEXTIDMESSAGE)
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_headline,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
            this.readContainer.btn_ignore.visible = false;
            this.readContainer.btn_sender.visible = false;
            textfieldManager.saveAndSetText(this.readContainer.txt_sender,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
         }
         else
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_headline,Constants_XML_Ids.MAILMENU_TITLE_PANEL_PLAYERMESSAGE);
            this.readContainer.btn_ignore.visible = true;
            this.readContainer.btn_sender.visible = true;
            this.readContainer.txt_sender.text = "";
         }
         if(_loc1_.msgLocation == IngameMessageLocation.OUTBOX)
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_sender_title,Constants_XML_Ids.MAILMENU_COPY_RECEIVER);
            textfieldManager.registerTextField(this.readContainer.btn_sender.textField,new TextVO(_loc1_.toPlayerName));
            this.readContainer.btn_answer.visible = false;
         }
         else
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_sender_title,Constants_XML_Ids.MAILMENU_COPY_SENDER);
            textfieldManager.registerTextField(this.readContainer.btn_sender.textField,new TextVO(_loc1_.fromPlayerName));
            this.readContainer.btn_answer.visible = true;
         }
         if(_loc1_.msgType == IngameMessageType.ALLIANCECIRCUALMESSAGE)
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_subject,Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_MAIL,[_loc1_.msgSubject]);
         }
         else if(_loc1_.msgType == IngameMessageType.TEXTIDMESSAGE)
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_subject,Constants_XML_Ids.MAILMENU_TITLE_TEXTIDMESSAGE + _loc1_.msgText);
         }
         else
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_subject,_loc1_.msgSubject);
         }
         if(_loc1_.msgType == IngameMessageType.TEXTIDMESSAGE)
         {
            textfieldManager.saveAndSetText(this.readContainer.txt_message,Constants_XML_Ids.MAILMENU_COPY_TEXTIDMESSAGE + _loc1_.msgText);
         }
         else
         {
            textfieldManager.setText(this.readContainer.txt_message,TextValide.parseChatJSONMessage(_loc1_.msgText),false);
         }
         textfieldManager.setText(this.readContainer.txt_date,_loc1_.sendDate + " | " + _loc1_.sendTime,false);
         if(_loc1_.fromPlayerId == -1)
         {
            this.readContainer.btn_answer.enableButton = false;
            this.readContainer.btn_sender.enableButton = false;
         }
         else
         {
            this.readContainer.btn_answer.enableButton = true;
            this.readContainer.btn_sender.enableButton = true;
         }
      }
      
      private function onIgnoreListChanged() : void
      {
         GalaxyModel.messageData.ignoredListChangedSignal.remove(this.onIgnoreListChanged);
         var _loc1_:MessageVO = GalaxyModel.messageData.getMessageVObyId(_params as int);
         this.readContainer.btn_ignore.enableButton = !GalaxyModel.messageData.isPlayerIgnored(_loc1_.fromPlayerId);
      }
      
      public function get readContainer() : GalaxyMessageInbox_Read
      {
         return disp as GalaxyMessageInbox_Read;
      }
   }
}

