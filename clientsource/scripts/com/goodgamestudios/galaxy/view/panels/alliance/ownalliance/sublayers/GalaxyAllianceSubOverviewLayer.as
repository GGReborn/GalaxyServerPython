package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceChangeAnnouncementVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorMedalCountComponent;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxyAllianceSubOverviewLayer extends GalaxyCategorySubLayer
   {
      
      private const READ_MEMBER_STATE:String = "read_member_state";
      
      private const READ_LEADER_STATE:String = "read_leader_state";
      
      private const EDIT_LEADER_STATE:String = "edit_leader_state";
      
      private const MAXLINES:int = 5;
      
      private var chronicComponent:ChronicComponent;
      
      private var medalComponent:GalaxyHonorMedalCountComponent;
      
      public function GalaxyAllianceSubOverviewLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.layer.txt_announcement_title,Constants_XML_Ids.ALLIANCEMENU_COPY_OVERWIEV_ANNOUNCEMENT);
         textfieldManager.setText(this.layer.txt_announcement,GalaxyModel.ownAllianceData.messageOfTheDay);
         this.layer.btn_cancel_announcement.toolTipText = GenericTextIds.BUTTON_CANCEL;
         textfieldManager.saveAndSetText(this.layer.btn_cancel_announcement.textField,GenericTextIds.BUTTON_CANCEL);
         this.layer.btn_save_announcements.toolTipText = Constants_XML_Ids.BUTTONS_BTN_APPLY;
         textfieldManager.saveAndSetText(this.layer.btn_save_announcements.textField,Constants_XML_Ids.BUTTONS_BTN_APPLY);
         this.chronicComponent = new ChronicComponent(this.layer.chronicComponent);
         this.layer.txt_announcement.maxChars = 400;
         this.medalComponent = new GalaxyHonorMedalCountComponent(this.layer);
         this.layer.icon_rank.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_RANK;
         this.layer.icon_xp.toolTipText = Constants_XML_Ids.TERMS_TT_TOTAL_XP;
         this.layer.icon_honor_gold.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "1";
         this.layer.icon_honor_silver.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "2";
         this.layer.icon_honor_bronze.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "3";
         this.layer.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.layer.icon_honor_total.toolTipText = Constants_XML_Ids.TERMS_TOTAL_HONOR_ALLIANCE;
      }
      
      override public function addEventsOnInit() : void
      {
         GalaxyModel.ownAllianceData.messageOfTheDayChangedSignal.add(this.onChangeMessageOfTheDay);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.add(this.computeReadState);
         super.addEventsOnInit();
      }
      
      override public function show() : void
      {
         super.show();
         this.chronicComponent.show();
         this.computeReadState();
         this.applyInfoData();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.layer.txt_announcement.addEventListener(KeyboardEvent.KEY_DOWN,this.displayKey);
         GalaxyModel.ownAllianceData.allianceHonorChangedSignal.add(this.onHonorChanged);
         GalaxyModel.ownAllianceData.allianceMedalCountChangedSignal.add(this.onMedalCountChanged);
         GalaxyModel.ownAllianceData.allianceXPChangedSignal.add(this.onAllianceXPChanged);
      }
      
      override public function hide() : void
      {
         this.chronicComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         this.layer.txt_announcement.removeEventListener(KeyboardEvent.KEY_DOWN,this.displayKey);
         GalaxyModel.ownAllianceData.allianceMedalCountChangedSignal.remove(this.onMedalCountChanged);
         GalaxyModel.ownAllianceData.allianceXPChangedSignal.remove(this.onAllianceXPChanged);
         GalaxyModel.ownAllianceData.allianceHonorChangedSignal.remove(this.onHonorChanged);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.ownAllianceData.messageOfTheDayChangedSignal.remove(this.onChangeMessageOfTheDay);
         GalaxyModel.ownAllianceData.allianceMemberStatusChangedSignal.remove(this.computeReadState);
         this.layer.txt_announcement.removeEventListener(KeyboardEvent.KEY_DOWN,this.displayKey);
         super.removeEventsOnDestroy();
      }
      
      private function displayKey(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         if(this.layer.txt_announcement.numLines > this.MAXLINES)
         {
            _loc2_ = this.layer.txt_announcement.getLineOffset(this.MAXLINES) - 1;
            this.layer.txt_announcement.setSelection(_loc2_,_loc2_);
            this.layer.txt_announcement.text = this.layer.txt_announcement.text.substring(0,_loc2_);
         }
      }
      
      private function applyInfoData() : void
      {
         textfieldManager.setText(this.layer.txt_honor,GalaxyModel.ownAllianceData.currentHonor.toString());
         textfieldManager.setText(this.layer.txt_honor_total,GalaxyModel.ownAllianceData.totalHonor.toString());
         textfieldManager.setText(this.layer.txt_xp,GalaxyModel.ownAllianceData.allianceXP.toString());
         textfieldManager.setText(this.layer.txt_rank,GalaxyModel.ownAllianceData.allianceRank.toString());
         this.medalComponent.setMedalCount(GalaxyModel.ownAllianceData.medalCountVO);
      }
      
      private function computeReadState() : void
      {
         textfieldManager.saveAndSetText(this.layer.txt_announcement_title,Constants_XML_Ids.ALLIANCEMENU_COPY_OVERWIEV_ANNOUNCEMENT);
         if(GalaxyModel.ownAllianceData.isNormalMember)
         {
            this.changeState(this.READ_MEMBER_STATE);
         }
         else
         {
            this.changeState(this.READ_LEADER_STATE);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.layer.btn_change_announcement:
               this.changeState(this.EDIT_LEADER_STATE);
               break;
            case this.layer.btn_cancel_announcement:
               this.changeState(this.READ_LEADER_STATE);
               break;
            case this.layer.btn_save_announcements:
               this.checkAndSendAnnouncement();
         }
      }
      
      private function checkAndSendAnnouncement() : void
      {
         var _loc1_:String = this.layer.txt_announcement.text;
         if(_loc1_ == GalaxyModel.ownAllianceData.messageOfTheDay)
         {
            this.computeReadState();
            return;
         }
         _loc1_ = TextValide.getValideSmartFoxJSONTextMessage(_loc1_);
         var _loc2_:Object = new Object();
         _loc2_.AM = _loc1_;
         _loc2_.AID = GalaxyModel.ownAllianceData.allianceId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceChangeAnnouncementVO(_loc2_));
      }
      
      private function changeState(param1:String) : void
      {
         switch(param1)
         {
            case this.READ_MEMBER_STATE:
               this.setToReaderMemberState();
               break;
            case this.READ_LEADER_STATE:
               this.setToReadLeaderState();
               break;
            case this.EDIT_LEADER_STATE:
               this.setEditLeaderState();
         }
      }
      
      private function setToReaderMemberState() : void
      {
         this.layer.txt_announcement.type = TextFieldType.DYNAMIC;
         textfieldManager.saveAndSetText(this.layer.txt_announcement_title,Constants_XML_Ids.ALLIANCEMENU_COPY_OVERWIEV_ANNOUNCEMENT);
         this.layer.btn_cancel_announcement.visible = false;
         this.layer.btn_change_announcement.visible = true;
         this.layer.btn_change_announcement.enabled = false;
         this.layer.btn_change_announcement.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
         this.layer.btn_save_announcements.visible = false;
      }
      
      private function setToReadLeaderState() : void
      {
         textfieldManager.saveAndSetText(this.layer.txt_announcement_title,Constants_XML_Ids.ALLIANCEMENU_COPY_OVERWIEV_ANNOUNCEMENT);
         this.layer.txt_announcement.type = TextFieldType.DYNAMIC;
         textfieldManager.setText(this.layer.txt_announcement,GalaxyModel.ownAllianceData.messageOfTheDay);
         this.layer.btn_cancel_announcement.visible = false;
         this.layer.btn_change_announcement.visible = true;
         this.layer.btn_change_announcement.enabled = true;
         this.layer.btn_change_announcement.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_OVERWIEV_ANNOUNCEMENT_EDIT;
         this.layer.btn_save_announcements.visible = false;
      }
      
      private function setEditLeaderState() : void
      {
         textfieldManager.saveAndSetText(this.layer.txt_announcement_title,Constants_XML_Ids.ALLIANCEMENU_TITLE_OVERWIEV_ANNOUNCEMENT_EDIT);
         this.layer.txt_announcement.type = TextFieldType.INPUT;
         this.layer.stage.focus = this.layer.txt_announcement;
         this.layer.btn_cancel_announcement.visible = true;
         this.layer.btn_change_announcement.visible = false;
         this.layer.btn_save_announcements.visible = true;
      }
      
      private function onChangeMessageOfTheDay() : void
      {
         this.computeReadState();
         textfieldManager.setText(this.layer.txt_announcement,GalaxyModel.ownAllianceData.messageOfTheDay);
      }
      
      private function onHonorChanged() : void
      {
         textfieldManager.setText(this.layer.txt_honor,GalaxyModel.ownAllianceData.currentHonor.toString());
         textfieldManager.setText(this.layer.txt_honor_total,GalaxyModel.ownAllianceData.totalHonor.toString());
      }
      
      private function onMedalCountChanged() : void
      {
         this.medalComponent.setMedalCount(GalaxyModel.ownAllianceData.medalCountVO);
      }
      
      private function onAllianceXPChanged() : void
      {
         textfieldManager.setText(this.layer.txt_xp,GalaxyModel.ownAllianceData.allianceXP.toString());
      }
      
      public function get layer() : AllianceOverviewLayer
      {
         return disp as AllianceOverviewLayer;
      }
   }
}

