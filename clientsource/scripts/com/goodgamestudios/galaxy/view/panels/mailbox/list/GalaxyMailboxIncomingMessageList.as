package com.goodgamestudios.galaxy.view.panels.mailbox.list
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.MessageScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmall;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   
   public class GalaxyMailboxIncomingMessageList extends AbstractMailboxGalaxyMessageList
   {
      
      private var messageSelectBox:GalaxyComboboxComponentSmall;
      
      public function GalaxyMailboxIncomingMessageList(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         messageListComponent = new ItemScrollList(messageList.mc_itemContainer,messageList);
         messageListComponent.hideButtons = false;
         messageListComponent.scrollStep = SCROLLSTEP;
         messageListComponent.scrollItemClass = GalaxyMailboxIncomingMessageListItem;
         this.messageSelectBox = new GalaxyComboboxComponentSmall(messageList.listselection,"",1,16,16,226,true);
         this.messageSelectBox.labelTextVO = LocalizationVO;
         this.initMessageSelectBox();
         this.messageSelectBox.setTooltip(Constants_XML_Ids.MAILMENU_TT_SHOW_MESSAGES);
      }
      
      override public function addEventsOnShow() : void
      {
         this.messageSelectBox.comboboxSelectItemSignal.add(this.onItemSelected);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.messageSelectBox.comboboxSelectItemSignal.remove(this.initList);
         super.removeEventsOnHide();
      }
      
      private function initMessageSelectBox() : void
      {
         var _loc1_:Object = {
            "label":Constants_XML_Ids.MAILMENU_COPY_DD_ALLMESSAGES,
            "data":{"type":[IngameMessageType.PLAYERMESSAGE,IngameMessageType.ALLIANCEINVITEMESSAGE,IngameMessageType.ALLIANCEMEMBERSHIPREQUESTDECLINED,IngameMessageType.ALLIANCEMEMBERSHIPREQUEST,IngameMessageType.ALLIANCEMEMBERKICKEDMESSAGE,IngameMessageType.ALLIANCECIRCUALMESSAGE,IngameMessageType.ALLIANCEMEMBERSHIPREQUESTACCEPTED,IngameMessageType.BATTLELOG,IngameMessageType.RESOURCESENDMESSAGE,IngameMessageType.TEXTIDMESSAGE]}
         };
         this.messageSelectBox.addItem(_loc1_);
         _loc1_ = {
            "label":Constants_XML_Ids.MAILMENU_COPY_DD_PLAYERONLY,
            "data":{"type":[IngameMessageType.PLAYERMESSAGE]}
         };
         this.messageSelectBox.addItem(_loc1_);
         _loc1_ = {
            "label":Constants_XML_Ids.MAILMENU_COPY_DD_ALLIANCEONLY,
            "data":{"type":[IngameMessageType.ALLIANCEINVITEMESSAGE,IngameMessageType.ALLIANCEMEMBERSHIPREQUESTDECLINED,IngameMessageType.ALLIANCEMEMBERSHIPREQUEST,IngameMessageType.ALLIANCEMEMBERKICKEDMESSAGE,IngameMessageType.ALLIANCECIRCUALMESSAGE,IngameMessageType.ALLIANCEMEMBERSHIPREQUESTACCEPTED]}
         };
         this.messageSelectBox.addItem(_loc1_);
         _loc1_ = {
            "label":Constants_XML_Ids.MAILMENU_COPY_DD_SYSTEMONLY,
            "data":{"type":[IngameMessageType.BATTLELOG,IngameMessageType.RESOURCESENDMESSAGE,IngameMessageType.TEXTIDMESSAGE]}
         };
         this.messageSelectBox.addItem(_loc1_);
         this.messageSelectBox.selectItemIndex(0);
      }
      
      private function onItemSelected(param1:int) : void
      {
         this.initList();
      }
      
      override protected function initList() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         super.initList();
         var _loc1_:Vector.<MessageVO> = new Vector.<MessageVO>();
         if(this.messageSelectBox.selectedData.type is Array)
         {
            _loc2_ = this.messageSelectBox.selectedData.type;
            for each(_loc3_ in _loc2_)
            {
               _loc1_ = _loc1_.concat(GalaxyModel.messageData.getInboxListByMsgType(_loc3_));
            }
         }
         _loc1_.sort(this.sortOnDate);
         this.parseMessageList(_loc1_);
         messageListComponent.initList(0);
      }
      
      private function parseMessageList(param1:Vector.<MessageVO>) : void
      {
         var _loc3_:MessageVO = null;
         var _loc4_:MessageScrollItemVO = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            _loc4_ = new MessageScrollItemVO();
            _loc4_.messageVO = _loc3_;
            messageListComponent.pushContent(_loc4_);
            _loc2_++;
         }
      }
      
      private function sortOnDate(param1:MessageVO, param2:MessageVO) : Number
      {
         if(param1.secondSinceSend > param2.secondSinceSend)
         {
            return 1;
         }
         if(param1.secondSinceSend < param2.secondSinceSend)
         {
            return -1;
         }
         return 0;
      }
   }
}

