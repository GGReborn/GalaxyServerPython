package com.goodgamestudios.galaxy.view.panels.mailbox.list
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageLocation;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.MessageScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   
   public class GalaxyMailboxSentMessageList extends AbstractMailboxGalaxyMessageList
   {
      
      public function GalaxyMailboxSentMessageList(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function setTexts() : void
      {
         textfieldManager.saveAndSetText(messageList.txt_title_date,GenericTextIds.COMMON_DATE);
         textfieldManager.saveAndSetText(messageList.txt_title_sender,Constants_XML_Ids.MAILMENU_COPY_RECEIVER);
         textfieldManager.saveAndSetText(messageList.txt_title_subject,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
      }
      
      override protected function init() : void
      {
         super.init();
         messageListComponent = new ItemScrollList(messageList.mc_itemContainer,messageList);
         messageListComponent.scrollStep = SCROLLSTEP;
         messageListComponent.hideButtons = false;
         messageListComponent.scrollItemClass = GalaxyMailboxSentMessageListItem;
         messageList.listselection.visible = false;
      }
      
      override protected function initList() : void
      {
         var _loc3_:MessageVO = null;
         var _loc4_:MessageScrollItemVO = null;
         super.initList();
         var _loc1_:Vector.<MessageVO> = GalaxyModel.messageData.getInboxListByLocationType(IngameMessageLocation.OUTBOX);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_];
            _loc4_ = new MessageScrollItemVO();
            _loc4_.messageVO = _loc3_;
            messageListComponent.pushContent(_loc4_);
            _loc2_++;
         }
         messageListComponent.initList(0);
      }
   }
}

