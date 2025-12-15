package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceChangeAcceptRequest;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceChangeDescriptionVO;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceLeaveMemberVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyRadioGroupComponent;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceChangeNameDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceMassMailingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyLeaveAllianceDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxyAllianceSubManagementLayer extends GalaxyCategorySubLayer
   {
      
      private const NORMAL_MEMBER_STATE:String = "start_state_normal_member";
      
      private const LEADER_READ_STATE:String = "leader_read_description";
      
      private const LEADER_EDIT_DESCRIPTION_STATE:String = "leader_edit_description";
      
      private const MAXLINES:int = 14;
      
      private var _activeState:String = "";
      
      private var _acceptAlly:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      private var _acceptNAP:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      private var _acceptApps:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      public function GalaxyAllianceSubManagementLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.layer.txt_title_alliance_description,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_DESCRIPTION);
         textfieldManager.setText(this.layer.txt_input_alliance_description,GalaxyModel.ownAllianceData.allianceDescription);
         this.layer.txt_input_alliance_description.maxChars = Constants_Alliance.MAX_ALLIANCE_DECRIPTION_LENGTH;
         textfieldManager.saveAndSetText(this.layer.txt_title_alliance_name,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_NAME);
         textfieldManager.saveAndSetText(this.layer.txt_copy_send_msg,Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_ALLIANCE_MESSAGE);
         this.layer.btn_leave_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_ALLIANCE_LEAVE;
         textfieldManager.saveAndSetText(this.layer.txt_copy_leave_alliance,Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_ALLIANCE_LEAVE);
         this.layer.btn_send_message_to_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_OPTIONS_ALLIANCE_MESSAGE;
         textfieldManager.saveAndSetText(this.layer.txt_title_allys_allowed,Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_REQUEST_PACT);
         textfieldManager.saveAndSetText(this.layer.txt_copy_change_ally_name,Constants_XML_Ids.ALLIANCEMENU_COPY_EDIT_ALLIANCE_NAME);
         this._acceptAlly.addRadio(this.layer.radio_ally_no);
         this._acceptAlly.addRadio(this.layer.radio_ally_yes);
         textfieldManager.saveAndSetText(this.layer.txt_actions,Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_ACTIONS);
         textfieldManager.saveAndSetText(this.layer.txt_title_settings,GenericTextIds.COMMON_OPTIONS);
         textfieldManager.saveAndSetText(this.layer.txt_title_naps_allowed,Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_REQUEST_NAP);
         this._acceptNAP.addRadio(this.layer.radio_nap_no);
         this._acceptNAP.addRadio(this.layer.radio_nap_yes);
         textfieldManager.saveAndSetText(this.layer.txt_title_apps_allowed,Constants_XML_Ids.ALLIANCEMENU_COPY_OPTIONS_REQUEST_MEMBER);
         this._acceptApps.addRadio(this.layer.radio_app_no);
         this._acceptApps.addRadio(this.layer.radio_app_yes);
         this._acceptAlly.selectedIndex = 0;
         this._acceptAlly.disable();
         this.layer.acceptAlly_hitarea.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this._acceptNAP.selectedIndex = 0;
         this._acceptNAP.disable();
         this.layer.accetNap_hitarea.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this._acceptApps.selectedIndex = GalaxyModel.ownAllianceData.isAcceptingRequests ? 1 : 0;
         this.layer.btn_change_alliance_name.enableButton = GalaxyModel.ownAllianceData.isLeader() || GalaxyModel.ownAllianceData.isRepresentative();
         this.layer.btn_change_alliance_name.toolTipText = GalaxyModel.ownAllianceData.isLeader() || GalaxyModel.ownAllianceData.isRepresentative() ? Constants_XML_Ids.REQUEST_TT_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT : Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
         textfieldManager.saveAndSetText(this.layer.txt_copy_change_ally_name,Constants_XML_Ids.REQUEST_TITLE_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.ownAllianceData.allianceDescriptionChangedSignal.add(this.onAllianceDescriptionChanged);
         GalaxyModel.ownAllianceData.isAcceptingRequestChangedSignal.add(this.onAcceptingRequestChanged);
         this._acceptAlly.selectionChangedSignal.add(this.acceptAllyStatusChanged);
         this._acceptNAP.selectionChangedSignal.add(this.acceptNAPStatusChanged);
         this._acceptApps.selectionChangedSignal.add(this.acceptAppsStatusChanged);
         GalaxyModel.ownAllianceData.allianceNameChangedSignal.add(this.onAllyNameChanged);
      }
      
      override public function show() : void
      {
         super.show();
         this.computeReadState();
         if(GalaxyModel.ownAllianceData.isNormalMember)
         {
            this._acceptApps.disable();
            this.layer.acceptApp_hitarea.mouseEnabled = true;
            this.layer.acceptApp_hitarea.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
         }
         else
         {
            this._acceptApps.enable();
            this.layer.acceptApp_hitarea.mouseEnabled = false;
            this.layer.acceptApp_hitarea.toolTipText = null;
         }
         textfieldManager.saveAndSetText(this.layer.radio_app_yes.textField,GenericTextIds.BUTTON_YES);
         textfieldManager.saveAndSetText(this.layer.radio_app_no.textField,GenericTextIds.BUTTON_NO);
         textfieldManager.saveAndSetText(this.layer.radio_ally_yes.textField,GenericTextIds.BUTTON_YES);
         textfieldManager.saveAndSetText(this.layer.radio_ally_no.textField,GenericTextIds.BUTTON_NO);
         textfieldManager.saveAndSetText(this.layer.radio_nap_yes.textField,GenericTextIds.BUTTON_YES);
         textfieldManager.saveAndSetText(this.layer.radio_nap_no.textField,GenericTextIds.BUTTON_NO);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.layer.txt_input_alliance_description.addEventListener(KeyboardEvent.KEY_DOWN,this.displayKey);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         this.layer.txt_input_alliance_description.removeEventListener(KeyboardEvent.KEY_DOWN,this.displayKey);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.ownAllianceData.allianceDescriptionChangedSignal.remove(this.onAllianceDescriptionChanged);
         GalaxyModel.ownAllianceData.isAcceptingRequestChangedSignal.remove(this.onAcceptingRequestChanged);
         this._acceptAlly.selectionChangedSignal.remove(this.acceptAllyStatusChanged);
         this._acceptNAP.selectionChangedSignal.remove(this.acceptNAPStatusChanged);
         this._acceptApps.selectionChangedSignal.remove(this.acceptAppsStatusChanged);
         GalaxyModel.ownAllianceData.allianceNameChangedSignal.remove(this.onAllyNameChanged);
         this.layer.txt_input_alliance_description.removeEventListener(KeyboardEvent.KEY_DOWN,this.displayKey);
      }
      
      private function displayKey(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         if(this.layer.txt_input_alliance_description.numLines > this.MAXLINES)
         {
            _loc2_ = this.layer.txt_input_alliance_description.getLineOffset(this.MAXLINES) - 1;
            this.layer.txt_input_alliance_description.setSelection(_loc2_,_loc2_);
            this.layer.txt_input_alliance_description.text = this.layer.txt_input_alliance_description.text.substring(0,_loc2_);
         }
      }
      
      private function acceptAppsStatusChanged(param1:int) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.A = param1 == 1;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceChangeAcceptRequest(_loc2_));
      }
      
      private function onAcceptingRequestChanged(param1:Boolean) : void
      {
         if(param1)
         {
            this._acceptApps.selectedIndex = 1;
         }
         else
         {
            this._acceptApps.selectedIndex = 0;
         }
      }
      
      private function acceptNAPStatusChanged(param1:int) : void
      {
      }
      
      private function acceptAllyStatusChanged(param1:int) : void
      {
      }
      
      private function onAllyNameChanged() : void
      {
         textfieldManager.setText(this.layer.txt_input_alliance_name,GalaxyModel.ownAllianceData.allianceName);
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
            case this.layer.btn_change_alliance_description:
               this.setState(this.LEADER_EDIT_DESCRIPTION_STATE);
               break;
            case this.layer.btn_change_alliance_name:
               this.onChangeAllyName();
               break;
            case this.layer.btn_confirm_alliance_description:
               this.checkAndSendDescriptionChangement();
               this.setState(this.LEADER_READ_STATE);
               break;
            case this.layer.btn_cancel_alliance_description:
               this.computeReadState();
               break;
            case this.layer.btn_leave_alliance:
               this.onLeaveAlliance();
               break;
            case this.layer.btn_send_message_to_alliance:
               this.prepareAllianceMsg();
         }
      }
      
      private function onChangeAllyName() : void
      {
         layoutManager.showDialog(GalaxyAllianceChangeNameDialog.NAME);
      }
      
      private function setState(param1:String) : void
      {
         switch(param1)
         {
            case this.NORMAL_MEMBER_STATE:
               this.setToNormalMemberState();
               break;
            case this.LEADER_READ_STATE:
               this.setToLeaderReadState();
               break;
            case this.LEADER_EDIT_DESCRIPTION_STATE:
               this.setToLeaderEditDescriptionState();
         }
         this._activeState = param1;
      }
      
      private function setToLeaderReadState() : void
      {
         this.layer.txt_input_alliance_description.type = TextFieldType.DYNAMIC;
         this.layer.btn_change_alliance_description.enableButton = true;
         this.layer.btn_change_alliance_name.enableButton = true;
         this.layer.btn_change_alliance_description.visible = true;
         this.layer.btn_change_alliance_name.visible = true;
         this.layer.btn_confirm_alliance_description.visible = false;
         this.layer.btn_cancel_alliance_description.visible = false;
         this.layer.btn_change_alliance_description.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_DESCRIPTION_EDIT;
         this.layer.btn_change_alliance_name.enableButton = GalaxyModel.ownAllianceData.isLeader() || GalaxyModel.ownAllianceData.isRepresentative();
         this.layer.btn_change_alliance_name.toolTipText = GalaxyModel.ownAllianceData.isLeader() || GalaxyModel.ownAllianceData.isRepresentative() ? Constants_XML_Ids.REQUEST_TT_ALLIANCE_FUNDS_ALLIANCE_NAME_EDIT : Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
      }
      
      private function setToLeaderEditDescriptionState() : void
      {
         this.layer.txt_input_alliance_description.type = TextFieldType.INPUT;
         this.layer.stage.focus = this.layer.txt_input_alliance_description;
         this.layer.txt_input_alliance_description.selectable = true;
         this.layer.btn_confirm_alliance_description.visible = true;
         this.layer.btn_cancel_alliance_description.visible = true;
         this.layer.btn_change_alliance_description.visible = false;
         this.layer.btn_confirm_alliance_description.toolTipText = Constants_XML_Ids.BUTTONS_BTN_APPLY;
         this.layer.btn_cancel_alliance_description.toolTipText = GenericTextIds.BUTTON_CANCEL;
      }
      
      private function setToNormalMemberState() : void
      {
         this.layer.txt_input_alliance_description.type = TextFieldType.DYNAMIC;
         textfieldManager.setText(this.layer.txt_input_alliance_description,GalaxyModel.ownAllianceData.allianceDescription);
         this.layer.btn_confirm_alliance_description.visible = false;
         this.layer.btn_cancel_alliance_description.visible = false;
         this.layer.btn_change_alliance_description.visible = true;
         this.layer.btn_change_alliance_name.visible = true;
         this.layer.btn_change_alliance_description.enableButton = false;
         this.layer.btn_change_alliance_name.enableButton = false;
         this.layer.btn_change_alliance_description.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
         this.layer.btn_change_alliance_name.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_LEADER_LOCKED;
      }
      
      private function computeReadState() : void
      {
         textfieldManager.setText(this.layer.txt_input_alliance_description,GalaxyModel.ownAllianceData.allianceDescription);
         if(GalaxyModel.ownAllianceData.isNormalMember)
         {
            this.setState(this.NORMAL_MEMBER_STATE);
         }
         else
         {
            this.setState(this.LEADER_READ_STATE);
         }
      }
      
      private function onAllianceDescriptionChanged() : void
      {
         textfieldManager.setText(this.layer.txt_input_alliance_description,GalaxyModel.ownAllianceData.allianceDescription);
         if(!GalaxyModel.ownAllianceData.isNormalMember)
         {
            this.setState(this.LEADER_READ_STATE);
         }
      }
      
      private function prepareAllianceMsg() : void
      {
         layoutManager.showDialog(GalaxyAllianceMassMailingDialog.NAME);
      }
      
      private function onLeaveAlliance() : void
      {
         if(GalaxyModel.ownAllianceData.memberCount == 1)
         {
            this.onLeaveAllianceAsLast();
         }
         else
         {
            this.onLeaveAllianceNormal();
         }
      }
      
      private function onLeaveAllianceNormal() : void
      {
         var _loc1_:String = Constants_XML_Ids.WARNING_TITLE_ALLIANCE_LEAVE;
         var _loc2_:String = Constants_XML_Ids.WARNING_COPY_ALLIANCE_LEAVE;
         var _loc3_:GalaxyStandardYesNoDialogProperties = new GalaxyStandardYesNoDialogProperties(_loc1_,_loc2_,this.leaveMember);
         layoutManager.showDialog(GalaxyLeaveAllianceDialog.NAME,_loc3_);
      }
      
      private function onLeaveAllianceAsLast() : void
      {
         var _loc1_:String = Constants_XML_Ids.WARNING_TITLE_ALLIANCE_LEAVE_LAST_MEMBER;
         var _loc2_:String = Constants_XML_Ids.WARNING_COPY_ALLIANCE_LEAVE_LAST_MEMBER;
         var _loc3_:GalaxyStandardYesNoDialogProperties = new GalaxyStandardYesNoDialogProperties(_loc1_,_loc2_,this.leaveMember);
         layoutManager.showDialog(GalaxyLeaveAllianceDialog.NAME,_loc3_);
      }
      
      private function leaveMember(param1:Object = null) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.AID = GalaxyModel.ownAllianceData.allianceId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceLeaveMemberVO(_loc2_));
      }
      
      private function checkAndSendDescriptionChangement() : void
      {
         var _loc1_:String = this.layer.txt_input_alliance_description.text;
         _loc1_ = TextValide.getValideSmartFoxJSONTextMessage(_loc1_);
         var _loc2_:Object = new Object();
         _loc2_.AD = _loc1_;
         _loc2_.AID = GalaxyModel.ownAllianceData.allianceId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceChangeDescriptionVO(_loc2_));
         textfieldManager.setText(this.layer.txt_input_alliance_description,GalaxyModel.ownAllianceData.allianceDescription);
      }
      
      public function get layer() : AllianceManagementLayer
      {
         return disp as AllianceManagementLayer;
      }
   }
}

