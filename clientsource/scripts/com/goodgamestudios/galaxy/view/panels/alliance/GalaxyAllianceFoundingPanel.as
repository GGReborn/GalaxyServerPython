package com.goodgamestudios.galaxy.view.panels.alliance
{
   import com.adobe.utils.StringUtil;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceFoundVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceFoundingPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyAllianceFoundingPanel";
      
      private var defaultDescriptionText:String;
      
      private var defaultNameText:String;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyAllianceFoundingPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_ALLIANCE_INFO;
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_title,Constants_XML_Ids.ALLIANCEMENU_TITLE_ALLIANCE_ESTABLISH);
         textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_name_title,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_NAME);
         textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_description_title,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_DESCRIPTION);
         this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH;
         this.allianceFoundingPanel.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.allianceFoundingPanel.txt_name_input.maxChars = Constants_Alliance.MAX_ALLIANCE_NAME_LENGTH;
         this.allianceFoundingPanel.txt_description_input.maxChars = Constants_Alliance.MAX_ALLIANCE_DECRIPTION_LENGTH;
         this.premiumButton = new PremiumButtonModel(this.allianceFoundingPanel.btn_found_alliance);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_description_input,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_DESCRIPTION_FIELD);
         textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_name_input,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_NAME);
         this.defaultDescriptionText = this.allianceFoundingPanel.txt_description_input.text;
         this.defaultNameText = this.allianceFoundingPanel.txt_name_input.text;
         layoutManager.lockScreens();
         textFieldManager.saveAndSetText(this.allianceFoundingPanel.btn_found_alliance.textField,Constants_XML_Ids.ALLIANCEMENU_BTN_ALLIANCE_ESTABLISH);
         this.premiumButton.premiumCosts = SharedBalancing.ALLIANCE_FOUND_COSTS;
         this.setBtnFoundAlliance();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.allianceFoundingPanel.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.allianceFoundingPanel.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         GalaxyModel.ownAllianceData.allianceInfoChangedSignal.add(this.onAllianceInfoChanged);
      }
      
      override public function hide() : void
      {
         super.hide();
         layoutManager.unlockScreens();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.allianceFoundingPanel.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.allianceFoundingPanel.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         GalaxyModel.ownAllianceData.allianceInfoChangedSignal.remove(this.onAllianceInfoChanged);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicStateButton && (param1.target as BasicStateButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.allianceFoundingPanel.btn_cancel:
               this.clearInputAndHide();
               break;
            case this.allianceFoundingPanel.btn_found_alliance:
               this.acceptAndFoundAlliance();
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         this.setBtnFoundAlliance();
         super.onKeyUp(param1);
      }
      
      protected function onFocusIn(param1:FocusEvent) : void
      {
         switch(param1.target)
         {
            case this.allianceFoundingPanel.txt_description_input:
               if(this.allianceFoundingPanel.txt_description_input.text == this.defaultDescriptionText)
               {
                  this.allianceFoundingPanel.txt_description_input.text = "";
               }
               break;
            case this.allianceFoundingPanel.txt_name_input:
               if(this.allianceFoundingPanel.txt_name_input.text == this.defaultNameText)
               {
                  this.allianceFoundingPanel.txt_name_input.text = "";
               }
         }
      }
      
      protected function onFocusOut(param1:FocusEvent) : void
      {
         switch(param1.target)
         {
            case this.allianceFoundingPanel.txt_description_input:
               if(!this.checkDescriptionText())
               {
                  textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_description_input,this.defaultDescriptionText);
               }
               break;
            case this.allianceFoundingPanel.txt_name_input:
               if(StringUtil.trim(this.allianceFoundingPanel.txt_name_input.text) == "")
               {
                  textFieldManager.saveAndSetText(this.allianceFoundingPanel.txt_name_input,this.defaultNameText);
               }
         }
      }
      
      private function setBtnFoundAlliance() : void
      {
         if(!this.checkName())
         {
            this.allianceFoundingPanel.btn_found_alliance.enableButton = false;
            return;
         }
         if(!this.checkDescriptionText())
         {
            this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_MISSING_DESCRIPTION;
            this.allianceFoundingPanel.btn_found_alliance.enableButton = false;
            return;
         }
         this.allianceFoundingPanel.btn_found_alliance.enableButton = true;
         this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH;
      }
      
      private function checkName() : Boolean
      {
         var _loc1_:String = this.allianceFoundingPanel.txt_name_input.text;
         if(StringUtil.trim(_loc1_) == "")
         {
            this.allianceFoundingPanel.btn_found_alliance.toolTipText = GenericTextIds.ERROR_NAME_EMPTY;
            return false;
         }
         if(!isNaN(Number(_loc1_)))
         {
            this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_MISSING_LETTERS;
            return false;
         }
         if(_loc1_.length < Constants_Alliance.MIN_ALLIANCE_NAME_LENGTH)
         {
            this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_NAME_TO_SHORT;
            return false;
         }
         if(_loc1_ == this.defaultNameText)
         {
            this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_MISSING_NAME;
            return false;
         }
         if(!TextValide.isUsernameValide(_loc1_))
         {
            this.allianceFoundingPanel.btn_found_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCE_ESTABLISH_SPECIAL_CHARACTER;
            return false;
         }
         return true;
      }
      
      private function checkDescriptionText() : Boolean
      {
         if(this.allianceFoundingPanel.txt_description_input.text == this.defaultDescriptionText)
         {
            return false;
         }
         if(StringUtil.trim(this.allianceFoundingPanel.txt_description_input.text) == "")
         {
            return false;
         }
         return true;
      }
      
      private function acceptAndFoundAlliance() : void
      {
         this.allianceFoundingPanel.btn_found_alliance.enableButton = false;
         var _loc1_:Object = new Object();
         _loc1_.AN = this.allianceFoundingPanel.txt_name_input.text;
         _loc1_.AD = this.allianceFoundingPanel.txt_description_input.text;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceFoundVO(_loc1_));
      }
      
      private function clearInputAndHide() : void
      {
         textFieldManager.setText(this.allianceFoundingPanel.txt_description_input,"");
         textFieldManager.setText(this.allianceFoundingPanel.txt_name_input,"");
         this.hide();
      }
      
      private function onAllianceInfoChanged() : void
      {
         if(GalaxyModel.ownAllianceData.playerIsAllied)
         {
            this.hide();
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
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      public function get allianceFoundingPanel() : AllianceFoundingPanel
      {
         return disp as AllianceFoundingPanel;
      }
   }
}

