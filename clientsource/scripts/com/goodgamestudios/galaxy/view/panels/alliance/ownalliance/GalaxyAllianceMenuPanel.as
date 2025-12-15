package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceRessourceDonationDialog;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySublayerPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers.GalaxyAllianceSubChatLayer;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers.GalaxyAllianceSubEffectsLayer;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers.GalaxyAllianceSubManagementLayer;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers.GalaxyAllianceSubMemberlistLayer;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers.GalaxyAllianceSubOverviewLayer;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyAllianceMenuPanel extends GalaxyCategorySublayerPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyAllianceMenuPanel";
      
      private var _sublayerSelected:String;
      
      private const ALLIANCE_SUB_OVERVIEW:String = "overview";
      
      private const ALLIANCE_SUB_EFFECTS:String = "effects";
      
      private const ALLIANCE_SUB_DIPLOMACY:String = "diplomacy";
      
      private const ALLIANCE_SUB_CHAT:String = "chat";
      
      private const ALLIANCE_SUB_MANAGEMENT:String = "management";
      
      private const ALLIANCE_SUB_MEMBERLIST:String = "members";
      
      public function GalaxyAllianceMenuPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_ALLIANCE_INFO;
      }
      
      override protected function init() : void
      {
         super.init();
         this.initButtonList();
         textFieldManager.saveAndSetText(this.allianceMenuPanel.headlineMC.txt_title_headline,Constants_XML_Ids.ALLIANCEMENU_TITLE_ALLIANCE);
         this.allianceMenuPanel.btn_alliance_diplomacy.enableButton = false;
         this.allianceMenuPanel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         _subLayer = new Dictionary();
         _subLayer[this.ALLIANCE_SUB_OVERVIEW] = new GalaxyAllianceSubOverviewLayer(this.allianceMenuPanel.layer_overview);
         _subLayer[this.ALLIANCE_SUB_EFFECTS] = new GalaxyAllianceSubEffectsLayer(this.allianceMenuPanel.layer_effects);
         _subLayer[this.ALLIANCE_SUB_CHAT] = new GalaxyAllianceSubChatLayer(this.allianceMenuPanel.layer_chat);
         _subLayer[this.ALLIANCE_SUB_MEMBERLIST] = new GalaxyAllianceSubMemberlistLayer(this.allianceMenuPanel.layer_memberlist);
         _subLayer[this.ALLIANCE_SUB_MANAGEMENT] = new GalaxyAllianceSubManagementLayer(this.allianceMenuPanel.layer_alliance_management);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.ownAllianceData.allianceDonatedRessourcesChangeSignal.add(this.onDonatedRessourceChange);
         GalaxyModel.ownAllianceData.allianceNameChangedSignal.add(this.onAllyNameChange);
      }
      
      override public function show() : void
      {
         if(!isInitialized)
         {
            this.init();
         }
         layoutManager.lockScreens();
         super.show();
         textFieldManager.saveAndSetText(this.allianceMenuPanel.btn_memberlist.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_MEMBERS);
         textFieldManager.saveAndSetText(this.allianceMenuPanel.btn_alliance_diplomacy.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_DIPLOMACY);
         textFieldManager.saveAndSetText(this.allianceMenuPanel.btn_alliance_management.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_OPTIONS);
         textFieldManager.saveAndSetText(this.allianceMenuPanel.btn_alliance_chat.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_CHAT);
         textFieldManager.saveAndSetText(this.allianceMenuPanel.btn_alliance_effects.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_PROGRESS);
         textFieldManager.saveAndSetText(this.allianceMenuPanel.btn_overview.textField,Constants_XML_Ids.ALLIANCEMENU_TITLE_OVERVIEW);
         this.allianceMenuPanel.btn_overview.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TITLE_OVERVIEW;
         this.allianceMenuPanel.btn_memberlist.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TITLE_MEMBERS;
         this.allianceMenuPanel.btn_alliance_chat.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TITLE_CHAT;
         this.allianceMenuPanel.btn_alliance_effects.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TITLE_PROGRESS;
         this.allianceMenuPanel.btn_alliance_management.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TITLE_OPTIONS;
         this.allianceMenuPanel.btn_alliance_diplomacy.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TITLE_DIPLOMACY;
         textFieldManager.saveAndSetText(this.allianceMenuPanel.txt_title_cashdesk,Constants_XML_Ids.ALLIANCEMENU_TITLE_ALLIANCE);
         textFieldManager.setText(this.allianceMenuPanel.txt_title,GalaxyModel.ownAllianceData.allianceName,false);
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_titan,String(GalaxyModel.ownAllianceData.donatedTitan));
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_energy,String(GalaxyModel.ownAllianceData.donatedEnergy));
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_silicon,String(GalaxyModel.ownAllianceData.donatedSilicon));
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_premium,String(GalaxyModel.ownAllianceData.donatedPremium));
         textFieldManager.saveAndSetText(this.allianceMenuPanel.txt_title_cashdesk,Constants_XML_Ids.ALLIANCEMENU_TITLE_FUNDS);
         this.allianceMenuPanel.btn_deposit.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_DEPOSIT;
         this._sublayerSelected = this.ALLIANCE_SUB_OVERVIEW;
         hideAllSublayer();
         this.changeSublayer(this.ALLIANCE_SUB_OVERVIEW);
      }
      
      override public function hide() : void
      {
         layoutManager.unlockScreens();
         super.hide();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.ownAllianceData.allianceDonatedRessourcesChangeSignal.remove(this.onDonatedRessourceChange);
         GalaxyModel.ownAllianceData.allianceNameChangedSignal.remove(this.onAllyNameChange);
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(this.ALLIANCE_SUB_OVERVIEW,this.allianceMenuPanel.btn_overview));
         zSortButtonList.push(new SortButtonVO(this.ALLIANCE_SUB_MEMBERLIST,this.allianceMenuPanel.btn_memberlist));
         zSortButtonList.push(new SortButtonVO(this.ALLIANCE_SUB_CHAT,this.allianceMenuPanel.btn_alliance_chat));
         zSortButtonList.push(new SortButtonVO(this.ALLIANCE_SUB_EFFECTS,this.allianceMenuPanel.btn_alliance_effects));
         zSortButtonList.push(new SortButtonVO(this.ALLIANCE_SUB_MANAGEMENT,this.allianceMenuPanel.btn_alliance_management));
         this.allianceMenuPanel.btn_alliance_diplomacy.alpha = 0.6;
         this.allianceMenuPanel.btn_alliance_diplomacy.enableButton = false;
         this.allianceMenuPanel.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.allianceMenuPanel.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         this.allianceMenuPanel.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.allianceMenuPanel.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
      }
      
      private function initButtons() : void
      {
         this.allianceMenuPanel.btn_overview.isSelected = this._sublayerSelected == this.ALLIANCE_SUB_OVERVIEW;
         this.allianceMenuPanel.btn_memberlist.isSelected = this._sublayerSelected == this.ALLIANCE_SUB_MEMBERLIST;
         this.allianceMenuPanel.btn_alliance_chat.isSelected = this._sublayerSelected == this.ALLIANCE_SUB_CHAT;
         this.allianceMenuPanel.btn_alliance_effects.isSelected = this._sublayerSelected == this.ALLIANCE_SUB_EFFECTS;
         this.allianceMenuPanel.btn_alliance_management.isSelected = this._sublayerSelected == this.ALLIANCE_SUB_MANAGEMENT;
         this.allianceMenuPanel.btn_alliance_diplomacy.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this.allianceMenuPanel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
      }
      
      private function setBtnStates() : void
      {
         this.allianceMenuPanel.btn_overview.enableButton = true;
         this.allianceMenuPanel.btn_memberlist.enableButton = true;
         this.allianceMenuPanel.btn_alliance_chat.enableButton = true;
         this.allianceMenuPanel.btn_alliance_effects.enableButton = true;
         this.allianceMenuPanel.btn_alliance_management.enableButton = true;
         this.allianceMenuPanel.btn_alliance_diplomacy.enableButton = false;
      }
      
      private function onAllyNameChange() : void
      {
         textFieldManager.setText(this.allianceMenuPanel.txt_title,GalaxyModel.ownAllianceData.allianceName,false);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.allianceMenuPanel.btn_close:
               this.hide();
               break;
            case this.allianceMenuPanel.btn_overview:
               this.changeSublayer(this.ALLIANCE_SUB_OVERVIEW);
               break;
            case this.allianceMenuPanel.btn_alliance_effects:
               this.changeSublayer(this.ALLIANCE_SUB_EFFECTS);
               break;
            case this.allianceMenuPanel.btn_alliance_chat:
               this.changeSublayer(this.ALLIANCE_SUB_CHAT);
               break;
            case this.allianceMenuPanel.btn_memberlist:
               this.changeSublayer(this.ALLIANCE_SUB_MEMBERLIST);
               break;
            case this.allianceMenuPanel.btn_alliance_management:
               this.changeSublayer(this.ALLIANCE_SUB_MANAGEMENT);
               break;
            case this.allianceMenuPanel.btn_deposit:
               layoutManager.showDialog(GalaxyAllianceRessourceDonationDialog.NAME);
               break;
            case this.allianceMenuPanel.btn_help:
               showSimpleHelpDialog(NAME,this._sublayerSelected);
         }
      }
      
      private function changeSublayer(param1:String, param2:Object = null) : void
      {
         this._sublayerSelected = param1;
         switch(this._sublayerSelected)
         {
            case this.ALLIANCE_SUB_OVERVIEW:
               changeCategory(this.ALLIANCE_SUB_OVERVIEW);
               showSublayer(_subLayer[this.ALLIANCE_SUB_OVERVIEW],null);
               break;
            case this.ALLIANCE_SUB_EFFECTS:
               changeCategory(this.ALLIANCE_SUB_EFFECTS);
               showSublayer(_subLayer[this.ALLIANCE_SUB_EFFECTS],null);
               break;
            case this.ALLIANCE_SUB_CHAT:
               changeCategory(this.ALLIANCE_SUB_CHAT);
               showSublayer(_subLayer[this.ALLIANCE_SUB_CHAT],null);
               break;
            case this.ALLIANCE_SUB_MEMBERLIST:
               changeCategory(this.ALLIANCE_SUB_MEMBERLIST);
               showSublayer(_subLayer[this.ALLIANCE_SUB_MEMBERLIST],null);
               break;
            case this.ALLIANCE_SUB_MANAGEMENT:
               changeCategory(this.ALLIANCE_SUB_MANAGEMENT);
               showSublayer(_subLayer[this.ALLIANCE_SUB_MANAGEMENT],null);
         }
         this.initButtons();
         zSortButtons(this.allianceMenuPanel);
         setCategoryButtonToTop(param1,this.allianceMenuPanel);
         this.setBtnStates();
         updateAllTextFields();
      }
      
      private function parseDonatedRessources() : void
      {
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_titan,String(GalaxyModel.ownAllianceData.donatedTitan));
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_energy,String(GalaxyModel.ownAllianceData.donatedEnergy));
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_silicon,String(GalaxyModel.ownAllianceData.donatedSilicon));
         textFieldManager.setText(this.allianceMenuPanel.txt_amount_premium,String(GalaxyModel.ownAllianceData.donatedPremium));
      }
      
      private function onDonatedRessourceChange() : void
      {
         this.parseDonatedRessources();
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
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      public function get allianceMenuPanel() : AllianceMenuPanel
      {
         return disp as AllianceMenuPanel;
      }
   }
}

