package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SChangePasswordVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFullScreenInputBlocker;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class GalaxyOptionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyOptionDialog";
      
      private var defaultOldPassString:String;
      
      private var defaultNewPassString:String;
      
      private var defaultNewRepeatPassString:String;
      
      public function GalaxyOptionDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.setText(this.optionDialog.txt_version,env.versionText);
         textFieldManager.saveAndSetText(this.optionDialog.txt_title,GenericTextIds.COMMON_OPTIONS);
         textFieldManager.saveAndSetText(this.optionDialog.txt_general,GenericTextIds.COMMON_GENERAL);
         textFieldManager.saveAndSetText(this.optionDialog.txt_pass,GenericTextIds.PASSWORD_CHANGE_TITLE);
         textFieldManager.saveAndSetText(this.optionDialog.txt_quality,GenericTextIds.COMMON_QUALITY);
         textFieldManager.saveAndSetText(this.optionDialog.txt_animationText,GenericTextIds.COMMON_ANIMATION);
         textFieldManager.saveAndSetText(this.optionDialog.txt_qualityhigh,GenericTextIds.COMMON_HIGH);
         textFieldManager.saveAndSetText(this.optionDialog.txt_qualitymedium,GenericTextIds.COMMON_MEDIUM);
         textFieldManager.saveAndSetText(this.optionDialog.txt_qualitylow,GenericTextIds.COMMON_LOW);
         textFieldManager.saveAndSetText(this.optionDialog.input_pass_old,GenericTextIds.PASSWORD_CHANGE_COPY_OLDPASS);
         textFieldManager.saveAndSetText(this.optionDialog.input_pass_new,GenericTextIds.PASSWORD_CHANGE_COPY_NEWPASS);
         textFieldManager.saveAndSetText(this.optionDialog.input_pass_new_repeat,Constants_XML_Ids.OPTIONS_COPY_CHANGE_PASSWORD_REPEAT);
         this.defaultOldPassString = this.optionDialog.input_pass_old.text;
         this.defaultNewPassString = this.optionDialog.input_pass_new.text;
         this.defaultNewRepeatPassString = this.optionDialog.input_pass_new_repeat.text;
         this.optionDialog.input_pass_old.maxChars = BasicConstants.PASSWORD_MAX_LENGTH;
         this.optionDialog.input_pass_old.tabIndex = 10;
         this.optionDialog.input_pass_new.maxChars = BasicConstants.PASSWORD_MAX_LENGTH;
         this.optionDialog.input_pass_new.tabIndex = 11;
         this.optionDialog.input_pass_new_repeat.maxChars = BasicConstants.PASSWORD_MAX_LENGTH;
         this.optionDialog.input_pass_new_repeat.tabIndex = 12;
         layoutManager.viewComponentObserverManager.subscripe(new GalaxyFullScreenInputBlocker(this.optionDialog.input_pass_old));
         layoutManager.viewComponentObserverManager.subscripe(new GalaxyFullScreenInputBlocker(this.optionDialog.input_pass_new));
         layoutManager.viewComponentObserverManager.subscripe(new GalaxyFullScreenInputBlocker(this.optionDialog.input_pass_new_repeat));
         this.optionDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.optionDialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.updateButtons();
      }
      
      override public function show() : void
      {
         super.show();
         this.updateButtons();
         textFieldManager.saveAndSetText(this.optionDialog.input_pass_old,GenericTextIds.PASSWORD_CHANGE_COPY_OLDPASS);
         textFieldManager.saveAndSetText(this.optionDialog.input_pass_new,GenericTextIds.PASSWORD_CHANGE_COPY_NEWPASS);
         textFieldManager.saveAndSetText(this.optionDialog.input_pass_new_repeat,Constants_XML_Ids.OPTIONS_COPY_CHANGE_PASSWORD_REPEAT);
         this.optionDialog.input_pass_old.displayAsPassword = false;
         this.optionDialog.input_pass_new.displayAsPassword = false;
         this.optionDialog.input_pass_new_repeat.displayAsPassword = false;
         textFieldManager.saveAndSetText(this.optionDialog.btn_changepass.textField,GenericTextIds.COMMON_CHANGEPASS);
         this.optionDialog.btn_changepass.toolTipText = GenericTextIds.COMMON_CHANGEPASS;
         this.checkPasswordTextFields();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.optionDialog.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.optionDialog.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.optionDialog.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.optionDialog.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         super.removeEventsOnHide();
      }
      
      private function changePassword() : void
      {
         var _loc1_:String = this.optionDialog.input_pass_old.text;
         var _loc2_:String = this.optionDialog.input_pass_new.text;
         var _loc3_:String = this.optionDialog.input_pass_new_repeat.text;
         if(_loc2_.length < BasicConstants.PASSWORD_MIN_LENGTH || _loc1_.length < BasicConstants.PASSWORD_MIN_LENGTH)
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,GenericTextIds.REGISTER_PASSWORDSHORT_COPY));
            return;
         }
         if(!TextValide.isSmartFoxValide(_loc1_) || !TextValide.isSmartFoxValide(_loc2_))
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,GenericTextIds.REGISTER_PASSWORD_COPY));
            return;
         }
         if(_loc2_ != _loc3_)
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,GenericTextIds.GENERIC_REGISTER_PASSWORDCHANGEWRONG_COPY));
            return;
         }
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SChangePasswordVO(_loc1_,_loc2_));
         GalaxyModel.localData.saveCredsForChangePW(GalaxyModel.userData.loginName,_loc2_);
         hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.optionDialog.btn_close:
               hide();
               break;
            case this.optionDialog.mc_animationCheckBox:
               _loc2_ = GalaxyModel.localData.readAnimation();
               GalaxyModel.gfxData.animationActiveAndSave = !_loc2_;
               this.updateButtons();
               break;
            case this.optionDialog.mc_qualityhigh:
               GalaxyModel.localData.saveQuality(BasicLayoutManager.QUALITY_HIGH);
               layoutManager.changeQualityLevel(BasicLayoutManager.QUALITY_HIGH);
               this.updateButtons();
               break;
            case this.optionDialog.mc_qualitymedium:
               GalaxyModel.localData.saveQuality(BasicLayoutManager.QUALITY_MEDIUM);
               layoutManager.changeQualityLevel(BasicLayoutManager.QUALITY_MEDIUM);
               this.updateButtons();
               break;
            case this.optionDialog.mc_qualitylow:
               GalaxyModel.localData.saveQuality(BasicLayoutManager.QUALITY_LOW);
               layoutManager.changeQualityLevel(BasicLayoutManager.QUALITY_LOW);
               this.updateButtons();
               break;
            case this.optionDialog.input_pass_new:
               this.configInputPassNewIn();
               break;
            case this.optionDialog.input_pass_old:
               this.configInputPassOldIn();
               break;
            case this.optionDialog.input_pass_new_repeat:
               this.configInputPassRepeatIn();
               break;
            case this.optionDialog.btn_changepass:
               this.changePassword();
               break;
            case this.optionDialog.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      private function configInputPassOldIn() : void
      {
         if(this.optionDialog.input_pass_old.text == this.defaultOldPassString)
         {
            this.optionDialog.input_pass_old.text = "";
            this.optionDialog.input_pass_old.displayAsPassword = true;
         }
         this.checkPasswordTextFields();
      }
      
      private function configInputPassNewIn() : void
      {
         if(this.optionDialog.input_pass_new.text == this.defaultNewPassString)
         {
            this.optionDialog.input_pass_new.text = "";
            this.optionDialog.input_pass_new.displayAsPassword = true;
         }
         this.checkPasswordTextFields();
      }
      
      private function configInputPassRepeatIn() : void
      {
         if(this.optionDialog.input_pass_new_repeat.text == this.defaultNewRepeatPassString)
         {
            this.optionDialog.input_pass_new_repeat.text = "";
            this.optionDialog.input_pass_new_repeat.displayAsPassword = true;
         }
         this.checkPasswordTextFields();
      }
      
      protected function onFocusIn(param1:FocusEvent) : void
      {
         if(!param1.target)
         {
            return;
         }
         switch(param1.target)
         {
            case this.optionDialog.input_pass_new:
               this.configInputPassNewIn();
               break;
            case this.optionDialog.input_pass_old:
               this.configInputPassOldIn();
               break;
            case this.optionDialog.input_pass_new_repeat:
               this.configInputPassRepeatIn();
         }
      }
      
      private function configInputPassOldOut() : void
      {
         if(this.optionDialog.input_pass_old.length == 0)
         {
            textFieldManager.saveAndSetText(this.optionDialog.input_pass_old,GenericTextIds.PASSWORD_CHANGE_COPY_OLDPASS);
            this.optionDialog.input_pass_old.displayAsPassword = false;
         }
      }
      
      private function configInputPassNewOut() : void
      {
         if(this.optionDialog.input_pass_new.length == 0)
         {
            textFieldManager.saveAndSetText(this.optionDialog.input_pass_new,GenericTextIds.PASSWORD_CHANGE_COPY_NEWPASS);
            this.optionDialog.input_pass_new.displayAsPassword = false;
         }
      }
      
      private function configInputPassRepeatOut() : void
      {
         if(this.optionDialog.input_pass_new_repeat.length == 0)
         {
            textFieldManager.saveAndSetText(this.optionDialog.input_pass_new_repeat,Constants_XML_Ids.OPTIONS_COPY_CHANGE_PASSWORD_REPEAT);
            this.optionDialog.input_pass_new_repeat.displayAsPassword = false;
         }
      }
      
      protected function onFocusOut(param1:FocusEvent) : void
      {
         if(!param1.target)
         {
            return;
         }
         switch(param1.target)
         {
            case this.optionDialog.input_pass_new:
               this.configInputPassNewOut();
               break;
            case this.optionDialog.input_pass_old:
               this.configInputPassOldOut();
               break;
            case this.optionDialog.input_pass_new_repeat:
               this.configInputPassRepeatOut();
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         this.checkPasswordTextFields();
         super.onKeyUp(param1);
      }
      
      private function checkPasswordTextFields() : void
      {
         var _loc4_:Boolean = false;
         var _loc1_:String = this.optionDialog.input_pass_old.text;
         var _loc2_:String = this.optionDialog.input_pass_new.text;
         var _loc3_:String = this.optionDialog.input_pass_new_repeat.text;
         _loc4_ = _loc1_ == this.defaultOldPassString || _loc2_ == this.defaultNewPassString || _loc3_ == this.defaultNewRepeatPassString;
         this.optionDialog.btn_changepass.enableButton = !_loc4_;
      }
      
      private function updateButtons() : void
      {
         var _loc1_:Boolean = GalaxyModel.localData.readAnimation();
         var _loc2_:int = GalaxyModel.localData.readQuality();
         this.optionDialog.mc_animationCheckBox.gotoAndStop(_loc1_ == true ? 2 : 1);
         this.optionDialog.mc_qualityhigh.gotoAndStop(_loc2_ == BasicLayoutManager.QUALITY_HIGH ? 2 : 1);
         this.optionDialog.mc_qualitymedium.gotoAndStop(_loc2_ == BasicLayoutManager.QUALITY_MEDIUM ? 2 : 1);
         this.optionDialog.mc_qualitylow.gotoAndStop(_loc2_ == BasicLayoutManager.QUALITY_LOW ? 2 : 1);
      }
      
      private function get optionDialog() : GalaxyOptions
      {
         return disp as GalaxyOptions;
      }
   }
}

