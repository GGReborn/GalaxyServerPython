package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberOnlineListScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberVO;
   import com.goodgamestudios.galaxy.view.helper.TableChatHelper;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   
   public class GalaxyAllianceSubChatLayer extends GalaxyCategorySubLayer
   {
      
      public static const SCROLLSTEP:int = 6;
      
      private var _chatHelper:TableChatHelper;
      
      private var memberOnlineComponent:ItemScrollList;
      
      public function GalaxyAllianceSubChatLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this._chatHelper = new TableChatHelper(this.layer.chatLayer);
         this._chatHelper.defNameColor = 823169;
         this._chatHelper.init();
         this.memberOnlineComponent = new ItemScrollList(this.layer.mc_itemContainer,this.layer.mc_itemContainer);
         this.memberOnlineComponent.hideButtons = false;
         this.memberOnlineComponent.scrollItemClass = GalaxyAllianceMemberOnlineListItem;
         this.memberOnlineComponent.scrollStep = SCROLLSTEP;
         this.onMemberlistChange();
         if(!GalaxyModel.ownAllianceData.playerIsAllied)
         {
            this.layer.btn_chatenter.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_CHAT_TEXT_SEND;
            this.layer.btn_chatenter.enableButton = false;
         }
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.chatData.allianceChatUpdateSignal.add(this.onMsgList);
         GalaxyModel.ownAllianceData.allianceMemberlistChangedSignal.add(this.onMemberlistChange);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.add(this.onMemberlistChange);
         GalaxyModel.ownAllianceData.allianceInfoChangedSignal.add(this.onMemberlistChange);
      }
      
      override public function show() : void
      {
         this._chatHelper.onAddMsg(GalaxyModel.chatData.chatMessages);
         super.show();
      }
      
      override public function destroy() : void
      {
         this.memberOnlineComponent.remove();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.chatData.allianceChatUpdateSignal.remove(this.onMsgList);
         GalaxyModel.ownAllianceData.allianceMemberlistChangedSignal.remove(this.onMemberlistChange);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.remove(this.onMemberlistChange);
         GalaxyModel.ownAllianceData.allianceInfoChangedSignal.remove(this.onMemberlistChange);
         super.removeEventsOnDestroy();
      }
      
      private function onMemberlistChange() : void
      {
         var _loc2_:AllianceMemberVO = null;
         var _loc3_:AllianceMemberOnlineListScrollItemVO = null;
         var _loc1_:Vector.<AllianceMemberVO> = GalaxyModel.ownAllianceData.memberList;
         this.memberOnlineComponent.clear();
         if(!_loc1_)
         {
            return;
         }
         _loc1_.sort(this.sortOnOnline);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new AllianceMemberOnlineListScrollItemVO();
            _loc3_.memberVO = _loc2_;
            this.memberOnlineComponent.pushContent(_loc3_);
         }
         this.memberOnlineComponent.initList(0);
      }
      
      private function sortOnOnline(param1:AllianceMemberVO, param2:AllianceMemberVO) : Number
      {
         if(!param1.isOnline && param2.isOnline)
         {
            return 1;
         }
         if(param1.isOnline && !param2.isOnline)
         {
            return -1;
         }
         return 0;
      }
      
      private function onMsgList() : void
      {
         this._chatHelper.onAddMsg(GalaxyModel.chatData.chatMessages);
      }
      
      public function get layer() : AllianceChatLayer
      {
         return disp as AllianceChatLayer;
      }
   }
}

