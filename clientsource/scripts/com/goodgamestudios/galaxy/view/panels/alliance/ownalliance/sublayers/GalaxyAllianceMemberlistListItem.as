package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.AlliancePosition;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceKickMemberVO;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceMemberstatusChangeVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberlistScrollItemVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardAlertYesNoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardAlertYesNoDialogProperties;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceMemberlistListItem extends GalaxyScrollItem
   {
      
      private const CLOSE_X:int = -128;
      
      private var _isFolded:Boolean = true;
      
      public function GalaxyAllianceMemberlistListItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = false;
      }
      
      override protected function customFillItem() : void
      {
         disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         if(this.memberVO.playerId != GalaxyModel.userData.playerID)
         {
            this.item.hit_name.addEventListener(MouseEvent.CLICK,this.onMouseClickHit);
            this.item.hit_name.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
            this.item.hit_name.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
            this.item.ownPlayer.visible = false;
            this.item.hit_name.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
            this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
         }
         else
         {
            this.item.ownPlayer.visible = true;
            this.item.hit_name.toolTipText = null;
            this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = false;
         }
         textfieldManager.setText(this.item.hit_name.txt_player_name,this.memberVO.name,false);
         textfieldManager.setText(this.item.txt_level,String(this.memberVO.level));
         textfieldManager.setText(this.item.txt_spent_premium,String(this.memberVO.donatedPremium));
         textfieldManager.setText(this.item.txt_spent_resources,String(this.memberVO.donatedEnergy + this.memberVO.donatedSilicon + this.memberVO.donatedTitan));
         textfieldManager.setText(this.item.txt_grade,String(this.memberVO.playerRank));
         textfieldManager.setText(this.item.txt_sector,String(Constants_Outerspace.getSectorNameByStationPosition(this.memberVO.baseX,this.memberVO.baseY)));
         textfieldManager.setText(this.item.txt_honor,String(this.memberVO.currentHonor));
         this.item.hit_name.mouseChildren = false;
         this.item.hit_name.gotoAndStop(1);
         this.setupButtons();
         this.setIconToolTips();
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            layoutManager.tooltipManager.hide();
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
         }
      }
      
      private function setIconToolTips() : void
      {
         var _loc1_:int = 0;
         this.item.icon_last_login.mouseChildren = false;
         if(this.memberVO.isOnline)
         {
            this.item.icon_last_login.gotoAndStop(4);
         }
         else
         {
            this.item.icon_last_login.gotoAndStop(1);
         }
         this.item.icon_alliance_status.gotoAndStop(this.memberVO.position);
         this.item.icon_alliance_status.toolTipText = this.memberVO.position + Constants_XML_Ids.USERDATA_RANGS_ALLIANCE;
         if(this.memberVO.isOnline)
         {
            this.item.icon_last_login.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_ACTIVITY_ONLINE;
         }
         else
         {
            _loc1_ = this.memberVO.lastLogin / 60 / 60;
            if(_loc1_ < 12)
            {
               this.item.icon_last_login.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_ACTIVITY_12HOURS;
            }
            else if(_loc1_ < 48)
            {
               this.item.icon_last_login.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_ACTIVITY_48HOURS;
            }
            else
            {
               this.item.icon_last_login.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_ACTIVITY_OVER48HOURS;
            }
         }
      }
      
      private function setupButtons() : void
      {
         this.item.buttonLayer.x = this.CLOSE_X;
         this._isFolded = true;
         this.item.buttonLayer.btn_open.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_STATUS_EDIT;
         this.item.buttonLayer.btn_kick.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_STATUS_DISMISS;
         this.item.buttonLayer.btn_toLeader.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_STATUS_MAKE_LEADER;
         this.item.buttonLayer.btn_toDeputy.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_STATUS_MAKE_DEPUTY;
         this.item.buttonLayer.btn_toMember.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_MEMBERS_STATUS_DEMOTE_MEMBER;
         this.item.buttonLayer.btn_kick.enableButton = false;
         this.item.buttonLayer.btn_toLeader.enableButton = false;
         this.item.buttonLayer.btn_toDeputy.enableButton = false;
         this.item.buttonLayer.btn_toMember.enableButton = false;
         this.item.buttonLayer.btn_open.enableButton = true;
         this.item.buttonLayer.visible = true;
         if(GalaxyModel.ownAllianceData.memberCount == 1)
         {
            this.item.buttonLayer.visible = false;
            return;
         }
         if(GalaxyModel.ownAllianceData.isLeader())
         {
            this.setLeaderBtns();
         }
         else if(GalaxyModel.ownAllianceData.isRepresentative())
         {
            this.setRepresentativeBtns();
         }
         else
         {
            this.item.buttonLayer.btn_open.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
            this.item.buttonLayer.btn_open.enableButton = false;
         }
      }
      
      private function setLeaderBtns() : void
      {
         switch(this.memberVO.position)
         {
            case AlliancePosition.LEADER:
               if(GalaxyModel.ownAllianceData.memberCount <= 1)
               {
                  this.item.buttonLayer.btn_open.enableButton = false;
                  break;
               }
               this.item.buttonLayer.btn_open.enableButton = true;
               break;
            case AlliancePosition.REPRESENTATIVE:
               this.item.buttonLayer.btn_toLeader.enableButton = true;
               this.item.buttonLayer.btn_kick.enableButton = true;
               if(GalaxyModel.ownAllianceData.memberCount > 2)
               {
                  this.item.buttonLayer.btn_toMember.enableButton = true;
                  break;
               }
               this.item.buttonLayer.btn_toMember.enableButton = false;
               break;
            case AlliancePosition.MEMBER:
               this.item.buttonLayer.btn_toDeputy.enableButton = true;
               this.item.buttonLayer.btn_toLeader.enableButton = true;
               this.item.buttonLayer.btn_kick.enableButton = true;
         }
      }
      
      private function setRepresentativeBtns() : void
      {
         if(this.memberVO.position == AlliancePosition.LEADER)
         {
            this.item.buttonLayer.btn_open.enableButton = false;
            this.item.buttonLayer.btn_open.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
         }
         else if(this.memberVO.position == AlliancePosition.REPRESENTATIVE)
         {
            this.item.buttonLayer.btn_open.enableButton = true;
            if(GalaxyModel.ownAllianceData.memberCount <= 2)
            {
               this.item.buttonLayer.btn_toMember.enableButton = false;
            }
            else
            {
               this.item.buttonLayer.btn_toMember.enableButton = true;
            }
         }
         else if(this.memberVO.position == AlliancePosition.MEMBER)
         {
            this.item.buttonLayer.btn_kick.enableButton = true;
            this.item.buttonLayer.btn_toDeputy.enableButton = true;
         }
      }
      
      private function onKickMember() : void
      {
         var _loc1_:String = GalaxyModel.languageData.getTextById(Constants_XML_Ids.WARNING_COPY_MEMBER_DISMISS,[this.memberVO.name]);
         layoutManager.showDialog(GalaxyStandardAlertYesNoDialog.NAME,new GalaxyStandardAlertYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_MEMBER_DISMISS,_loc1_,null,this.kickMember,null,null,Constants_XML_Ids.WARNING_BTN_MEMBER_DISMISS,GenericTextIds.BUTTON_CANCEL));
      }
      
      private function kickMember(param1:Object = null) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.PID = this.memberVO.playerId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceKickMemberVO(_loc2_));
      }
      
      private function degradeToMember() : void
      {
         var _loc1_:Object = new Object();
         _loc1_.PID = this.memberVO.playerId;
         _loc1_.AP = AlliancePosition.MEMBER;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMemberstatusChangeVO(_loc1_));
      }
      
      private function onPromoteToDeputy() : void
      {
         var _loc1_:String = null;
         if(GalaxyModel.ownAllianceData.isLeader())
         {
            this.promoteToDeputy();
         }
         else
         {
            _loc1_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.WARNING_COPY_MEMBER_MAKE_DEPUTY,[this.memberVO.name]);
            layoutManager.showDialog(GalaxyStandardAlertYesNoDialog.NAME,new GalaxyStandardAlertYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_MEMBER_MAKE_DEPUTY,_loc1_,null,this.promoteToDeputy,null,null,Constants_XML_Ids.WARNING_BTN_MEMBER_MAKE_DEPUTY,GenericTextIds.BUTTON_CANCEL));
         }
      }
      
      private function promoteToDeputy(param1:Object = null) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.PID = this.memberVO.playerId;
         _loc2_.AP = AlliancePosition.REPRESENTATIVE;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMemberstatusChangeVO(_loc2_));
      }
      
      private function onPromoteToLeader() : void
      {
         var _loc1_:String = GalaxyModel.languageData.getTextById(Constants_XML_Ids.WARNING_COPY_MEMBER_MAKE_LEADER,[this.memberVO.name]);
         layoutManager.showDialog(GalaxyStandardAlertYesNoDialog.NAME,new GalaxyStandardAlertYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_MEMBER_MAKE_LEADER,_loc1_,null,this.promoteToLeader,null,null,Constants_XML_Ids.WARNING_BTN_MEMBER_MAKE_LEADER,GenericTextIds.BUTTON_CANCEL));
      }
      
      private function promoteToLeader(param1:Object = null) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.PID = this.memberVO.playerId;
         _loc2_.AP = AlliancePosition.LEADER;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMemberstatusChangeVO(_loc2_));
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         switch(param1.target)
         {
            case this.item.buttonLayer.btn_kick:
               this.onKickMember();
               break;
            case this.item.buttonLayer.btn_toMember:
               this.degradeToMember();
               break;
            case this.item.buttonLayer.btn_toDeputy:
               this.onPromoteToDeputy();
               break;
            case this.item.buttonLayer.btn_toLeader:
               this.onPromoteToLeader();
               break;
            case this.item.buttonLayer.btn_open:
               this.toggleFolding();
         }
      }
      
      private function onMouseClickHit(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(this.memberVO.playerId));
      }
      
      private function onRollOverHit(param1:MouseEvent) : void
      {
         this.item.hit_name.gotoAndStop(2);
      }
      
      private function onRollOutHit(param1:MouseEvent) : void
      {
         this.item.hit_name.gotoAndStop(1);
      }
      
      private function get memberVO() : AllianceMemberVO
      {
         return (scrollItemVO as AllianceMemberlistScrollItemVO).memberVO;
      }
      
      private function toggleFolding() : void
      {
         if(!this._isFolded)
         {
            this.foldOut();
         }
         else
         {
            this.foldIn();
         }
         this._isFolded = !this._isFolded;
         layoutManager.tooltipManager.hide();
      }
      
      private function foldIn() : void
      {
         if(this.item.buttonLayer.x != 0)
         {
            this.item.buttonLayer.x = this.CLOSE_X;
            GTweener.removeTweens(this.item.buttonLayer);
            GTweener.to(this.item.buttonLayer,0.3,{"x":0});
         }
      }
      
      private function foldOut() : void
      {
         if(this.item.buttonLayer.x != this.CLOSE_X)
         {
            this.item.buttonLayer.x = 0;
            GTweener.removeTweens(this.item.buttonLayer);
            GTweener.to(this.item.buttonLayer,0.3,{"x":this.CLOSE_X});
         }
      }
      
      private function isLeader(param1:AllianceMemberVO) : Boolean
      {
         return param1.position == AlliancePosition.LEADER;
      }
      
      override public function reset() : void
      {
         super.reset();
      }
      
      override public function remove() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
      }
      
      public function get item() : AllianceMemberListItem
      {
         return disp as AllianceMemberListItem;
      }
   }
}

