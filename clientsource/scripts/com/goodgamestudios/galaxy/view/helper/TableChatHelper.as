package com.goodgamestudios.galaxy.view.helper
{
   import com.adobe.utils.StringUtil;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceSendChatMessageVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceChatMessageVO;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   
   public class TableChatHelper extends ChatHelper
   {
      
      public static const ADMIN_MSG:int = -100;
      
      private static const MAX_MESSAGES_IN_VIEW:int = 10;
      
      private static const LEFT_MARGIN:int = 2;
      
      public var defNameColor:uint = 16777215;
      
      public var defMsgColor:uint = 16777215;
      
      protected var _nameFields:Vector.<AllianceChatMessageName>;
      
      protected var _msgFields:Vector.<AllianceChatMessageItem>;
      
      public var chatWidth:int = -1;
      
      public function TableChatHelper(param1:MovieClip)
      {
         super(param1);
         chatcomponent.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
         chatslider.stepSize = 2;
         chatslider.setSliderPosition(0,100,100);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ENTER)
         {
            this.onSendMsg();
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target == chatcomponent.btn_chatenter)
         {
            this.onSendMsg();
         }
      }
      
      override public function onSendMsg() : void
      {
         var _loc1_:String = null;
         if(chatcomponent.txt_chatmsg.text.length > 0)
         {
            _loc1_ = TextValide.getCleanChatText(chatcomponent.txt_chatmsg.text);
            _loc1_ = _loc1_.replace("\n","").replace("\r","");
            if(!this.isTextEmpty(_loc1_))
            {
               if(_loc1_.length > 0)
               {
                  GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceSendChatMessageVO({"MSG":_loc1_}));
                  this.resetTextInput();
               }
            }
            else
            {
               this.resetTextInput();
            }
         }
      }
      
      private function resetTextInput() : void
      {
         chatcomponent.txt_chatmsg.text = "";
      }
      
      private function isTextEmpty(param1:String) : Boolean
      {
         var _loc2_:String = param1;
         _loc2_ = StringUtil.trim(_loc2_);
         return _loc2_.length == 0;
      }
      
      public function onAddMsg(param1:Vector.<AllianceChatMessageVO>) : void
      {
         var _loc2_:AllianceChatMessageVO = null;
         var _loc3_:String = null;
         var _loc4_:AllianceChatMessageName = null;
         var _loc5_:AllianceChatMessageItem = null;
         var _loc6_:TextFormat = null;
         if(!param1)
         {
            return;
         }
         this.unregisterTextFieldsAndClearChatHolder();
         if(param1.length <= MAX_MESSAGES_IN_VIEW)
         {
            enableSliderButtons(false);
         }
         else
         {
            enableSliderButtons(true);
         }
         for each(_loc2_ in param1)
         {
            _loc3_ = TextValide.parseChatMessage(_loc2_.msgText);
            _loc4_ = new AllianceChatMessageName();
            _loc5_ = new AllianceChatMessageItem();
            this.textfieldManager.setText(_loc4_.txt_msg,_loc2_.sender + " / " + _loc2_.dateString + " <<");
            this.textfieldManager.setText(_loc5_.txt_msg,_loc3_,false);
            _loc4_.txt_msg.mouseWheelEnabled = false;
            _loc5_.txt_msg.mouseWheelEnabled = false;
            _loc4_.txt_msg.width = _loc4_.txt_msg.textWidth + 5 < this.chatWidth || this.chatWidth == -1 ? _loc4_.txt_msg.textWidth + 5 : this.chatWidth;
            _loc4_.txt_msg.height = _loc4_.txt_msg.textHeight + 3;
            _loc6_ = _loc5_.txt_msg.defaultTextFormat;
            _loc6_.indent = _loc4_.txt_msg.width - LEFT_MARGIN;
            _loc6_.leftMargin = LEFT_MARGIN;
            _loc5_.txt_msg.setTextFormat(_loc6_);
            if(_loc2_.sender == GalaxyModel.userData.userName)
            {
               _loc4_.txt_msg.textColor = this.defNameColor;
            }
            else
            {
               _loc4_.txt_msg.textColor = 6004190;
            }
            _loc5_.txt_msg.textColor = this.defMsgColor;
            _loc5_.txt_msg.width = chatcomponent.mc_mask.width;
            _loc5_.txt_msg.wordWrap = true;
            _loc5_.txt_msg.height = _loc5_.txt_msg.textHeight + 5;
            _loc5_.y = _loc4_.y = chatcomponent.mc_textHolder.height + 2.5;
            chatcomponent.mc_textHolder.addChild(_loc5_);
            chatcomponent.mc_textHolder.addChild(_loc4_);
            chatHeight = chatcomponent.mc_textHolder.height;
         }
         scrollToEnd();
         chatslider.setSliderPosition(0,100,100);
      }
      
      override public function init() : void
      {
         chatcomponent.txt_chatmsg.maxChars = SharedConstants.CHAT_MESSAGES_MAX_LENGTH;
         super.init();
      }
      
      private function unregisterTextFieldsAndClearChatHolder() : void
      {
         var _loc1_:AllianceChatMessageName = null;
         var _loc2_:AllianceChatMessageItem = null;
         for each(_loc1_ in this._nameFields)
         {
            this.textfieldManager.unregisterTextField(_loc1_.txt_msg);
            if(_loc1_.parent)
            {
               chatcomponent.mc_textHolder.removeChild(_loc1_);
            }
         }
         for each(_loc2_ in this._msgFields)
         {
            this.textfieldManager.unregisterTextField(_loc2_.txt_msg);
            if(_loc2_.parent)
            {
               chatcomponent.mc_textHolder.removeChild(_loc2_);
            }
         }
         this._nameFields = new Vector.<AllianceChatMessageName>();
         this._msgFields = new Vector.<AllianceChatMessageItem>();
         chatcomponent.mc_textHolder.clear();
      }
      
      override public function destroy() : void
      {
         chatcomponent.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
         super.destroy();
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

