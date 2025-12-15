package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class AllianceChatLayerHelper extends GalaxyFlashUIComponent
   {
      
      private const RANGE_X:Number = 300;
      
      private var _initialX:Number;
      
      private var _isOpen:Boolean = false;
      
      private var _chatHelper:TableChatHelper;
      
      private var _hasNewMessages:Boolean = true;
      
      private var _newMsgBlinkTimer:Timer = new Timer(50);
      
      private var _activeBlinkFrame:int = 1;
      
      public function AllianceChatLayerHelper(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function get isOpen() : Boolean
      {
         return this._isOpen;
      }
      
      override protected function init() : void
      {
         super.init();
         GalaxyModel.chatData.allianceChatUpdateSignal.add(this.onMsgList);
         GalaxyModel.chatData.allianceChatSendMessageSuccessSignal.add(this.onMsgSendSuccess);
         this._chatHelper = new TableChatHelper(this.layer);
         this.layer.txt_chatmsg.maxChars = SharedConstants.CHAT_MESSAGES_MAX_LENGTH;
         this._chatHelper.init();
         this._chatHelper.defNameColor = 1224840;
         this._initialX = disp.x;
         this.layer.btn_send.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_CHAT_TEXT_SEND;
         textfieldManager.saveAndSetText(this.layer.txt_title,Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCECHAT);
         this.layer.btn_swap.notification.gotoAndStop(1);
         this.layer.btn_swap.arrow.gotoAndStop(1);
         if(!GalaxyModel.ownAllianceData.playerIsAllied)
         {
            this.disableChat();
         }
         else
         {
            this.enableChat();
         }
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.chatData.allianceChatUpdateSignal.add(this.onMsgList);
         GalaxyModel.chatData.allianceChatSendMessageSuccessSignal.add(this.onMsgSendSuccess);
         GalaxyModel.ownAllianceData.joinedAllianceSignal.add(this.onJoinAlliance);
         GalaxyModel.ownAllianceData.leftAllianceSignal.add(this.onLeaveAlliance);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.chatData.allianceChatUpdateSignal.remove(this.onMsgList);
         GalaxyModel.chatData.allianceChatSendMessageSuccessSignal.remove(this.onMsgSendSuccess);
         GalaxyModel.ownAllianceData.joinedAllianceSignal.remove(this.onJoinAlliance);
         GalaxyModel.ownAllianceData.leftAllianceSignal.remove(this.onLeaveAlliance);
         super.removeEventsOnDestroy();
      }
      
      private function onMsgSendSuccess() : void
      {
         this.layer.btn_send.enabled = true;
      }
      
      private function onJoinAlliance() : void
      {
         this.enableChat();
      }
      
      private function enableChat() : void
      {
         this.layer.btn_swap.enableButton = true;
         this.layer.btn_swap.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCECHAT_EXPAND;
      }
      
      private function onLeaveAlliance() : void
      {
         this.closeChat();
         this.disableChat();
      }
      
      private function disableChat() : void
      {
         this.closeChat();
         this.layer.btn_swap.enableButton = false;
         this.layer.btn_swap.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCECHAT;
      }
      
      private function onMsgList() : void
      {
         this._chatHelper.onAddMsg(GalaxyModel.chatData.chatMessages);
         this._chatHelper.chatslider.enableButtons();
         if(!this._hasNewMessages && !this._isOpen)
         {
            this._hasNewMessages = true;
            this._newMsgBlinkTimer = new Timer(100);
            this._newMsgBlinkTimer.addEventListener(TimerEvent.TIMER,this.blinkNewMsg);
            this._activeBlinkFrame = 1;
            this._newMsgBlinkTimer.start();
         }
      }
      
      private function blinkNewMsg(param1:TimerEvent) : void
      {
         this._activeBlinkFrame = this._activeBlinkFrame == 1 ? 2 : 1;
         this.layer.btn_swap.notification.gotoAndStop(this._activeBlinkFrame);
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
            case this.layer.btn_swap:
               this._isOpen = !this._isOpen;
               if(this._isOpen)
               {
                  this.openChat();
                  break;
               }
               this.closeChat();
               break;
            case this.layer.btn_send:
               if(this.layer.btn_send.enabled && this.layer.txt_chatmsg.text.length > 0)
               {
                  this.chatHelper.onSendMsg();
               }
         }
      }
      
      private function openChat() : void
      {
         GTweener.removeTweens(this.disp);
         this.layer.btn_swap.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCECHAT_COLLAPSE;
         this.onMsgList();
         GTweener.to(disp,0.5,{"x":this._initialX - this.RANGE_X});
         this._newMsgBlinkTimer.stop();
         this._newMsgBlinkTimer.removeEventListener(TimerEvent.TIMER,this.blinkNewMsg);
         this.layer.btn_swap.gotoAndStop(1);
         this.layer.btn_swap.notification.gotoAndStop(1);
         this._activeBlinkFrame = 1;
         this.layer.btn_swap.arrow.gotoAndStop(2);
      }
      
      private function closeChat() : void
      {
         GTweener.removeTweens(this.disp);
         GTweener.to(disp,0.5,{"x":this._initialX});
         this.layer.btn_swap.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_ALLIANCECHAT_EXPAND;
         this.layer.btn_swap.arrow.gotoAndStop(1);
         this._isOpen = false;
         this._hasNewMessages = false;
      }
      
      public function get layer() : ChatPanelLayer
      {
         return disp as ChatPanelLayer;
      }
      
      public function get chatHelper() : TableChatHelper
      {
         return this._chatHelper;
      }
   }
}

