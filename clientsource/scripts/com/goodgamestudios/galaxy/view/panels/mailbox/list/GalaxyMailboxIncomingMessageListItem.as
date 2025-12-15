package com.goodgamestudios.galaxy.view.panels.mailbox.list
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageType;
   import com.goodgamestudios.galaxy.factories.PVEStationNameGenerator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.message.MessageScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.message.MessageVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyMailboxIncomingMessageListItem extends GalaxyScrollItem
   {
      
      public function GalaxyMailboxIncomingMessageListItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
         this.item.txt_sender.mouseEnabled = this.item.txt_date.mouseEnabled = false;
         this.item.txt_subject.mouseEnabled = false;
         this.item.btn_mark.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_MARK;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:MessageScrollItemVO = scrollItemVO as MessageScrollItemVO;
         switch(_loc1_.messageVO.msgType)
         {
            case IngameMessageType.BATTLELOG:
               this.parseBattleLogItem(_loc1_.messageVO);
               break;
            case IngameMessageType.ALLIANCECIRCUALMESSAGE:
               textfieldManager.setText(this.item.txt_sender,_loc1_.messageVO.fromPlayerName);
               textfieldManager.saveAndSetText(this.item.txt_subject,Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_MAIL,[_loc1_.messageVO.msgSubject]);
               break;
            case IngameMessageType.TEXTIDMESSAGE:
               textfieldManager.saveAndSetText(this.item.txt_sender,Constants_XML_Ids.MAILMENU_TITLE_MESSAGE_SYSTEM);
               textfieldManager.saveAndSetText(this.item.txt_subject,_loc1_.messageVO.msgSubject);
               break;
            default:
               textfieldManager.setText(this.item.txt_sender,_loc1_.messageVO.fromPlayerName);
               textfieldManager.saveAndSetText(this.item.txt_subject,_loc1_.messageVO.msgSubject);
         }
         this.item.unreadLayer.visible = !_loc1_.messageVO.read;
         textfieldManager.setText(this.item.txt_date,_loc1_.messageVO.sendDate + " | " + _loc1_.messageVO.sendTime);
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         this.item.unreadLayer.visible = false;
         super.onMouseClick(param1);
      }
      
      private function parseBattleLogItem(param1:MessageVO) : void
      {
         var _loc8_:String = null;
         var _loc2_:Object = com.adobe.serialization.json.JSON.decode(param1.msgSubject);
         var _loc3_:int = int(_loc2_.WID);
         var _loc4_:int = int(_loc2_.AID);
         var _loc5_:Boolean = Boolean(_loc2_.R);
         var _loc6_:String = _loc2_.N;
         var _loc7_:int = int(_loc2_.SID);
         if(_loc6_ == "")
         {
            _loc6_ = PVEStationNameGenerator.instance().getName(_loc7_,_loc2_.BL);
         }
         if(GalaxyModel.userData.playerID != _loc4_)
         {
            if(_loc4_ != _loc3_)
            {
               _loc8_ = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_DEFENCE_VICTORY;
            }
            else
            {
               _loc8_ = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_DEFENCE_DEFEAT;
            }
         }
         else if(_loc4_ == _loc3_)
         {
            _loc8_ = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ATTACK_VICTORY;
         }
         else if(_loc5_)
         {
            _loc8_ = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ATTACK_RETREAT;
         }
         else
         {
            _loc8_ = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ATTACK_DEFEAT;
         }
         textfieldManager.saveAndSetText(this.item.txt_subject,_loc8_,[_loc6_]);
         if(param1.fromPlayerName == "")
         {
            textfieldManager.saveAndSetText(this.item.txt_sender,Constants_XML_Ids.NAMES_PVE_BASE);
         }
         else
         {
            textfieldManager.setText(this.item.txt_sender,param1.fromPlayerName);
         }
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

