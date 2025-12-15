package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberlistScrollItemVO;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceIncreaseEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceIncreaseEffectDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyOwnAlliancePlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanelProperties;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceSubMemberlistLayer extends GalaxyCategorySubLayer
   {
      
      public static const SCROLLSTEP:int = 6;
      
      private var memberListComponent:ItemScrollList;
      
      public function GalaxyAllianceSubMemberlistLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.memberListComponent = new ItemScrollList(this.layer.mc_itemContainer,this.layer);
         this.memberListComponent.hideButtons = false;
         this.memberListComponent.scrollStep = SCROLLSTEP;
         this.memberListComponent.scrollItemClass = GalaxyAllianceMemberlistListItem;
         this.refreshMemberScrollList();
         textfieldManager.saveAndSetText(this.layer.txt_alliance_ranking,Constants_XML_Ids.ALLIANCEMENU_COPY_MEMBERS_ALLIANCE_RANKINGLIST);
         this.setToolTips();
         this.setIncreaseMemberBtn();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.ownAllianceData.allianceMemberlistChangedSignal.add(this.onMemberListChanged);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.add(this.onMemberStatusChanged);
         GalaxyModel.ownAllianceData.allianceEffectChanged.add(this.onAFXChange);
      }
      
      override public function show() : void
      {
         this.refreshMemberScrollList();
         super.show();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.memberListComponent.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
      }
      
      override public function removeEventsOnHide() : void
      {
         if(this.memberListComponent)
         {
            this.memberListComponent.removeEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         }
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.memberListComponent.remove();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.ownAllianceData.allianceMemberlistChangedSignal.remove(this.onMemberListChanged);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.remove(this.onMemberStatusChanged);
         GalaxyModel.ownAllianceData.allianceEffectChanged.remove(this.onAFXChange);
         super.removeEventsOnDestroy();
      }
      
      private function setToolTips() : void
      {
         this.layer.mitglieder.toolTipText = Constants_XML_Ids.TERMS_MEMBERCOUNT;
         this.layer.ressourcen_spenden.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_DEPOSIT_RESOURCE;
         this.layer.cash_gespendet.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_DEPOSIT_PREMIUM;
         this.layer.allianzrangang.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         this.layer.level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.layer.sektor.toolTipText = Constants_XML_Ids.TERMS_SECTOR;
         this.layer.zuletzt_online.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_ACTIVITY;
         this.layer.rang.toolTipText = Constants_XML_Ids.TERMS_USER_RANK;
         this.layer.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.layer.btn_increase_membercount.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_BOOST_MEMBER_LIMIT;
      }
      
      private function setIncreaseMemberBtn() : void
      {
         if(GalaxyModel.ownAllianceData.maxMembers >= GalaxyModel.ownAllianceData.maxMembersTotal)
         {
            this.layer.btn_increase_membercount.enableButton = false;
         }
         else
         {
            this.layer.btn_increase_membercount.enableButton = true;
         }
      }
      
      private function onAFXChange() : void
      {
         textfieldManager.setText(this.layer.txt_copy_membercount,String(GalaxyModel.ownAllianceData.memberCount + "/" + GalaxyModel.ownAllianceData.maxMembers));
         this.setIncreaseMemberBtn();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         var _loc2_:* = !(param1.target is BasicButton && (param1.target as BasicButton).enabled == false);
         if(_loc2_)
         {
            switch(param1.target)
            {
               case this.layer.btn_increase_membercount:
                  this.onIncreaseMemberCount();
                  break;
               case this.layer.btn_alliance_ranking:
                  this.onGotoAllianceRanking();
            }
         }
      }
      
      private function onGotoAllianceRanking() : void
      {
         var _loc1_:GalaxyRankingPanelProperties = new GalaxyRankingPanelProperties(GalaxyRankingPanel.RANKING_ALLIANCE);
         hide();
         layoutManager.showPanel(GalaxyRankingPanel.NAME,_loc1_);
      }
      
      private function onIncreaseMemberCount() : void
      {
         layoutManager.showDialog(GalaxyAllianceIncreaseEffectDialog.NAME,new GalaxyAllianceIncreaseEffectDialogProperties(Constants_Alliance.EFFECT_MEMBER_LIMIT));
      }
      
      protected function onScrollItemClick(param1:ScrollItemEvent) : void
      {
         var _loc2_:GalaxyAllianceMemberlistListItem = param1.scrollItem as GalaxyAllianceMemberlistListItem;
         layoutManager.showDialog(GalaxyOwnAlliancePlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties((_loc2_.scrollItemVO as AllianceMemberlistScrollItemVO).memberVO.playerId));
      }
      
      private function refreshMemberScrollList() : void
      {
         var _loc2_:AllianceMemberVO = null;
         var _loc3_:AllianceMemberlistScrollItemVO = null;
         var _loc1_:Vector.<AllianceMemberVO> = GalaxyModel.ownAllianceData.memberList;
         this.memberListComponent.clear();
         _loc1_.sort(this.sortMembers);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new AllianceMemberlistScrollItemVO();
            _loc3_.memberVO = _loc2_;
            this.memberListComponent.pushContent(_loc3_);
         }
         this.memberListComponent.initList(0);
         textfieldManager.setText(this.layer.txt_copy_membercount,String(GalaxyModel.ownAllianceData.memberCount + "/" + GalaxyModel.ownAllianceData.maxMembers));
         textfieldManager.setText(this.layer.txt_title_forcevalue,String(GalaxyModel.ownAllianceData.force));
      }
      
      private function sortMembers(param1:AllianceMemberVO, param2:AllianceMemberVO) : Number
      {
         if(param1.position < param2.position)
         {
            return -1;
         }
         if(param1.position > param2.position)
         {
            return 1;
         }
         if(param1.position == param2.position)
         {
            if(param1.level > param2.level)
            {
               return -1;
            }
            if(param1.level < param2.level)
            {
               return 1;
            }
         }
         return 0;
      }
      
      private function onMemberStatusChanged() : void
      {
         this.refreshMemberScrollList();
      }
      
      protected function onMemberListChanged() : void
      {
         this.refreshMemberScrollList();
      }
      
      private function get layer() : AllianceMemberListLayer
      {
         return disp as AllianceMemberListLayer;
      }
   }
}

