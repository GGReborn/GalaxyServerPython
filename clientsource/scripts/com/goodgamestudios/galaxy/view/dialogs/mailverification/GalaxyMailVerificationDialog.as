package com.goodgamestudios.galaxy.view.dialogs.mailverification
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.clientCommands.BasicVerifyPlayerMailCommand;
   import com.goodgamestudios.galaxy.constants.Constants_Assets;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   
   public class GalaxyMailVerificationDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyMailVerificationDialog";
      
      private var defaultMailString:String;
      
      private var defaultMailRepeatString:String;
      
      public function GalaxyMailVerificationDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.notificationDialog.content.bg.clear();
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_FILENAME);
         var _loc2_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_MAIL_CLASS,_loc1_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
         this.notificationDialog.content.bg.addChild(_loc2_ as DisplayObject);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.userData.mailVerificationErrorSignal.add(this.onMailVerificationError);
         this.notificationDialog.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.notificationDialog.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.mailVerificationErrorSignal.remove(this.onMailVerificationError);
         this.notificationDialog.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.notificationDialog.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         super.removeEventsOnHide();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.notificationDialog.gotoAndStop(1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.notificationDialog.content.txt_title,Constants_XML_Ids.EMAILVERIFICATION_TITLE_VERIFICATE);
         textFieldManager.saveAndSetText(this.notificationDialog.content.txt_copy,Constants_XML_Ids.EMAILVERIFICATION_COPY_VERIFICATE,[SharedBalancing.EMAIL_VALIDATION_PREMIUM.toString()]);
         textFieldManager.saveAndSetText(this.notificationDialog.content.txt_copy2,Constants_XML_Ids.EMAILVERIFICATION_COPY_VERIFICATE_EMAIL_SEND);
         textFieldManager.saveAndSetText(this.notificationDialog.content.txt_mail,Constants_XML_Ids.EMAILVERIFICATION_COPY_VERIFICATE_PROOF);
         textFieldManager.setText(this.notificationDialog.amount.txt_amount,SharedBalancing.EMAIL_VALIDATION_PREMIUM.toString());
         this.notificationDialog.content.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.notificationDialog.content.btn_ok.toolTipText = Constants_XML_Ids.EMAILVERIFICATION_TT_ICON;
         textFieldManager.saveAndSetText(this.notificationDialog.content.txt_mailInput,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL);
         this.notificationDialog.content.txt_mailInput.tabIndex = 10;
         this.defaultMailString = GalaxyModel.languageData.getTextById(Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL);
         textFieldManager.saveAndSetText(this.notificationDialog.content.txt_mailRepeat,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL_REPEAT);
         this.notificationDialog.content.txt_mailRepeat.tabIndex = 11;
         this.defaultMailRepeatString = GalaxyModel.languageData.getTextById(Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL_REPEAT);
      }
      
      override public function show() : void
      {
         super.show();
         this.notificationDialog.gotoAndPlay(1);
         this.notificationDialog.content.icon_attention.visible = false;
         this.notificationDialog.content.btn_ok.enableButton = true;
         this.notificationDialog.content.btn_ok.toolTipText = Constants_XML_Ids.EMAILVERIFICATION_BTN_VERIFICATE_EMAIL_SEND;
         textFieldManager.setText(this.notificationDialog.content.txt_attention,"");
         textFieldManager.saveAndSetText(this.notificationDialog.content.btn_ok.textField,Constants_XML_Ids.EMAILVERIFICATION_BTN_VERIFICATE_EMAIL_SEND);
      }
      
      private function onMailVerificationError(param1:String = null) : void
      {
         this.notificationDialog.content.btn_ok.enableButton = true;
         if(param1 != null)
         {
            this.notificationDialog.content.icon_attention.visible = true;
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,param1);
         }
      }
      
      private function sendVerification() : void
      {
         if(this.validateMailTextfield())
         {
            this.notificationDialog.content.icon_attention.visible = false;
            this.notificationDialog.content.btn_ok.enableButton = false;
            BasicVerifyPlayerMailCommand.sendMessage(this.notificationDialog.content.txt_mailInput.text);
         }
         else
         {
            this.notificationDialog.content.icon_attention.visible = true;
         }
      }
      
      private function validateMailTextfield() : Boolean
      {
         var _loc1_:Boolean = true;
         textFieldManager.setText(this.notificationDialog.content.txt_attention,"");
         var _loc2_:String = this.notificationDialog.content.txt_mailInput.text;
         var _loc3_:String = this.notificationDialog.content.txt_mailRepeat.text;
         if(_loc3_.length == 0)
         {
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL_FAILURE_01);
            _loc1_ = false;
         }
         if(_loc1_ && (_loc2_ == this.defaultMailString || _loc3_ == this.defaultMailRepeatString))
         {
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL_FAILURE_00);
            _loc1_ = false;
         }
         if(_loc1_ && _loc2_ != _loc3_)
         {
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL_FAILURE_02);
            _loc1_ = false;
         }
         if(_loc1_ && !TextValide.isSmartFoxValide(_loc2_))
         {
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,GenericTextIds.REGISTER_EMAIL_COPY);
            _loc1_ = false;
         }
         if(_loc1_ && _loc2_.length < 4)
         {
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,GenericTextIds.REGISTER_EMAILWRONG_COPY);
            _loc1_ = false;
         }
         if(_loc1_ && !TextValide.isEmailString(_loc2_))
         {
            textFieldManager.saveAndSetText(this.notificationDialog.content.txt_attention,GenericTextIds.REGISTER_EMAILWRONG_COPY);
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.notificationDialog.content.btn_close:
               this.hide();
               break;
            case this.notificationDialog.content.btn_ok:
               this.sendVerification();
         }
      }
      
      private function onFocusIn(param1:FocusEvent) : void
      {
         if(!param1.target)
         {
            return;
         }
         switch(param1.target)
         {
            case this.notificationDialog.content.txt_mailInput:
               if(this.notificationDialog.content.txt_mailInput.text == this.defaultMailString)
               {
                  textFieldManager.setText(this.notificationDialog.content.txt_mailInput,"");
               }
               break;
            case this.notificationDialog.content.txt_mailRepeat:
               if(this.notificationDialog.content.txt_mailRepeat.text == this.defaultMailRepeatString)
               {
                  textFieldManager.setText(this.notificationDialog.content.txt_mailRepeat,"");
               }
         }
      }
      
      private function onFocusOut(param1:FocusEvent) : void
      {
         if(!param1.target)
         {
            return;
         }
         switch(param1.target)
         {
            case this.notificationDialog.content.txt_mailInput:
               if(this.notificationDialog.content.txt_mailInput.text == "")
               {
                  textFieldManager.saveAndSetText(this.notificationDialog.content.txt_mailInput,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL);
               }
               break;
            case this.notificationDialog.content.txt_mailRepeat:
               if(this.notificationDialog.content.txt_mailRepeat.text == "")
               {
                  textFieldManager.saveAndSetText(this.notificationDialog.content.txt_mailRepeat,Constants_XML_Ids.EMAILVERIFICATION_COPY_INPUT_EMAIL_REPEAT);
               }
         }
      }
      
      protected function get notificationDialog() : MailVerificationDialog
      {
         return disp as MailVerificationDialog;
      }
   }
}

