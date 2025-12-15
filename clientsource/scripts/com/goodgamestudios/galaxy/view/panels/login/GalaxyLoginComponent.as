package com.goodgamestudios.galaxy.view.panels.login
{
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.constants.CommonGameStates;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.event.BasicComboboxEvent;
   import com.goodgamestudios.basic.event.LanguageDataEvent;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.model.vo.InstanceVO;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmallBlue;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyLostPasswordDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyLostPasswordDialogProperties;
   import com.goodgamestudios.language.countries.AbstractGGSCountry;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.language.countryPicker.CountrySelectComponent;
   import com.goodgamestudios.language.countryPicker.CountrySelectComponentEvent;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   
   public class GalaxyLoginComponent extends GalaxyFlashUIComponent
   {
      
      private var _defaultNameString:String = "";
      
      private var _defaultPasswordString:String = "";
      
      private var fadeIn:Boolean;
      
      private const FADE_IN_POS:int = 170;
      
      private const FADE_OUT_POS:int = 0;
      
      public var fadeSignal:NoneValueSignal = new NoneValueSignal();
      
      private var worldSelection:GalaxyComboboxComponentSmallBlue;
      
      private var selectCountryComponent:CountrySelectComponent;
      
      public function GalaxyLoginComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.worldSelection = new GalaxyComboboxComponentSmallBlue(this.loginLayer.worldSelection,"",-1,16,16,144,true);
         this.loginLayer.txt_eMail.tabIndex = 1;
         this.loginLayer.txt_password.tabIndex = 2;
         this.loginLayer.txt_password.maxChars = BasicConstants.PASSWORD_MAX_LENGTH;
         if(GalaxyModel.localData.readLoginDataSave())
         {
            this.loginLayer.btn_checkData.selected();
            this.fadeIn = false;
         }
         else
         {
            this.loginLayer.btn_checkData.deselected();
            this.fadeIn = true;
         }
         this.loginLayer.worldSelection.addEventListener(BasicComboboxEvent.COMBOBOXCHANGE,this.onSelectWorld);
         this.loginLayer.worldSelection.addEventListener(BasicComboboxEvent.COMBOBOXSELECT,this.onOpenWorldSelection);
         this.fillWorldSelection();
         this.selectCountryComponent = new CountrySelectComponent(this.loginLayer.mc_language,new CountrySelectionTooltip(),GGSCountryController.instance.availableCountries,2,BasicModel.languageData.getTextById);
      }
      
      override public function show() : void
      {
         super.show();
         this.initTextFields();
         layoutManager.onEndProgressbar();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.selectCountryComponent.setDefaultCountry(GGSCountryController.instance.currentCountry);
         this.selectCountryComponent.addEventListener(CountrySelectComponentEvent.COUNTRY_VIEW_OPENED,this.onOpenCountryList);
         this.selectCountryComponent.addEventListener(CountrySelectComponentEvent.COUNTRY_CHANGED,this.onCountrySelected);
         this.loginLayer.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.loginLayer.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         GalaxyModel.userData.loginErrorSignal.add(this.anLoginFailed);
         GalaxyModel.smartfoxClient.onNoConnectionSignal.add(this.onNoConnection);
         GalaxyModel.smartfoxClient.onConnectionSignal.add(this.onConnection);
         GGSCountryController.instance.newCountrySelected.add(this.onSelectNewCountry);
         BasicModel.languageData.addEventListener(LanguageDataEvent.XML_LOAD_COMPLETE,this.onLanguageXMLComplete);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.selectCountryComponent.removeEventListener(CountrySelectComponentEvent.COUNTRY_VIEW_OPENED,this.onOpenCountryList);
         this.selectCountryComponent.removeEventListener(CountrySelectComponentEvent.COUNTRY_CHANGED,this.onCountrySelected);
         this.loginLayer.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.loginLayer.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         GalaxyModel.userData.loginErrorSignal.remove(this.anLoginFailed);
         GalaxyModel.smartfoxClient.onNoConnectionSignal.remove(this.onNoConnection);
         GalaxyModel.smartfoxClient.onConnectionSignal.remove(this.onConnection);
         GGSCountryController.instance.newCountrySelected.remove(this.onSelectNewCountry);
         BasicModel.languageData.removeEventListener(LanguageDataEvent.XML_LOAD_COMPLETE,this.onLanguageXMLComplete);
         super.removeEventsOnHide();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.loginLayer.worldSelection.removeEventListener(BasicComboboxEvent.COMBOBOXCHANGE,this.onSelectWorld);
         this.loginLayer.worldSelection.removeEventListener(BasicComboboxEvent.COMBOBOXSELECT,this.onOpenWorldSelection);
         super.removeEventsOnDestroy();
      }
      
      public function get fadePosition() : Number
      {
         if(this.fadeIn)
         {
            return this.FADE_IN_POS;
         }
         return this.FADE_OUT_POS;
      }
      
      private function onSelectNewCountry(param1:AbstractGGSCountry) : void
      {
         this.update();
      }
      
      protected function onLanguageXMLComplete(param1:LanguageDataEvent) : void
      {
         this.update();
      }
      
      override protected function update() : void
      {
         this.fillWorldSelection();
      }
      
      private function fillWorldSelection() : void
      {
         var _loc3_:InstanceVO = null;
         var _loc4_:Object = null;
         this.worldSelection.clearItems();
         var _loc1_:Vector.<InstanceVO> = BasicModel.instanceProxy.getInstancesForActualCountry();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_] as InstanceVO;
            _loc4_ = {
               "label":_loc3_.serverName,
               "data":_loc3_
            };
            this.worldSelection.addItem(_loc4_);
            _loc2_++;
         }
         this.selectInstance(BasicModel.instanceProxy.selectedInstanceVO.instanceId);
      }
      
      private function onSelectWorld(param1:Event) : void
      {
         var _loc2_:InstanceVO = this.worldSelection.selectedData as InstanceVO;
         if(_loc2_.instanceId != BasicModel.instanceProxy.selectedInstanceVO.instanceId)
         {
            CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.SERVER_CHANGED);
            CommandController.instance.executeCommand(BasicController.COMMAND_CONNECT_TO_INSTANCEVO,_loc2_);
         }
      }
      
      private function onOpenWorldSelection(param1:BasicComboboxEvent) : void
      {
         if(param1.state == 1)
         {
            CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.SERVER_SELECTION);
         }
      }
      
      private function selectInstance(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.worldSelection.itemData.length)
         {
            if((this.worldSelection.itemData[_loc2_].data as InstanceVO).instanceId == param1)
            {
               this.worldSelection.selectItemIndex(_loc2_);
               return;
            }
            _loc2_++;
         }
         this.worldSelection.selectItemIndex(0);
      }
      
      private function initTextFields() : void
      {
         this._defaultNameString = GalaxyModel.languageData.getTextById(Constants_XML_Ids.LOGIN_COPY_USERNAME_EMAIL);
         this._defaultPasswordString = GalaxyModel.languageData.getTextById(GenericTextIds.LOGIN_PASSWORD);
         if(GalaxyModel.localData.readLoginDataUsername() != "" && GalaxyModel.localData.readLoginDataUsername() != null)
         {
            this.loginLayer.txt_password.displayAsPassword = true;
            this.textFieldManager.registerTextField(this.loginLayer.txt_password,new TextVO(TextValide.trimPassword(GalaxyModel.localData.readLoginDataPass())));
            this.textFieldManager.registerTextField(this.loginLayer.txt_eMail,new TextVO(GalaxyModel.localData.readLoginDataUsername()));
         }
         else
         {
            this.loginLayer.txt_password.displayAsPassword = false;
            this.textFieldManager.registerTextField(this.loginLayer.txt_eMail,new LocalizationVO(Constants_XML_Ids.LOGIN_COPY_USERNAME_EMAIL));
            this.textFieldManager.registerTextField(this.loginLayer.txt_password,new LocalizationVO(GenericTextIds.LOGIN_PASSWORD));
         }
         this.textFieldManager.saveAndSetText(this.loginLayer.btn_login.textField,GenericTextIds.LOGIN_LOGIN);
         this.textFieldManager.saveAndSetText(this.loginLayer.btn_lostpass.textField,GenericTextIds.LOGIN_LOSTPASSWORD);
         this.textFieldManager.saveAndSetText(this.loginLayer.txt_save,GenericTextIds.LOGIN_REMEMBERPASSWORD);
         this.setFadeState();
      }
      
      private function setFadeState() : void
      {
         if(this.fadeIn)
         {
            this.textFieldManager.saveAndSetText(this.loginLayer.btn_open.textField,GenericTextIds.LOGIN_LOGIN);
            this.loginLayer.btn_open.arrow.gotoAndStop(1);
            this.loginLayer.txt_eMail.tabEnabled = false;
            this.loginLayer.txt_password.tabEnabled = false;
         }
         else
         {
            this.textFieldManager.saveAndSetText(this.loginLayer.btn_open.textField,GenericTextIds.BUTTON_CLOSE);
            this.loginLayer.btn_open.arrow.gotoAndStop(2);
            this.loginLayer.txt_eMail.tabEnabled = true;
            this.loginLayer.txt_password.tabEnabled = true;
         }
      }
      
      protected function onOpenCountryList(param1:CountrySelectComponentEvent) : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.COUNTRY_SELECTION);
         if(this.worldSelection.isOpen)
         {
            this.worldSelection.hideItems();
         }
      }
      
      protected function onCountrySelected(param1:CountrySelectComponentEvent) : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.COUNTRY_CHANGED);
         var _loc2_:AbstractGGSCountry = param1.selectedCountry as AbstractGGSCountry;
         CommandController.instance.executeCommand(BasicController.COMMAND_CHANGE_COUNTRY,_loc2_);
      }
      
      private function onNoConnection() : void
      {
         this.loginLayer.btn_login.enableButton = false;
      }
      
      private function onConnection() : void
      {
         layoutManager.onEndProgressbar();
         this.loginLayer.btn_login.enableButton = true;
         this.initTextFields();
      }
      
      private function anLoginFailed(param1:int) : void
      {
         switch(param1)
         {
            case ErrorCodes.PLAYER_NOT_FOUND:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_LOGIN_NAME);
               break;
            case ErrorCodes.INVALID_PASSWORD:
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.ERROR_LOGIN_PASSWORD);
         }
         unlocked();
      }
      
      private function onLogin() : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.LOGIN_CLICKED);
         if(locked || !BasicModel.smartfoxClient.isConnected)
         {
            return;
         }
         if(GalaxyDialogHandler.getInstance().blockDialogs)
         {
            return;
         }
         if(this.loginLayer.txt_eMail.text == "" || TextValide.trimPassword(this.loginLayer.txt_password.text) == "" || TextValide.trimPassword(this.loginLayer.txt_password.text) == this._defaultPasswordString || !this.loginLayer.txt_password.displayAsPassword)
         {
            return;
         }
         GalaxyModel.userData.loginName = this.loginLayer.txt_eMail.text;
         GalaxyModel.userData.loginPwd = TextValide.trimPassword(this.loginLayer.txt_password.text);
         GalaxyModel.localData.saveLanguageData(GGSCountryController.instance.currentCountry.ggsCountryCode);
         lock();
         CommandController.instance.executeCommand(BasicController.COMMAND_LOGIN);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.loginLayer.btn_login:
               if(!this.loginLayer.btn_login.enabled)
               {
                  return;
               }
               this.onLogin();
               break;
            case this.loginLayer.btn_open:
               this.fadeIn = !this.fadeIn;
               this.setFadeState();
               this.fadeSignal.signal();
               break;
            case this.loginLayer.btn_checkData:
               if(this.loginLayer.btn_checkData.isSelected)
               {
                  this.loginLayer.btn_checkData.deselected();
                  GalaxyModel.localData.saveLoginData("","",false);
                  break;
               }
               this.loginLayer.btn_checkData.selected();
               break;
            case this.loginLayer.btn_lostpass:
               layoutManager.showDialog(GalaxyLostPasswordDialog.NAME,new GalaxyLostPasswordDialogProperties(GenericTextIds.LOGIN_LOSTPASSWORD_TITLE,GenericTextIds.LOGIN_LOSTPASSWORD_COPY,null,null,Constants_XML_Ids.LOGIN_BTN_LOSTPASSWORD,GenericTextIds.BUTTON_CANCEL));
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
            case this.loginLayer.txt_eMail:
               if(this.loginLayer.txt_eMail.text == this._defaultNameString)
               {
                  this.textFieldManager.registerTextField(this.loginLayer.txt_eMail,new TextVO(""));
               }
               break;
            case this.loginLayer.txt_password:
               if(TextValide.trimPassword(this.loginLayer.txt_password.text) == this._defaultPasswordString)
               {
                  this.textFieldManager.registerTextField(this.loginLayer.txt_password,new TextVO(""));
               }
               this.loginLayer.txt_password.displayAsPassword = true;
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
            case this.loginLayer.txt_eMail:
               if(this.loginLayer.txt_eMail.text == "")
               {
                  this.textFieldManager.registerTextField(this.loginLayer.txt_eMail,new TextVO(this._defaultNameString));
               }
               break;
            case this.loginLayer.txt_password:
               if(TextValide.trimPassword(this.loginLayer.txt_password.text) == "")
               {
                  this.textFieldManager.registerTextField(this.loginLayer.txt_password,new TextVO(this._defaultPasswordString));
                  this.loginLayer.txt_password.displayAsPassword = false;
               }
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         switch(param1.target)
         {
            case this.loginLayer.txt_eMail:
               if(this.loginLayer.txt_eMail.length > 0)
               {
                  CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.LOGIN_ENTER_NAME);
               }
               break;
            case this.loginLayer.txt_password:
               if(this.loginLayer.txt_password.length > 0)
               {
                  CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.LOGIN_ENTER_PASSWORD);
               }
         }
         if(param1.keyCode == Keyboard.ENTER && (param1.target == this.loginLayer.txt_eMail || param1.target == this.loginLayer.txt_password))
         {
            this.onLogin();
         }
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      private function get loginLayer() : GalaxyLoginLayer
      {
         return disp as GalaxyLoginLayer;
      }
   }
}

