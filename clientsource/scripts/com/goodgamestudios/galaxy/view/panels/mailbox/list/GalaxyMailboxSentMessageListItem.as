package com.goodgamestudios.galaxy.view.panels.mailbox.list
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.message.MessageScrollItemVO;
   import flash.display.MovieClip;
   
   public class GalaxyMailboxSentMessageListItem extends GalaxyScrollItem
   {
      
      public function GalaxyMailboxSentMessageListItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
         this.item.txt_sender.mouseEnabled = this.item.txt_date.mouseEnabled = false;
         this.item.btn_mark.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_MARK;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:MessageScrollItemVO = scrollItemVO as MessageScrollItemVO;
         textfieldManager.setText(this.item.txt_sender,_loc1_.messageVO.toPlayerName);
         textfieldManager.saveAndSetText(this.item.txt_subject,_loc1_.messageVO.msgSubject);
         textfieldManager.setText(this.item.txt_date,_loc1_.messageVO.sendDate + " | " + _loc1_.messageVO.sendTime);
         this.item.unreadLayer.visible = false;
      }
      
      override protected function onActiveStateChange() : void
      {
         this.item.btn_mark.isSelected = isActive;
         this.item.btn_mark.toolTipText = isActive ? Constants_XML_Ids.MAILMENU_TT_MESSAGE_MARK_UNDO : Constants_XML_Ids.MAILMENU_TT_MESSAGE_MARK;
      }
      
      public function get item() : GalaxyMessageInbox_MessageListItem
      {
         return disp as GalaxyMessageInbox_MessageListItem;
      }
   }
}

