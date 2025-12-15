package com.goodgamestudios.galaxy.view.panels.mailbox.list
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.message.MessageScrollItemVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class AbstractMailboxGalaxyMessageList extends GalaxyCategorySubLayer
   {
      
      public static const SCROLLSTEP:int = 3;
      
      protected var messageListComponent:ItemScrollList;
      
      public var readMessageSignal:IntSignal = new IntSignal();
      
      public var writeMessageSignal:NoneValueSignal = new NoneValueSignal();
      
      public function AbstractMailboxGalaxyMessageList(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.messageList.btn_delete.toolTipText = Constants_XML_Ids.BUTTON_DELETE;
         this.messageList.btn_write.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_SEND;
         this.messageList.btn_markall.toolTipText = Constants_XML_Ids.MAILMENU_TT_MSG_MARKALL;
      }
      
      override public function show() : void
      {
         this.initList();
         this.setTexts();
         this.setToolTips();
         super.show();
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.messageData.messageListChangedSignal.add(this.initList);
         this.messageListComponent.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.messageData.messageListChangedSignal.remove(this.initList);
         this.messageListComponent.removeEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.messageListComponent.remove();
         super.destroy();
      }
      
      protected function initList() : void
      {
         this.messageListComponent.clear();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.messageList.btn_delete:
               this.onClickDeleteButton();
               break;
            case this.messageList.btn_markall:
               this.onClickMarkAllButton();
               break;
            case this.messageList.btn_write:
               this.writeMessageSignal.signal();
         }
         super.onClick(param1);
      }
      
      protected function onClickMarkAllButton() : void
      {
         var _loc4_:int = 0;
         var _loc5_:ScrollItemVO = null;
         var _loc6_:int = 0;
         var _loc1_:Vector.<ScrollItemVO> = this.messageListComponent.voList;
         var _loc2_:int = Math.min(this.messageListComponent.currentStartIndex + this.messageListComponent.itemsVisibleAtOnce,_loc1_.length);
         var _loc3_:Boolean = true;
         _loc4_ = this.messageListComponent.currentStartIndex;
         while(_loc4_ < _loc2_)
         {
            if(_loc3_ && !this.messageListComponent.isItemActive(_loc4_))
            {
               _loc3_ = false;
               break;
            }
            _loc4_++;
         }
         _loc4_ = this.messageListComponent.currentStartIndex;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = _loc1_[_loc4_];
            _loc6_ = _loc5_.id;
            this.messageListComponent.setActiveItemVO(_loc6_,!_loc3_,true);
            _loc4_++;
         }
         this.messageList.btn_markall.toolTipText = _loc3_ ? Constants_XML_Ids.MAILMENU_TT_MSG_MARKALL : Constants_XML_Ids.MAILMENU_TT_MESSAGE_MARK_ALL_UNDO;
      }
      
      protected function onClickDeleteButton() : void
      {
         var _loc2_:ScrollItemVO = null;
         var _loc3_:int = 0;
         var _loc1_:Vector.<ScrollItemVO> = this.messageListComponent.voList;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.active)
            {
               _loc3_ = (_loc2_ as MessageScrollItemVO).messageVO.msgId;
               GalaxyModel.messageData.requestDeleting(_loc3_);
            }
         }
         this.initList();
      }
      
      protected function setToolTips() : void
      {
         this.messageList.mc_itemContainer.btn_down.toolTipText = Constants_XML_Ids.MAILMENU_TT_BTN_DOWN;
         this.messageList.mc_itemContainer.btn_up.toolTipText = Constants_XML_Ids.MAILMENU_TT_BTN_UP;
      }
      
      protected function setTexts() : void
      {
         textfieldManager.saveAndSetText(this.messageList.txt_title_date,GenericTextIds.COMMON_DATE);
         textfieldManager.saveAndSetText(this.messageList.txt_title_sender,Constants_XML_Ids.MAILMENU_COPY_SENDER);
         textfieldManager.saveAndSetText(this.messageList.txt_title_subject,Constants_XML_Ids.MAILMENU_COPY_SUBJECT);
      }
      
      private function onScrollItemClick(param1:ScrollItemEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.originTarget is CheckBoxButton)
         {
            (param1.originTarget as CheckBoxButton).toggleSelected();
            this.messageListComponent.setActiveItemVO(param1.scrollItem.scrollItemVO.id,(param1.originTarget as CheckBoxButton).isSelected,true);
         }
         else
         {
            _loc2_ = (param1.scrollItem.scrollItemVO as MessageScrollItemVO).messageVO.msgId;
            this.readMessageSignal.signal(_loc2_);
         }
      }
      
      public function get messageList() : GalaxyMessageInbox_MessageList
      {
         return disp as GalaxyMessageInbox_MessageList;
      }
   }
}

