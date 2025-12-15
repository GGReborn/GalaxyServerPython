package com.goodgamestudios.galaxy.view.panels.mailbox
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageType;
   import com.goodgamestudios.galaxy.controller.commandVO.messages.C2SReadMessageVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySublayerPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxReadAllianceInviteLayer;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxReadAllianceKickLayer;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxReadAllianceMembershipRequest;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxReadLayer;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxReadResourceMessageLayer;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxWriteLayer;
   import com.goodgamestudios.galaxy.view.panels.mailbox.list.AbstractMailboxGalaxyMessageList;
   import com.goodgamestudios.galaxy.view.panels.mailbox.list.GalaxyMailboxIncomingMessageList;
   import com.goodgamestudios.galaxy.view.panels.mailbox.list.GalaxyMailboxSentMessageList;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyInboxPanel extends GalaxyCategorySublayerPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyInboxPanel";
      
      private var _currentMessageCategory:String;
      
      private const MAILBOX_CATEGORY_INCOMING_MAIL:String = "MAILBOX_CATEGORY_INCOMING_MAIL";
      
      private const MAILBOX_CATEGORY_WRITE:String = "MAILBOX_CATEGORY_WRITE";
      
      private const MAILBOX_CATEGORY_READ:String = "MAILBOX_CATEGORY_READ";
      
      private const MAILBOX_CATEGORY_SENT_MAIL:String = "MAILBOX_CATEGORY_SENT_MAIL";
      
      private const MAILBOX_CATEGORY_READ_ALLIANCE_INVITE:String = "MAILBOX_CATEGORY_READ_ALLIANCE_INVITE";
      
      private const MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST:String = "MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST";
      
      private const MAILBOX_CATEGORY_READ_ALLIANCE_KICK:String = "MAILBOX_CATEGORY_READ_ALLIANCE_KICK";
      
      private const MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED:String = "MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED";
      
      private const MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE:String = "MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE";
      
      public function GalaxyInboxPanel(param1:DisplayObject)
      {
         super(param1);
         index = GalaxyPanel.PANEL_INDEX_INBOX;
      }
      
      override protected function init() : void
      {
         super.init();
         _subLayer = new Dictionary();
         _subLayer[this.MAILBOX_CATEGORY_INCOMING_MAIL] = new GalaxyMailboxIncomingMessageList(this.inboxPanel.category_incoming_messages);
         _subLayer[this.MAILBOX_CATEGORY_SENT_MAIL] = new GalaxyMailboxSentMessageList(this.inboxPanel.category_outgoing_messages);
         _subLayer[this.MAILBOX_CATEGORY_WRITE] = new GalaxyMailboxWriteLayer(this.inboxPanel.category_write);
         _subLayer[this.MAILBOX_CATEGORY_READ] = new GalaxyMailboxReadLayer(this.inboxPanel.category_read);
         _subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE] = new GalaxyMailboxReadAllianceInviteLayer(this.inboxPanel.category_read_alliance_invite);
         _subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK] = new GalaxyMailboxReadAllianceKickLayer(this.inboxPanel.category_read_alliance_invite);
         _subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST] = new GalaxyMailboxReadAllianceMembershipRequest(this.inboxPanel.category_read_alliance_application);
         _subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED] = new GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer(this.inboxPanel.category_read_alliance_invite);
         _subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] = new GalaxyMailboxReadResourceMessageLayer(this.inboxPanel.category_read_resourcemessage);
         this._currentMessageCategory = this.MAILBOX_CATEGORY_INCOMING_MAIL;
         this.inboxPanel.category_read.txt_message.multiline = true;
         this.inboxPanel.category_read.txt_message.wordWrap = true;
         this.inboxPanel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.inboxPanel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.initButtonList();
         this.changeMessageCategory(this._currentMessageCategory);
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.inboxPanel.txt_headline,Constants_XML_Ids.MAILMENU_TITLE_MAILMENU);
         textFieldManager.saveAndSetText(this.inboxPanel.btn_incoming.textField,Constants_XML_Ids.MAILMENU_COPY_INBOX);
         textFieldManager.saveAndSetText(this.inboxPanel.btn_sent.textField,Constants_XML_Ids.MAILMENU_COPY_OUTBOX);
         if(GalaxyModel.messageData.notifications > 0)
         {
            this.requestMessageList();
         }
         layoutManager.lockScreens();
         this.updateCategoryButtons();
      }
      
      override public function addEventsOnShow() : void
      {
         (_subLayer[this.MAILBOX_CATEGORY_SENT_MAIL] as AbstractMailboxGalaxyMessageList).readMessageSignal.add(this.onReadMessage);
         (_subLayer[this.MAILBOX_CATEGORY_INCOMING_MAIL] as AbstractMailboxGalaxyMessageList).readMessageSignal.add(this.onReadMessage);
         (_subLayer[this.MAILBOX_CATEGORY_SENT_MAIL] as AbstractMailboxGalaxyMessageList).writeMessageSignal.add(this.onWriteMessage);
         (_subLayer[this.MAILBOX_CATEGORY_INCOMING_MAIL] as AbstractMailboxGalaxyMessageList).writeMessageSignal.add(this.onWriteMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ] as GalaxyMailboxReadLayer).answerMessageSignal.add(this.onAnswerMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ] as GalaxyMailboxReadLayer).messageDeletedSignal.add(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ] as GalaxyMailboxReadLayer).closeLayerSignal.add(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE] as GalaxyMailboxReadAllianceInviteLayer).messageDeletedSignal.add(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE] as GalaxyMailboxReadAllianceInviteLayer).closeLayerSignal.add(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK] as GalaxyMailboxReadAllianceKickLayer).messageDeletedSignal.add(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK] as GalaxyMailboxReadAllianceKickLayer).closeLayerSignal.add(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST] as GalaxyMailboxReadAllianceMembershipRequest).messageDeletedSignal.add(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST] as GalaxyMailboxReadAllianceMembershipRequest).closeLayerSignal.add(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED] as GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer).messageDeletedSignal.add(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED] as GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer).closeLayerSignal.add(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] as GalaxyMailboxReadResourceMessageLayer).messageDeletedSignal.add(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] as GalaxyMailboxReadResourceMessageLayer).closeLayerSignal.add(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] as GalaxyMailboxReadResourceMessageLayer).answerMessageSignal.add(this.onAnswerMessageResource);
         (_subLayer[this.MAILBOX_CATEGORY_WRITE] as GalaxyMailboxWriteLayer).closeLayerSignal.add(this.onReturnToOutbox);
         GalaxyModel.messageData.messageSentSignal.add(this.onSentMessage);
         GalaxyModel.messageData.newMessageNotificationSignal.add(this.onNewNotification);
         super.addEventsOnShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         layoutManager.unlockScreens();
      }
      
      override public function removeEventsOnHide() : void
      {
         (_subLayer[this.MAILBOX_CATEGORY_SENT_MAIL] as AbstractMailboxGalaxyMessageList).readMessageSignal.remove(this.onReadMessage);
         (_subLayer[this.MAILBOX_CATEGORY_INCOMING_MAIL] as AbstractMailboxGalaxyMessageList).readMessageSignal.remove(this.onReadMessage);
         (_subLayer[this.MAILBOX_CATEGORY_SENT_MAIL] as AbstractMailboxGalaxyMessageList).writeMessageSignal.remove(this.onWriteMessage);
         (_subLayer[this.MAILBOX_CATEGORY_INCOMING_MAIL] as AbstractMailboxGalaxyMessageList).writeMessageSignal.remove(this.onWriteMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] as GalaxyMailboxReadResourceMessageLayer).answerMessageSignal.remove(this.onAnswerMessageResource);
         (_subLayer[this.MAILBOX_CATEGORY_READ] as GalaxyMailboxReadLayer).closeLayerSignal.remove(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ] as GalaxyMailboxReadLayer).answerMessageSignal.remove(this.onAnswerMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ] as GalaxyMailboxReadLayer).messageDeletedSignal.remove(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE] as GalaxyMailboxReadAllianceInviteLayer).messageDeletedSignal.remove(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE] as GalaxyMailboxReadAllianceInviteLayer).closeLayerSignal.remove(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK] as GalaxyMailboxReadAllianceKickLayer).messageDeletedSignal.remove(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST] as GalaxyMailboxReadAllianceMembershipRequest).messageDeletedSignal.remove(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST] as GalaxyMailboxReadAllianceMembershipRequest).closeLayerSignal.remove(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED] as GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer).messageDeletedSignal.remove(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED] as GalaxyMailboxReadAllianceMemberShipRequestAcceptedLayer).closeLayerSignal.remove(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] as GalaxyMailboxReadResourceMessageLayer).messageDeletedSignal.remove(this.onDeletingMessage);
         (_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE] as GalaxyMailboxReadResourceMessageLayer).closeLayerSignal.remove(this.onReturnToInbox);
         (_subLayer[this.MAILBOX_CATEGORY_WRITE] as GalaxyMailboxWriteLayer).closeLayerSignal.remove(this.onReturnToOutbox);
         GalaxyModel.messageData.messageSentSignal.remove(this.onSentMessage);
         GalaxyModel.messageData.newMessageNotificationSignal.remove(this.onNewNotification);
         super.removeEventsOnHide();
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(this.MAILBOX_CATEGORY_INCOMING_MAIL,this.inboxPanel.btn_incoming));
         zSortButtonList.push(new SortButtonVO(this.MAILBOX_CATEGORY_SENT_MAIL,this.inboxPanel.btn_sent));
      }
      
      private function onReturnToOutbox() : void
      {
         this.changeMessageCategory(this.MAILBOX_CATEGORY_SENT_MAIL);
      }
      
      private function onReturnToInbox() : void
      {
         this.changeMessageCategory(this.MAILBOX_CATEGORY_INCOMING_MAIL);
      }
      
      private function onWriteMessage() : void
      {
         this.changeMessageCategory(this.MAILBOX_CATEGORY_WRITE);
      }
      
      private function onSentMessage() : void
      {
         this.requestMessageList();
         this.changeMessageCategory(this.MAILBOX_CATEGORY_INCOMING_MAIL);
      }
      
      private function onDeletingMessage() : void
      {
         this.changeMessageCategory(this.MAILBOX_CATEGORY_INCOMING_MAIL);
      }
      
      private function onAnswerMessage(param1:int) : void
      {
         this.changeMessageCategory(this.MAILBOX_CATEGORY_WRITE,param1,true);
      }
      
      private function onAnswerMessageResource(param1:int) : void
      {
         this.changeMessageCategory(this.MAILBOX_CATEGORY_WRITE,param1,false);
      }
      
      private function onReadMessage(param1:int) : void
      {
         if(!GalaxyModel.messageData.hasMsgText(param1))
         {
            GalaxyModel.messageData.txtMessageReceivedSignal.addOnce(this.onTextMessageReceived);
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SReadMessageVO({"MID":param1}));
         }
         else
         {
            this.showMessageByType(param1);
         }
      }
      
      private function onTextMessageReceived(param1:int) : void
      {
         GalaxyModel.messageData.txtMessageReceivedSignal.remove(this.onTextMessageReceived);
         this.showMessageByType(param1);
      }
      
      private function showMessageByType(param1:int) : void
      {
         var _loc2_:MessageVO = null;
         var _loc3_:Object = null;
         var _loc4_:GalaxyBattleLogData = null;
         _loc2_ = GalaxyModel.messageData.getMessageVObyId(param1);
         switch(_loc2_.msgType)
         {
            case IngameMessageType.ALLIANCEINVITEMESSAGE:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE,param1);
               break;
            case IngameMessageType.ALLIANCEMEMBERKICKEDMESSAGE:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK,param1);
               break;
            case IngameMessageType.ALLIANCEMEMBERSHIPREQUEST:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST,param1);
               break;
            case IngameMessageType.ALLIANCEMEMBERSHIPREQUESTACCEPTED:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED,param1);
               break;
            case IngameMessageType.RESOURCESENDMESSAGE:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE,param1);
               break;
            case IngameMessageType.BATTLELOG:
               _loc3_ = com.adobe.serialization.json.JSON.decode(_loc2_.msgText);
               _loc3_.IM = true;
               _loc4_ = new GalaxyBattleLogData();
               _loc4_.fightDate = _loc2_.sendDate;
               _loc4_.fightTime = _loc2_.sendTime;
               _loc4_.parseLog(_loc3_);
               CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_SHOW_BATTLE_REPORT,[_loc4_,true]);
               break;
            case IngameMessageType.TEXTIDMESSAGE:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ,param1);
               break;
            default:
               this.changeMessageCategory(this.MAILBOX_CATEGORY_READ,param1);
         }
      }
      
      private function onNewNotification() : void
      {
         this.requestMessageList();
      }
      
      private function requestMessageList() : void
      {
         GalaxyModel.messageData.requestMessageList();
      }
      
      private function updateCategoryButtons() : void
      {
         if(this._currentMessageCategory != this.MAILBOX_CATEGORY_INCOMING_MAIL && this._currentMessageCategory != this.MAILBOX_CATEGORY_SENT_MAIL)
         {
            this.inboxPanel.btn_incoming.visible = false;
            this.inboxPanel.btn_sent.visible = false;
            this.inboxPanel.bg.visible = false;
            this.inboxPanel.txt_headline.visible = false;
         }
         else
         {
            this.inboxPanel.btn_incoming.visible = true;
            this.inboxPanel.btn_sent.visible = true;
            this.inboxPanel.bg.visible = true;
            this.inboxPanel.txt_headline.visible = true;
         }
         zSortButtons(this.inboxPanel);
         setCategoryButtonToTop(this._currentMessageCategory,this.inboxPanel);
         this.inboxPanel.btn_incoming.isSelected = this._currentMessageCategory == this.MAILBOX_CATEGORY_INCOMING_MAIL;
         this.inboxPanel.btn_sent.isSelected = this._currentMessageCategory == this.MAILBOX_CATEGORY_SENT_MAIL;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(!isLocked && !(param1.target is BasicButton && !(param1.target as BasicButton).enabled))
         {
            switch(param1.target)
            {
               case this.inboxPanel.btn_incoming:
                  this.changeMessageCategory(this.MAILBOX_CATEGORY_INCOMING_MAIL);
                  break;
               case this.inboxPanel.btn_sent:
                  this.changeMessageCategory(this.MAILBOX_CATEGORY_SENT_MAIL);
                  break;
               case this.inboxPanel.btn_close:
               case this.inboxPanel.btn_ok:
                  this.hide();
                  break;
               case this.inboxPanel.btn_help:
                  showSimpleHelpDialog(NAME,this._currentMessageCategory);
            }
         }
      }
      
      override protected function showSublayer(param1:GalaxyCategorySubLayer, param2:Object) : void
      {
         hideAllSublayer();
         super.showSublayer(param1,param2);
      }
      
      private function changeMessageCategory(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         this._currentMessageCategory = param1;
         switch(this._currentMessageCategory)
         {
            case this.MAILBOX_CATEGORY_INCOMING_MAIL:
               changeCategory(this.MAILBOX_CATEGORY_INCOMING_MAIL);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_INCOMING_MAIL],null);
               break;
            case this.MAILBOX_CATEGORY_SENT_MAIL:
               changeCategory(this.MAILBOX_CATEGORY_SENT_MAIL);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_SENT_MAIL],null);
               break;
            case this.MAILBOX_CATEGORY_READ:
               changeCategory(this.MAILBOX_CATEGORY_READ);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_READ],param2);
               break;
            case this.MAILBOX_CATEGORY_WRITE:
               changeCategory(this.MAILBOX_CATEGORY_WRITE);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_WRITE],[param2,param3]);
               break;
            case this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE:
               changeCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_INVITE],param2);
               break;
            case this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK:
               changeCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_KICK],param2);
               break;
            case this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST:
               changeCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST],param2);
               break;
            case this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED:
               changeCategory(this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_READ_ALLIANCE_MEMBERSHIP_REQUEST_ACCEPTED],param2);
               break;
            case this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE:
               changeCategory(this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE);
               this.showSublayer(_subLayer[this.MAILBOX_CATEGORY_READ_RESOURCESENDMESSAGE],param2);
         }
         this.updateCategoryButtons();
         updateAllTextFields();
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      protected function get inboxPanel() : GalaxyInbox
      {
         return disp as GalaxyInbox;
      }
   }
}

