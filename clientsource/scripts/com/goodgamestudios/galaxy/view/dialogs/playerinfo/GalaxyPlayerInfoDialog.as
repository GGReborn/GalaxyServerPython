package com.goodgamestudios.galaxy.view.dialogs.playerinfo
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.galaxy.model.components.playerinfo.PlayerInfoBaseListItemVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.components.playerinfo.GalaxyPlayerInfoBaseListItem;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySendMessageDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceInviteMemberDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceInviteMemberDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorMedalCountComponent;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxySendMessageDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyPlayerInfoDialog extends GalaxyDialog
   {
      
      public static const SCROLLSTEP:int = 6;
      
      public static const NAME:String = "GalaxyPlayerInfoDialog";
      
      protected var baseListComponent:ItemScrollList;
      
      private var medalComponent:GalaxyHonorMedalCountComponent;
      
      public function GalaxyPlayerInfoDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.baseListComponent = new ItemScrollList(this.dialog.mc_itemContainer,this.dialog);
         this.baseListComponent.scrollStep = SCROLLSTEP;
         this.baseListComponent.scrollItemClass = GalaxyPlayerInfoBaseListItem;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.medalComponent = new GalaxyHonorMedalCountComponent(this.dialog);
         loadBackGround(NAME);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         var _loc1_:int = this.playerInfoProperties.playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         if(_loc2_)
         {
            this.setBtnStates(_loc2_);
            this.parsePlayerInfo(_loc2_);
         }
         else
         {
            GalaxyModel.ownerData.ownerInfoAddedSignal.add(this.onOwnerInfoAdded);
            GalaxyModel.ownerData.requestOwnerInfo(_loc1_);
         }
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.USERINFO_TITLE_USERINFO);
         this.dialog.icon_sector.toolTipText = Constants_XML_Ids.TERMS_SECTOR;
         this.dialog.icon_rank.toolTipText = Constants_XML_Ids.TERMS_USER_RANK;
         this.dialog.btn_send_msg.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_SEND;
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.USERINFO_TITLE_USERINFO);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.ownerData.ownerInfoAddedSignal.remove(this.onOwnerInfoAdded);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.baseListComponent.remove();
         super.destroy();
      }
      
      private function onOwnerInfoAdded() : void
      {
         GalaxyModel.ownerData.ownerInfoAddedSignal.remove(this.onOwnerInfoAdded);
         var _loc1_:int = this.playerInfoProperties.playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         this.setBtnStates(_loc2_);
         this.parsePlayerInfo(_loc2_);
      }
      
      private function parsePlayerInfo(param1:OwnerInfoVO) : void
      {
         var _loc2_:int = int(param1.stationsPosList.length);
         textFieldManager.setText(this.dialog.txt_copy_playername,param1.playerName);
         textFieldManager.setText(this.dialog.txt_copy_playerrank,String(param1.playerRank));
         if(_loc2_ > 0)
         {
            textFieldManager.setText(this.dialog.txt_copy_playersector,Constants_Outerspace.getSectorNameByStationPosition(param1.stationsPosList[0].x,param1.stationsPosList[0].y));
         }
         else
         {
            textFieldManager.setText(this.dialog.txt_copy_playersector,"");
         }
         textFieldManager.setText(this.dialog.txt_copy_alliancename,param1.isInAlliance ? param1.allianceName : "---");
         textFieldManager.setText(this.dialog.txt_copy_playerlevel,String(param1.playerLevel));
         textFieldManager.setText(this.dialog.txt_copy_honorrank,String(param1.currentHonor));
         this.dialog.icon_faction.toolTipText = String(param1.factionId) + Constants_XML_Ids.NAMES_FACTION;
         this.medalComponent.setMedalCount(param1.medalCountVO);
         this.dialog.icon_faction.gotoAndStop(param1.factionId);
         this.dialog.icon_faction.toolTipText = String(param1.factionId) + Constants_XML_Ids.NAMES_FACTION;
         this.dialog.icon_faction.mouseChildren = false;
         this.dialog.icon_alliance_rank.gotoAndStop(param1.allianceRank);
         this.dialog.icon_alliance_rank.visible = param1.allianceRank > 0;
         this.dialog.icon_alliance_rank.mouseChildren = false;
         this.dialog.hitarea_alliance_status.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         this.dialog.hitarea_level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.dialog.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.baseListComponent.clear();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.baseListComponent.pushContent(new PlayerInfoBaseListItemVO(param1.stationsPosList[_loc3_],param1.playerName));
            _loc3_++;
         }
         if(_loc2_ > 0)
         {
            this.baseListComponent.initList(0);
         }
      }
      
      private function setBtnStates(param1:OwnerInfoVO) : void
      {
         this.dialog.btn_invite_to_alliance.enableButton = false;
         this.dialog.btn_show_alliance_info.enableButton = false;
         this.dialog.btn_invite_to_alliance.visible = false;
         this.dialog.btn_show_alliance_info.visible = false;
         if(!param1)
         {
            return;
         }
         if(!param1.isInAlliance)
         {
            if(GalaxyModel.ownAllianceData.playerIsAllied)
            {
               this.dialog.btn_invite_to_alliance.visible = true;
               if(!GalaxyModel.ownAllianceData.isNormalMember)
               {
                  this.dialog.btn_invite_to_alliance.enableButton = true;
                  this.dialog.btn_invite_to_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_INVITATION_SEND;
               }
               else
               {
                  this.dialog.btn_invite_to_alliance.enableButton = false;
                  this.dialog.btn_invite_to_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
               }
            }
            else
            {
               this.dialog.btn_show_alliance_info.visible = true;
               this.dialog.btn_show_alliance_info.enableButton = false;
               this.dialog.btn_show_alliance_info.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCEINFO_NO_ALLIANCE_LOCKED;
            }
         }
         else
         {
            this.dialog.btn_show_alliance_info.visible = true;
            this.dialog.btn_invite_to_alliance.visible = false;
            if(GalaxyModel.ownAllianceData.isInSameAlliance(param1.playerID))
            {
               this.dialog.btn_show_alliance_info.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCEINFO_SHOW_LOCKED;
               this.dialog.btn_show_alliance_info.enableButton = false;
            }
            else
            {
               this.dialog.btn_show_alliance_info.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCEINFO_SHOW;
               this.dialog.btn_show_alliance_info.enableButton = true;
            }
         }
      }
      
      private function onInviteToAlliance() : void
      {
         var _loc1_:int = this.playerInfoProperties.playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         if(GalaxyModel.ownerData.getOwnInfoVO().factionId != _loc2_.factionId)
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_ALLIANCE_INVITATION_FACTION,null,GenericTextIds.BUTTON_OKAY));
            return;
         }
         var _loc3_:GalaxyAllianceInviteMemberDialogProperties = new GalaxyAllianceInviteMemberDialogProperties(Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_MEMBER_INVITE,Constants_XML_Ids.REQUEST_COPY_ALLIANCE_MEMBER_INVITE,_loc2_.playerName);
         _loc3_.ownerInfo = _loc2_;
         layoutManager.showDialog(GalaxyAllianceInviteMemberDialog.NAME,_loc3_);
      }
      
      private function onSendMsg() : void
      {
         var _loc1_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(this.playerInfoProperties.playerID);
         var _loc2_:String = _loc1_.playerName;
         var _loc3_:GalaxySendMessageDialogProperties = new GalaxySendMessageDialogProperties(_loc2_);
         GalaxyLayoutManager.getInstance().showDialog(GalaxySendMessageDialog.NAME,_loc3_);
      }
      
      private function onShowAllianceInfo() : void
      {
         var _loc1_:int = this.playerInfoProperties.playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         layoutManager.showPanel(GalaxyAllianceExternalInfoPanel.NAME,new GalaxyAllianceExternalInfoPanelProperties(_loc2_.allianceID));
         hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_invite_to_alliance:
               this.onInviteToAlliance();
               break;
            case this.dialog.btn_send_msg:
               this.onSendMsg();
               break;
            case this.dialog.btn_show_alliance_info:
               this.onShowAllianceInfo();
               break;
            case this.dialog.btn_help:
               showSimpleHelpDialog(NAME);
         }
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
      
      private function get playerInfoProperties() : GalaxyPlayerInfoDialogProperties
      {
         return properties as GalaxyPlayerInfoDialogProperties;
      }
      
      public function get dialog() : PlayerInfoDialog
      {
         return disp as PlayerInfoDialog;
      }
   }
}

