package com.goodgamestudios.galaxy.view.panels.login
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.constants.CommonGameStates;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.panels.login.components.AGBLinkComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.misc.TextFieldWatcher;
   import com.goodgamestudios.misc.ValueCollection;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import com.goodgamestudios.textfield.textfield.constants.GGSVerticalAlign;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   
   public class GalaxyRegistrationComponent extends GalaxyFlashUIComponent
   {
      
      private var defaultPassword:String;
      
      private var passwordValide:Boolean;
      
      private var defaultMail:String;
      
      private var eMailValide:Boolean;
      
      private var nameValide:Boolean;
      
      private var defaultName:String;
      
      private const INPUTCORRECTCOLOR:uint = 4978329;
      
      private const INPUTTODOCOLOR:uint = 53247;
      
      protected var colorMatrix:ColorMatrix = new ColorMatrix();
      
      private var wrongPlayerName:Boolean = false;
      
      private var agbLink:AGBLinkComponent;
      
      private var nameInputTextField:IBasicGGSTextField;
      
      public function GalaxyRegistrationComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.registerLayer.txt_name.tabIndex = 4;
         this.registerLayer.txt_name.tabEnabled = true;
         this.registerLayer.txt_eMail.tabIndex = 5;
         this.registerLayer.txt_eMail.tabEnabled = true;
         this.registerLayer.txt_eMail.maxChars = BasicConstants.EMAIL_MAX_LENGTH;
         this.registerLayer.txt_password.tabIndex = 6;
         this.agbLink = new AGBLinkComponent(this.registerLayer.agb_link);
      }
      
      override public function show() : void
      {
         super.show();
         this.update();
         this.registerLayer.txt_name.setSelection(0,this.registerLayer.txt_name.length);
         this.registerLayer.nameValidationMc.visible = false;
         this.registerLayer.nameValidationOutline.visible = false;
         this.registerLayer.eMailValidationMc.visible = false;
         this.registerLayer.emailValidationOutline.visible = false;
         this.registerLayer.passwordValidationMc.visible = false;
         this.registerLayer.passwordValidationOutline.visible = false;
         var _loc1_:IBasicGGSTextField = this.textFieldManager.registerTextField(this.registerLayer.btn_register.textField,new LocalizationVO(Constants_XML_Ids.REGISTRATION_COPY_PLAY_NOW));
         _loc1_.verticalAlign = GGSVerticalAlign.MIDDLE;
         this.textFieldManager.saveAndSetText(this.registerLayer.proposal.btn_close.textField,Constants_XML_Ids.REGISTRATION_BTN_TAKEN_NAME_ALTERNATIVE);
         this.registerLayer.btn_register.toolTipText = GenericTextIds.GENERIC_REGISTER_BUTTON_TEXT_2;
         this.registerLayer.proposal.visible = false;
         this.resetConfirmStep();
         this.registerLayer.step_name.gotoAndStop(2);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.smartfoxClient.onNoConnectionSignal.add(this.onNoConnection);
         GalaxyModel.smartfoxClient.onConnectionSignal.add(this.onConnection);
         disp.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         disp.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         GalaxyModel.userData.setNameSignal.add(this.onSetName);
         TextFieldWatcher.watchTextField(this.registerLayer.txt_eMail,TextFieldWatcher.RULE_EMAIL,this.onChangeMailInput,BasicConstants.EMAIL_MIN_LENGTH,true);
         TextFieldWatcher.watchTextField(this.registerLayer.txt_password,TextFieldWatcher.RULE_USERNAME,this.onChangePasswordInput,BasicConstants.PASSWORD_MIN_LENGTH,true);
         TextFieldWatcher.watchTextField(this.registerLayer.txt_name,TextFieldWatcher.RULE_USERNAME,this.onChangeNameInput,BasicConstants.USERNAME_MIN_LENGTH,true);
         GalaxyModel.userData.registrationErrorSignal.add(this.onWrongRegisterParams);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.smartfoxClient.onNoConnectionSignal.remove(this.onNoConnection);
         GalaxyModel.smartfoxClient.onConnectionSignal.remove(this.onConnection);
         disp.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         disp.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         GalaxyModel.userData.setNameSignal.remove(this.onSetName);
         TextFieldWatcher.stopWatchingTextField(this.registerLayer.txt_eMail);
         TextFieldWatcher.stopWatchingTextField(this.registerLayer.txt_password);
         TextFieldWatcher.stopWatchingTextField(this.registerLayer.txt_name);
         GalaxyModel.userData.registrationErrorSignal.remove(this.onWrongRegisterParams);
         super.removeEventsOnHide();
      }
      
      override protected function onRemovedFromStage(param1:Event) : void
      {
         this.agbLink.dispose();
         super.onRemovedFromStage(param1);
      }
      
      override protected function update() : void
      {
         this.defaultName = GalaxyModel.languageData.getTextById(GenericTextIds.COMMON_USERNAME);
         this.registerLayer.txt_name.maxChars = int.MAX_VALUE;
         this.nameInputTextField = this.textFieldManager.registerTextField(this.registerLayer.txt_name,new LocalizationVO(GenericTextIds.COMMON_USERNAME));
         this.defaultMail = GalaxyModel.languageData.getTextById(Constants_XML_Ids.REGISTRATION_COPY_EMAIL);
         this.textFieldManager.registerTextField(this.registerLayer.txt_eMail,new LocalizationVO(Constants_XML_Ids.REGISTRATION_COPY_EMAIL));
         this.defaultPassword = GalaxyModel.languageData.getTextById(Constants_XML_Ids.REGISTRATION_COPY_PASSWORD);
         this.textFieldManager.registerTextField(this.registerLayer.txt_password,new LocalizationVO(Constants_XML_Ids.REGISTRATION_COPY_PASSWORD));
         this.registerLayer.txt_password.displayAsPassword = false;
         this.registerLayer.txt_password.maxChars = int.MAX_VALUE;
         this.agbLink.update(this.env.urlAGB);
      }
      
      private function onNoConnection() : void
      {
         this.registerLayer.btn_register.enableButton = false;
      }
      
      private function onConnection() : void
      {
         this.registerLayer.btn_register.enableButton = true;
      }
      
      private function onChangeNameInput(param1:int) : void
      {
         if(param1 == TextFieldWatcher.ERRORCODE_ALL_OK && this.nameValide)
         {
            this.highLiteConfirmStep();
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
            this.registerLayer.step_name.gotoAndStop(1);
            this.registerLayer.step_name.mc.filters = [this.colorMatrix.filter];
         }
         else
         {
            this.registerLayer.step_name.mc.filters = [];
            this.resetConfirmStep();
         }
      }
      
      private function onChangeMailInput(param1:int) : void
      {
         if(param1 == TextFieldWatcher.ERRORCODE_ALL_OK && this.passwordValide)
         {
            this.highLiteConfirmStep();
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
            this.registerLayer.step_eMail.gotoAndStop(1);
            this.registerLayer.step_eMail.mc.filters = [this.colorMatrix.filter];
         }
         else
         {
            this.registerLayer.step_eMail.mc.filters = [];
            this.resetConfirmStep();
         }
      }
      
      private function onChangePasswordInput(param1:int) : void
      {
         if(this.registerLayer.txt_password.length >= BasicConstants.PASSWORD_MIN_LENGTH && param1 == TextFieldWatcher.ERRORCODE_ALL_OK && TextValide.isSmartFoxValide(this.registerLayer.txt_password.text) && this.eMailValide)
         {
            this.validatePasswordTextfield(false);
            this.highLiteConfirmStep();
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
            this.registerLayer.step_Password.gotoAndStop(1);
            this.registerLayer.step_Password.mc.filters = [this.colorMatrix.filter];
         }
         else
         {
            this.registerLayer.step_Password.mc.filters = [];
            this.resetConfirmStep();
         }
      }
      
      private function onSetName(param1:Array) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:int = int(param1.shift());
         switch(_loc2_)
         {
            case ErrorCodes.ALL_OK:
               TextFieldWatcher.stopWatchingTextField(this.registerLayer.txt_name);
               this.registerLayer.nameValidationMc.visible = false;
               this.wrongPlayerName = false;
               BasicModel.localData.saveLoginData(this.registerLayer.txt_name.text,BasicModel.localData.readLoginDataPass(),true);
               break;
            case ErrorCodes.USAGE_OF_BADWORDS:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_BADWORD);
               _loc4_ = (param1.shift() as Object).BW;
               this.setNameValidationMcText(Constants_XML_Ids.ALERT_COPY_BADWORD,[this.createBadwordString(_loc4_)]);
               break;
            case ErrorCodes.INVALID_NAME:
            case ErrorCodes.NAME_INVALID_LENGTH:
               this.setNameValidationMcText(GenericTextIds.REGISTER_NAMENOTVALID);
               break;
            case ErrorCodes.NAME_ALREADY_IN_USE:
               this.textFieldManager.saveAndSetText(this.registerLayer.proposal.txt_copy,Constants_XML_Ids.REGISTRATION_COPY_TAKEN_USERNAME);
               if(param1.length > 0)
               {
                  _loc3_ = (param1.shift() as Object).NP;
                  this.onNameAlreadyUsed(_loc3_);
               }
               break;
            case ErrorCodes.BASE_NAME_ALREADY_IN_USE:
               this.textFieldManager.saveAndSetText(this.registerLayer.proposal.txt_copy,Constants_XML_Ids.TUTORIAL_COPY_TAKEN_USERNAME_IS_BASENAME);
               if(param1.length > 0)
               {
                  _loc3_ = (param1.shift() as Object).NP;
                  this.onNameAlreadyUsed(_loc3_);
               }
         }
      }
      
      private function onWrongRegisterParams(param1:int) : void
      {
         switch(param1)
         {
            case ErrorCodes.NAME_ALREADY_IN_USE:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_EXISTS);
               this.setNameValidationMcText(GenericTextIds.REGISTER_NAMEALREADYUSED);
               break;
            case ErrorCodes.NAME_INVALID_LENGTH:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_INVALID);
               this.setNameValidationMcText(GenericTextIds.REGISTER_NAMETOOSHORT);
               break;
            case ErrorCodes.INVALID_NAME:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_INVALID);
               this.setNameValidationMcText(GenericTextIds.REGISTER_NAMENOTVALID);
               break;
            case ErrorCodes.EMAIL_ALREADY_IN_USE:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_MAIL_EXISTS);
               this.setEMailValidationMcText(GenericTextIds.REGISTER_ERROR_ACCOUNTALREADYEXISTS);
               break;
            case ErrorCodes.INVALID_EMAIL:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_MAIL_INVALID);
               this.setEMailValidationMcText(GenericTextIds.REGISTER_EMAILWRONG_COPY);
               break;
            case ErrorCodes.INVALID_PASSWORD:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_PASS_INVALID);
               this.setPasswordValidationMcText(GenericTextIds.REGISTER_PASSWORDWRONG_COPY);
         }
      }
      
      private function highLiteConfirmStep() : void
      {
         this.registerLayer.step_Confirm.gotoAndStop(1);
         if(this.nameValide && this.passwordValide && this.eMailValide)
         {
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
            this.registerLayer.step_Confirm.filters = [this.colorMatrix.filter];
            this.registerLayer.step_Confirm.gotoAndPlay(1);
         }
      }
      
      private function resetConfirmStep() : void
      {
         this.registerLayer.step_Confirm.gotoAndStop(1);
         this.registerLayer.step_Confirm.filters = [];
      }
      
      private function onNameAlreadyUsed(param1:Array) : void
      {
         this.wrongPlayerName = true;
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_EXISTS);
         if(!param1)
         {
            return;
         }
         this.registerLayer.proposal.visible = true;
         this.registerLayer.nameValidationMc.visible = false;
         this.fillNames(param1);
      }
      
      private function fillNames(param1:Array) : void
      {
         var _loc4_:BasicButton = null;
         var _loc5_:String = null;
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_DIALOG_CHOOSE_NAME);
         var _loc2_:int = 4;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.registerLayer.proposal.getChildByName("name" + _loc3_) as BasicButton;
            if(param1.length > _loc3_)
            {
               _loc5_ = param1[_loc3_] as Object as String;
               this.textFieldManager.registerTextField(_loc4_.txt_label,new TextVO(_loc5_));
               _loc4_.visible = true;
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc3_++;
         }
      }
      
      private function setProposalName(param1:String) : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.PICKED_SUGGESTED_USERNAME);
         this.registerLayer.proposal.visible = false;
         if(this.wrongPlayerName)
         {
            this.wrongPlayerName = false;
            this.textFieldManager.registerTextField(this.registerLayer.txt_name,new TextVO(param1));
         }
      }
      
      private function createBadwordString(param1:Array) : String
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            _loc3_ = _loc3_.charAt(0).toUpperCase() + _loc3_.slice(1);
            _loc2_.push(_loc3_);
         }
         return _loc2_.join(" ");
      }
      
      private function register() : void
      {
         var _loc2_:Boolean = false;
         if(locked)
         {
            return;
         }
         var _loc1_:int = 3;
         var _loc3_:int = 0;
         if(!this.nameTextfieldFilled(false) && !this.mailTextfieldFilled(false) && !this.passwordTextfieldFilled(false))
         {
            CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_CLICK_REGISTER_WITHOUT_DATA);
            return;
         }
         if(this.nameTextfieldFilled())
         {
            _loc3_++;
         }
         if(_loc3_ == 1 && this.mailTextfieldFilled())
         {
            _loc3_++;
         }
         if(_loc3_ == 2 && this.passwordTextfieldFilled())
         {
            _loc3_++;
         }
         if(_loc3_ < _loc1_)
         {
            return;
         }
         _loc2_ = true;
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.CLICK_REGISTER_WITH_DATA);
         if(!this.validateNameTextfield(_loc2_) || !this.validateMailTextfield(_loc2_) || !this.validatePasswordTextfield(_loc2_))
         {
            return;
         }
         lock();
         var _loc4_:ValueCollection = new ValueCollection();
         _loc4_.add(this.registerLayer.txt_name.text);
         _loc4_.add(this.registerLayer.txt_eMail.text);
         _loc4_.add(this.registerLayer.txt_password.text);
         CommandController.instance.executeCommand(BasicController.COMMAND_REGISTER_USER,_loc4_);
      }
      
      private function validateNameTextfield(param1:Boolean = true) : Boolean
      {
         var _loc2_:Boolean = false;
         this.registerLayer.nameValidationMc.visible = false;
         this.registerLayer.nameValidationOutline.visible = false;
         _loc2_ = this.nameTextfieldFilled(false);
         if(this.registerLayer.txt_name.length < BasicConstants.USERNAME_MIN_LENGTH)
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_TOO_SHORT);
            }
            this.setNameValidationMcText(GenericTextIds.REGISTER_NAMETOOSHORT);
            _loc2_ = false;
         }
         if(_loc2_ && (!TextValide.isSmartFoxValide(this.registerLayer.txt_name.text) || !TextValide.isUsernameValide(this.registerLayer.txt_name.text)))
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_INVALID);
            }
            this.setNameValidationMcText(Constants_XML_Ids.REGISTRATION_TT_NAME_INVALID);
            _loc2_ = false;
         }
         if(_loc2_)
         {
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
         }
         else
         {
            this.colorMatrix.fill(this.INPUTTODOCOLOR);
         }
         this.registerLayer.step_name.mc.filters = [this.colorMatrix.filter];
         this.nameValide = _loc2_;
         return _loc2_;
      }
      
      private function validateMailTextfield(param1:Boolean = true) : Boolean
      {
         var _loc2_:Boolean = false;
         this.registerLayer.eMailValidationMc.visible = false;
         this.registerLayer.emailValidationOutline.visible = false;
         _loc2_ = this.mailTextfieldFilled(false);
         if(_loc2_ && !TextValide.isSmartFoxValide(this.registerLayer.txt_eMail.text))
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_MAIL_INVALID);
            }
            this.setEMailValidationMcText(GenericTextIds.REGISTER_EMAIL_COPY);
            _loc2_ = false;
         }
         if(_loc2_ && this.registerLayer.txt_eMail.length < BasicConstants.EMAIL_MIN_LENGTH)
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_MAIL_TOO_SHORT);
            }
            this.setEMailValidationMcText(GenericTextIds.REGISTER_EMAILWRONG_COPY);
            _loc2_ = false;
         }
         if(_loc2_ && !TextValide.isEmailString(this.registerLayer.txt_eMail.text))
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_MAIL_INVALID);
            }
            this.setEMailValidationMcText(GenericTextIds.REGISTER_EMAILWRONG_COPY);
            _loc2_ = false;
         }
         if(_loc2_)
         {
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
         }
         else
         {
            this.colorMatrix.fill(this.INPUTTODOCOLOR);
         }
         this.registerLayer.step_eMail.mc.filters = [this.colorMatrix.filter];
         this.eMailValide = _loc2_;
         return _loc2_;
      }
      
      private function validatePasswordTextfield(param1:Boolean = true) : Boolean
      {
         var _loc2_:Boolean = false;
         this.registerLayer.passwordValidationMc.visible = false;
         this.registerLayer.passwordValidationOutline.visible = false;
         _loc2_ = this.passwordTextfieldFilled(false);
         if(_loc2_ && this.registerLayer.txt_password.length < BasicConstants.PASSWORD_MIN_LENGTH)
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_PASS_TOO_SHORT);
            }
            this.setPasswordValidationMcText(GenericTextIds.REGISTER_PASSWORDSHORT_COPY);
            _loc2_ = false;
         }
         if(_loc2_ && !TextValide.isSmartFoxValide(this.registerLayer.txt_password.text))
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_PASS_INVALID);
            }
            this.setPasswordValidationMcText(GenericTextIds.REGISTER_PASSWORD_INVALID);
            _loc2_ = false;
         }
         if(_loc2_)
         {
            this.colorMatrix.fill(this.INPUTCORRECTCOLOR);
         }
         else
         {
            this.colorMatrix.fill(this.INPUTTODOCOLOR);
         }
         this.registerLayer.step_Password.mc.filters = [this.colorMatrix.filter];
         this.passwordValide = _loc2_;
         return _loc2_;
      }
      
      private function nameTextfieldFilled(param1:Boolean = true) : Boolean
      {
         var _loc2_:Boolean = true;
         if(this.registerLayer.txt_name.text == "" || this.registerLayer.txt_name.text == this.defaultName)
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_NAME_EMPTY);
            }
            this.setNameValidationMcText(Constants_XML_Ids.REGISTRATION_TT_NAMES_CHECK);
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      private function mailTextfieldFilled(param1:Boolean = true) : Boolean
      {
         var _loc2_:Boolean = true;
         if(this.registerLayer.txt_eMail.length == 0 || this.registerLayer.txt_eMail.text == this.defaultMail)
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_MAIL_EMPTY);
            }
            this.setEMailValidationMcText(GenericTextIds.ERROR_MAIL_EMPTY);
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      private function passwordTextfieldFilled(param1:Boolean = true) : Boolean
      {
         var _loc2_:Boolean = true;
         if(this.registerLayer.txt_password.text == this.defaultPassword || this.registerLayer.txt_password.length == 0 || TextValide.trimPassword(this.registerLayer.txt_password.text) == "")
         {
            if(param1)
            {
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_PASS_EMPTY);
            }
            this.setPasswordValidationMcText(GenericTextIds.REGISTER_PASSWORD_COPY);
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      private function setNameValidationMcText(param1:String, param2:Array = null) : void
      {
         this.registerLayer.nameValidationOutline.visible = true;
         this.registerLayer.nameValidationMc.visible = true;
         this.textFieldManager.saveAndSetText(this.registerLayer.nameValidationMc.txt_label,param1,param2);
         this.registerLayer.nameValidationMc.bg.width = this.registerLayer.nameValidationMc.txt_label.textWidth + 20;
         this.registerLayer.nameValidationMc.bg.height = this.registerLayer.nameValidationMc.txt_label.textHeight + 5;
      }
      
      private function setEMailValidationMcText(param1:String) : void
      {
         this.registerLayer.emailValidationOutline.visible = true;
         this.registerLayer.eMailValidationMc.visible = true;
         this.textFieldManager.saveAndSetText(this.registerLayer.eMailValidationMc.txt_label,param1);
         this.registerLayer.eMailValidationMc.bg.width = this.registerLayer.eMailValidationMc.txt_label.textWidth + 20;
         this.registerLayer.eMailValidationMc.bg.height = this.registerLayer.eMailValidationMc.txt_label.textHeight + 5;
      }
      
      private function setPasswordValidationMcText(param1:String) : void
      {
         this.registerLayer.passwordValidationOutline.visible = true;
         this.registerLayer.passwordValidationMc.visible = true;
         this.textFieldManager.saveAndSetText(this.registerLayer.passwordValidationMc.txt_label,param1);
         this.registerLayer.passwordValidationMc.bg.width = this.registerLayer.passwordValidationMc.txt_label.textWidth + 20;
         this.registerLayer.passwordValidationMc.bg.height = this.registerLayer.passwordValidationMc.txt_label.textHeight + 5;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         super.onClick(param1);
         switch(param1.target)
         {
            case this.registerLayer.btn_register:
               if(!(param1.target as MovieClip).enabled)
               {
                  return;
               }
               this.register();
               break;
            case this.registerLayer.proposal.btn_close:
               this.registerLayer.proposal.visible = false;
               this.nameInputTextField.setFocus();
               this.nameInputTextField.setSelection(0,this.nameInputTextField.text.length);
               break;
            case this.registerLayer.proposal.name0:
            case this.registerLayer.proposal.name1:
            case this.registerLayer.proposal.name2:
            case this.registerLayer.proposal.name3:
               _loc2_ = (param1.target as BasicButton).textField.text;
               this.setProposalName(_loc2_);
         }
      }
      
      protected function onFocusIn(param1:FocusEvent) : void
      {
         if(!param1.target)
         {
            return;
         }
         switch(param1.target)
         {
            case this.registerLayer.txt_name:
               this.registerLayer.proposal.visible = false;
               this.registerLayer.txt_name.maxChars = BasicConstants.USERNAME_MAX_LENGTH;
               if(this.registerLayer.txt_name.text == this.defaultName)
               {
                  this.textFieldManager.registerTextField(this.registerLayer.txt_name,new TextVO(""));
               }
               if(!this.nameValide)
               {
                  this.registerLayer.step_name.gotoAndStop(2);
               }
               this.registerLayer.nameValidationMc.visible = false;
               break;
            case this.registerLayer.txt_eMail:
               if(this.registerLayer.txt_eMail.text == this.defaultMail)
               {
                  this.textFieldManager.registerTextField(this.registerLayer.txt_eMail,new TextVO(""));
               }
               if(!this.eMailValide)
               {
                  this.registerLayer.step_eMail.gotoAndStop(2);
               }
               this.registerLayer.eMailValidationMc.visible = false;
               break;
            case this.registerLayer.txt_password:
               if(TextValide.trimPassword(this.registerLayer.txt_password.text) == this.defaultPassword)
               {
                  this.textFieldManager.registerTextField(this.registerLayer.txt_password,new TextVO(""));
               }
               this.registerLayer.txt_password.displayAsPassword = true;
               this.registerLayer.txt_password.maxChars = BasicConstants.PASSWORD_MAX_LENGTH;
               if(!this.passwordValide)
               {
                  this.registerLayer.step_Password.gotoAndStop(2);
               }
               this.onChangePasswordInput(0);
               this.registerLayer.passwordValidationMc.visible = false;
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
            case this.registerLayer.txt_name:
               if(this.registerLayer.txt_name.text == "")
               {
                  this.registerLayer.step_name.gotoAndStop(1);
                  this.validateNameTextfield(false);
                  this.registerLayer.txt_name.maxChars = int.MAX_VALUE;
                  this.textFieldManager.registerTextField(this.registerLayer.txt_name,new TextVO(this.defaultName));
                  return;
               }
               this.registerLayer.step_name.gotoAndStop(1);
               this.validateNameTextfield(false);
               break;
            case this.registerLayer.txt_eMail:
               if(this.registerLayer.txt_eMail.text == "")
               {
                  this.registerLayer.step_eMail.gotoAndStop(1);
                  this.validateMailTextfield(false);
                  this.textFieldManager.setText(this.registerLayer.txt_eMail,this.defaultMail);
                  return;
               }
               this.registerLayer.step_eMail.gotoAndStop(1);
               this.validateMailTextfield(false);
               break;
            case this.registerLayer.txt_password:
               if(TextValide.trimPassword(this.registerLayer.txt_password.text) == "")
               {
                  this.registerLayer.step_Password.gotoAndStop(1);
                  this.validatePasswordTextfield(false);
                  this.textFieldManager.setText(this.registerLayer.txt_password,this.defaultPassword);
                  this.registerLayer.txt_password.maxChars = int.MAX_VALUE;
                  this.registerLayer.txt_password.displayAsPassword = false;
                  return;
               }
               this.registerLayer.step_Password.gotoAndStop(1);
               this.validatePasswordTextfield(false);
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         switch(param1.target)
         {
            case this.registerLayer.txt_name:
               if(this.registerLayer.txt_name.length > 0)
               {
                  CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ENTER_NAME);
               }
               break;
            case this.registerLayer.txt_eMail:
               if(this.registerLayer.txt_eMail.length > 0)
               {
                  CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ENTER_EMAIL);
               }
               break;
            case this.registerLayer.txt_password:
               if(this.registerLayer.txt_password.length > 0)
               {
                  CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ENTER_PASSWORD);
               }
         }
         switch(param1.target)
         {
            case this.registerLayer.txt_eMail:
            case this.registerLayer.txt_password:
            case this.registerLayer.txt_name:
               if(param1.keyCode == Keyboard.ENTER)
               {
                  this.register();
               }
         }
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      private function get registerLayer() : GalaxyRegisterLayer
      {
         return disp as GalaxyRegisterLayer;
      }
   }
}

