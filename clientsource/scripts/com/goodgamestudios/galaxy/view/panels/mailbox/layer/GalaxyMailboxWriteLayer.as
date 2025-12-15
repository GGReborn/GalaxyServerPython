package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.adobe.utils.StringUtil;
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.commandVO.messages.C2SSendMessageVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.DisplayObject;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxyMailboxWriteLayer extends GalaxyCategorySubLayer
   {
      
      private const SMARTFOX_TEXTBUFFER:int = 10;
      
      private const MAX_QUOTE_TEXT_LENGTH:int = 150;
      
      private var defaultReceiverText:String;
      
      private var defaultMessageText:String;
      
      private var defaultSubjectText:String;
      
      public var closeLayerSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyMailboxWriteLayer(param1:DisplayObject)
      {
         super(param1);
         this.defaultReceiverText = GalaxyModel.languageData.getTextById(Constants_XML_Ids.MAILMENU_COPY_RECEIVER);
         this.defaultMessageText = GalaxyModel.languageData.getTextById(Constants_XML_Ids.MAILMENU_COPY_MESSAGETEXT_FIELD);
         this.defaultSubjectText = GalaxyModel.languageData.getTextById(Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
      }
      
      override protected function init() : void
      {
         this.limitCharsOfTxtFields();
         super.init();
      }
      
      override public function show() : void
      {
         this.clearTextFields();
         this.parseParams();
         this.setSendBtn();
         textfieldManager.saveAndSetText(this.writeContainer.txt_receiver_title,Constants_XML_Ids.MAILMENU_COPY_RECEIVER);
         textfieldManager.saveAndSetText(this.writeContainer.txt_headline,Constants_XML_Ids.USERINFO_COPY_MESSAGE_SEND);
         textfieldManager.saveAndSetText(this.writeContainer.txt_subject_title,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
         textfieldManager.saveAndSetText(this.writeContainer.btn_cancel_message.textField,GenericTextIds.BUTTON_CANCEL);
         textfieldManager.saveAndSetText(this.writeContainer.btn_send.textField,Constants_XML_Ids.MAILMENU_BTN_SEND);
         this.writeContainer.btn_cancel_message.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.writeContainer.btn_back.toolTipText = GenericTextIds.BUTTON_GOBACK;
         this.writeContainer.txt_message.type = TextFieldType.INPUT;
         this.writeContainer.txt_receiver.type = TextFieldType.INPUT;
         this.writeContainer.txt_subject.type = TextFieldType.INPUT;
         this.writeContainer.txt_subject.maxChars = Constants_Basic.SUBJECT_MAX_CHARS;
         super.show();
      }
      
      override public function addEventsOnShow() : void
      {
         this.writeContainer.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.writeContainer.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         this.writeContainer.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.writeContainer.stage.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.writeContainer.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.writeContainer.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         this.writeContainer.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.writeContainer.stage.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
      }
      
      protected function parseParams() : void
      {
         var _loc4_:MessageVO = null;
         var _loc5_:* = null;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         if(Boolean(_params) && Boolean(_params[0]))
         {
            _loc4_ = GalaxyModel.messageData.getMessageVObyId(_params[0] as int);
            textfieldManager.setText(this.writeContainer.txt_receiver,_loc4_.fromPlayerName,false);
            textfieldManager.saveAndSetText(this.writeContainer.txt_subject,_params[1] ? "Re: " + _loc4_.msgSubject : _loc4_.msgSubject);
            _loc5_ = "";
            _loc6_ = _loc4_.msgText;
            if(_loc6_)
            {
               _loc6_ = this.skipTextOnWordEnd(_loc6_,this.MAX_QUOTE_TEXT_LENGTH);
               _loc7_ = TextValide.parseChatJSONMessage(_loc6_).split("\r");
               _loc5_ += "\n\n";
               for each(_loc8_ in _loc7_)
               {
                  _loc5_ += "- " + _loc8_ + "\n";
               }
            }
            textfieldManager.setText(this.writeContainer.txt_message,_loc5_,false);
         }
         var _loc1_:Date = new Date();
         var _loc2_:String = TimeStringHelper.getDateToString(_loc1_.time,TimeStringHelper.DATE_TIMEOCLOCK_FORMAT_ADVANCED,GalaxyModel.languageData.getTextById);
         var _loc3_:String = TimeStringHelper.getDateToString(_loc1_.time,TimeStringHelper.DATE_DAY_FORMAT,GalaxyModel.languageData.getTextById);
         textfieldManager.setText(this.writeContainer.txt_date,_loc3_ + " // " + _loc2_,false);
      }
      
      private function skipTextOnWordEnd(param1:String, param2:Number) : String
      {
         if(param1.length <= param2)
         {
            return param1;
         }
         var _loc3_:int = int(param1.indexOf(" ",param2));
         if(_loc3_ > param2 + 10)
         {
            _loc3_ = int(param1.indexOf(" ",param2));
         }
         var _loc4_:String = param1.substring(0,_loc3_);
         return _loc4_ + "[...]";
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.writeContainer.btn_send:
               this.onSendBtnClick();
               break;
            case this.writeContainer.btn_back:
            case this.writeContainer.btn_cancel_message:
               this.clearTextFields();
               this.closeLayerSignal.signal();
         }
         super.onClick(param1);
         this.setSendBtn();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         this.setSendBtn();
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         this.setSendBtn();
      }
      
      protected function onFocusIn(param1:FocusEvent) : void
      {
         switch(param1.target)
         {
            case this.writeContainer.txt_message:
               textfieldManager.setText(this.writeContainer.txt_message,this.writeContainer.txt_message.text == this.defaultMessageText ? "" : this.writeContainer.txt_message.text,false);
               break;
            case this.writeContainer.txt_receiver:
               textfieldManager.setText(this.writeContainer.txt_receiver,this.writeContainer.txt_receiver.text == this.defaultReceiverText ? "" : this.writeContainer.txt_receiver.text,false);
               break;
            case this.writeContainer.txt_subject:
               textfieldManager.setText(this.writeContainer.txt_subject,this.writeContainer.txt_subject.text == this.defaultSubjectText ? "" : this.writeContainer.txt_subject.text,false);
         }
         this.setSendBtn();
      }
      
      protected function onFocusOut(param1:FocusEvent) : void
      {
         switch(param1.target)
         {
            case this.writeContainer.txt_message:
               textfieldManager.setText(this.writeContainer.txt_message,StringUtil.trim(this.writeContainer.txt_message.text) == "" ? this.defaultMessageText : this.writeContainer.txt_message.text,false);
               break;
            case this.writeContainer.txt_receiver:
               textfieldManager.setText(this.writeContainer.txt_receiver,StringUtil.trim(this.writeContainer.txt_receiver.text) == "" ? this.defaultReceiverText : this.writeContainer.txt_receiver.text,false);
               break;
            case this.writeContainer.txt_subject:
               textfieldManager.setText(this.writeContainer.txt_subject,StringUtil.trim(this.writeContainer.txt_subject.text) == "" ? this.defaultSubjectText : this.writeContainer.txt_subject.text,false);
         }
         this.setSendBtn();
      }
      
      private function limitCharsOfTxtFields() : void
      {
         this.writeContainer.txt_receiver.maxChars = BasicConstants.USERNAME_MAX_LENGTH;
         this.writeContainer.txt_message.maxChars = SharedConstants.MESSAGE_MAX_CONTENT_LENGTH;
         this.writeContainer.txt_subject.maxChars = SharedConstants.MESSAGE_MAX_SUBJECT_LENGTH;
      }
      
      private function clearTextFields() : void
      {
         textfieldManager.saveAndSetText(this.writeContainer.txt_receiver,"");
         this.writeContainer.txt_receiver.text = this.defaultReceiverText;
         this.writeContainer.txt_subject.text = this.defaultSubjectText;
         this.writeContainer.txt_message.text = this.defaultMessageText;
         this.writeContainer.txt_receiver.type = TextFieldType.INPUT;
         this.writeContainer.txt_subject.type = TextFieldType.INPUT;
         this.writeContainer.txt_receiver.selectable = true;
      }
      
      protected function onSendBtnClick() : void
      {
         if(this.isSendable())
         {
            this.sendMessageVO();
         }
      }
      
      private function setSendBtn() : void
      {
         if(this.isSendable())
         {
            this.writeContainer.btn_send.enableButton = true;
         }
         else
         {
            this.writeContainer.btn_send.enableButton = false;
         }
      }
      
      protected function isSendable() : Boolean
      {
         if(!this.checkUserName())
         {
            this.writeContainer.btn_send.toolTipText = Constants_XML_Ids.MAILMENU_TT_RECEIVER_MISSING;
            return false;
         }
         if(!this.checkMessageText())
         {
            this.writeContainer.btn_send.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGETEXT_MISSING;
            return false;
         }
         this.writeContainer.btn_send.toolTipText = Constants_XML_Ids.MAILMENU_BTN_SEND;
         return true;
      }
      
      private function checkSubjectText() : Boolean
      {
         if(this.writeContainer.txt_subject.text == "")
         {
            return true;
         }
         return TextValide.isSmartFoxValide(this.writeContainer.txt_subject.text);
      }
      
      private function checkMessageText() : Boolean
      {
         var _loc1_:String = TextValide.getValideSmartFoxJSONTextMessage(this.writeContainer.txt_message.text);
         if(_loc1_.length >= SharedConstants.MESSAGE_MAX_CONTENT_LENGTH - this.SMARTFOX_TEXTBUFFER)
         {
            this.writeContainer.txt_message.maxChars = this.writeContainer.txt_message.length;
         }
         else
         {
            this.writeContainer.txt_message.maxChars = SharedConstants.MESSAGE_MAX_CONTENT_LENGTH;
         }
         if(this.writeContainer.txt_message.text == this.defaultMessageText || _loc1_ == "")
         {
            return false;
         }
         return true;
      }
      
      private function checkUserName() : Boolean
      {
         if(this.writeContainer.txt_receiver.text.length < BasicConstants.USERNAME_MIN_LENGTH || this.writeContainer.txt_receiver.text.length > BasicConstants.USERNAME_MAX_LENGTH)
         {
            return false;
         }
         if(this.writeContainer.txt_receiver.text == this.defaultReceiverText)
         {
            return false;
         }
         if(!TextValide.isUsernameValide(this.writeContainer.txt_receiver.text))
         {
            return false;
         }
         return true;
      }
      
      private function sendMessageVO() : void
      {
         var _loc1_:String = TextValide.getValideSmartFoxJSONTextMessage(this.writeContainer.txt_receiver.text);
         var _loc2_:String = this.writeContainer.txt_subject.text == "" ? this.defaultSubjectText : this.writeContainer.txt_subject.text;
         _loc2_ = TextValide.getValideSmartFoxJSONTextMessage(_loc2_);
         var _loc3_:String = TextValide.getValideSmartFoxJSONTextMessage(this.writeContainer.txt_message.text);
         var _loc4_:Object = new Object();
         _loc4_.RN = _loc1_;
         _loc4_.MH = _loc2_;
         _loc4_.MTXT = _loc3_;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SSendMessageVO(_loc4_));
      }
      
      public function get writeContainer() : GalaxyMessageInbox_Write
      {
         return disp as GalaxyMessageInbox_Write;
      }
   }
}

