package com.goodgamestudios.galaxy.view.dialogs.management
{
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.management.C2SChangeBaseNameVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.properties.GalaxyChangeBaseNameDialogProperties;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class GalaxyChangeStationNameDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyChangeStationNameDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyChangeStationNameDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.premiumButton = new PremiumButtonModel(this.changeNameDialog.btn_ok);
      }
      
      override public function show() : void
      {
         textFieldManager.saveAndSetText(this.changeNameDialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_MANAGEMENTMENU_BASE_NAME_CHANGE);
         textFieldManager.saveAndSetText(this.changeNameDialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_MANAGEMENTMENU_BASE_NAME_CHANGE);
         textFieldManager.saveAndSetText(this.changeNameDialog.btn_ok.textField,Constants_XML_Ids.REQUEST_BTN_MANAGEMENTMENU_BASE_NAME_CHANGE);
         var _loc1_:Number = SharedBalancing.BASE_CHANGE_NAME_COSTS;
         this.premiumButton.premiumCosts = _loc1_;
         textFieldManager.saveAndSetText(this.changeNameDialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
         this.changeNameDialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.changeNameDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.setText(this.changeNameDialog.txt_input_stationName,this.changeNameProperties.stationVO.stationNameString,false);
         this.setBtnState();
         this.changeNameDialog.txt_input_stationName.maxChars = BasicConstants.USERNAME_MAX_LENGTH;
         super.show();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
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
            case this.changeNameDialog.btn_ok:
               this.onConfirm();
               hide();
               break;
            case this.changeNameDialog.btn_close:
            case this.changeNameDialog.btn_cancel:
               hide();
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         this.setBtnState();
         super.onKeyUp(param1);
      }
      
      private function setBtnState() : void
      {
         var _loc1_:IOuterSpaceObjectVO = this.changeNameProperties.stationVO;
         if(this.changeNameDialog.txt_input_stationName.text == _loc1_.stationNameString)
         {
            this.changeNameDialog.btn_ok.toolTipText = Constants_XML_Ids.REQUEST_TT_MANAGEMENTMENU_BASE_NAME_CHANGE_LOCKED_EDIT_NEW;
            this.changeNameDialog.btn_ok.enableButton = false;
         }
         else if(this.changeNameDialog.txt_input_stationName.text.length == 0)
         {
            this.changeNameDialog.btn_ok.toolTipText = GenericTextIds.ERROR_NAME_EMPTY;
            this.changeNameDialog.btn_ok.enableButton = false;
         }
         else if(this.changeNameDialog.txt_input_stationName.text.length < BasicConstants.USERNAME_MIN_LENGTH)
         {
            this.changeNameDialog.btn_ok.toolTipText = GenericTextIds.ERROR_NAME_TOO_SHORT;
            this.changeNameDialog.btn_ok.enableButton = false;
         }
         else if(!TextValide.isSmartFoxValide(this.changeNameDialog.txt_input_stationName.text))
         {
            this.changeNameDialog.btn_ok.toolTipText = GenericTextIds.ERROR_NAME_INVALID;
            this.changeNameDialog.btn_ok.enableButton = false;
         }
         else
         {
            this.changeNameDialog.btn_ok.toolTipText = Constants_XML_Ids.REQUEST_TT_MANAGEMENTMENU_BASE_NAME_CHANGE;
            this.changeNameDialog.btn_ok.enableButton = true;
         }
      }
      
      private function onConfirm() : void
      {
         var _loc1_:Object = new Object();
         _loc1_.SID = this.changeNameProperties.stationVO.objectID;
         _loc1_.BN = this.changeNameDialog.txt_input_stationName.text;
         var _loc2_:C2SChangeBaseNameVO = new C2SChangeBaseNameVO(_loc1_);
         GalaxyModel.smartfoxClient.sendCommandVO(_loc2_);
      }
      
      private function get changeNameProperties() : GalaxyChangeBaseNameDialogProperties
      {
         return properties as GalaxyChangeBaseNameDialogProperties;
      }
      
      private function get changeNameDialog() : GalaxyChangeStationName
      {
         return disp as GalaxyChangeStationName;
      }
   }
}

