package com.goodgamestudios.galaxy.view.dialogs.tutorial
{
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.constants.enums.FactionType;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SSetPlayerStationNameVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.stringhelper.TextValide;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   
   public class GalaxyTutorialSetNamesDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyTutorialSetNamesDialog";
      
      public function GalaxyTutorialSetNamesDialog(param1:Sprite)
      {
         super(param1);
         this.dialog.input_stationname.maxChars = BasicConstants.USERNAME_MAX_LENGTH;
         this.dialog.input_stationname.tabIndex = 7;
      }
      
      override public function show() : void
      {
         super.show();
         this.dialog.proposal.visible = false;
         this.dialog.stationNameValidationMc.visible = false;
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,GenericTextIds.BUTTON_OKAY);
         textFieldManager.saveAndSetText(this.dialog.proposal.btn_close.textField,Constants_XML_Ids.TUTORIAL_BTN_TAKEN_NAME_ALTERNATIVE);
         var _loc1_:emptyMC = this.dialog.charLayer.holder;
         _loc1_.clear();
         WodPicHelper.addWodPicWithClassName("Npc_1_" + GalaxyModel.ownerData.getOwnInfoVO().factionId + "_Preview",_loc1_,0,0,1.2,true);
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.TUTORIAL_TITLE_NAMES_CHOOSE);
         switch(GalaxyModel.ownerData.getOwnInfoVO().factionId)
         {
            case FactionType.Servana.index:
               textFieldManager.saveAndSetText(this.dialog.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(5));
               break;
            case FactionType.LuckyStarSystem.index:
               textFieldManager.saveAndSetText(this.dialog.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(6));
               break;
            case FactionType.Protosyn.index:
               textFieldManager.saveAndSetText(this.dialog.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(7));
               break;
            default:
               textFieldManager.saveAndSetText(this.dialog.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(5));
         }
         textFieldManager.saveAndSetText(this.dialog.txt_name,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(8));
         textFieldManager.saveAndSetText(this.dialog.txt_stationname,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(9));
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.userData.setStationNameSignal.add(this.onSetStationName);
         this.dialog.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.dialog.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.setStationNameSignal.remove(this.onSetStationName);
         this.dialog.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         this.dialog.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         super.removeEventsOnHide();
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
      
      private function fillNames(param1:Array) : void
      {
         var _loc4_:BasicButton = null;
         var _loc5_:String = null;
         var _loc2_:int = 4;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.dialog.proposal.getChildByName("name" + _loc3_) as BasicButton;
            if(param1.length > _loc3_)
            {
               _loc5_ = param1[_loc3_] as Object as String;
               textFieldManager.registerTextField(_loc4_.txt_label,new TextVO(_loc5_));
               _loc4_.visible = true;
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc3_++;
         }
      }
      
      public function onSetStationName(param1:Array) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         isWaitingForServerMessage = false;
         var _loc2_:int = int(param1.shift());
         switch(_loc2_)
         {
            case ErrorCodes.ALL_OK:
               hide();
               break;
            case ErrorCodes.USAGE_OF_BADWORDS:
               _loc4_ = (param1.shift() as Object).BW;
               this.setStationNameValidationMcText(Constants_XML_Ids.ALERT_COPY_BADWORD,[this.createBadwordString(_loc4_)]);
               break;
            case ErrorCodes.NAME_INVALID_LENGTH:
            case ErrorCodes.INVALID_NAME:
               this.setStationNameValidationMcText(GenericTextIds.REGISTER_NAMENOTVALID);
               break;
            case ErrorCodes.NAME_ALREADY_IN_USE:
               textFieldManager.saveAndSetText(this.dialog.proposal.txt_copy,Constants_XML_Ids.TUTORIAL_COPY_TAKEN_BASENAME_IS_USERNAME);
               if(param1.length > 0)
               {
                  _loc3_ = (param1.shift() as Object).SNP;
                  this.onStationNameAlreadyUsed(_loc3_);
               }
               break;
            case ErrorCodes.BASE_NAME_ALREADY_IN_USE:
               textFieldManager.saveAndSetText(this.dialog.proposal.txt_copy,Constants_XML_Ids.TUTORIAL_COPY_TAKEN_BASENAME);
               if(param1.length > 0)
               {
                  _loc3_ = (param1.shift() as Object).SNP;
                  this.onStationNameAlreadyUsed(_loc3_);
               }
         }
      }
      
      private function setStationNameValidationMcText(param1:String, param2:Array = null) : void
      {
         this.dialog.stationNameValidationMc.visible = true;
         textFieldManager.saveAndSetText(this.dialog.stationNameValidationMc.txt_label,param1,param2);
         this.dialog.stationNameValidationMc.bg.width = this.dialog.stationNameValidationMc.txt_label.textWidth + 20;
         this.dialog.stationNameValidationMc.bg.height = this.dialog.stationNameValidationMc.txt_label.textHeight + 5;
      }
      
      private function onStationNameAlreadyUsed(param1:Array) : void
      {
         if(!param1)
         {
            return;
         }
         this.dialog.proposal.visible = true;
         this.dialog.stationNameValidationMc.visible = false;
         this.fillNames(param1);
      }
      
      private function sendStationName(param1:String) : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.SEND_STATIONNAME);
         if(param1.length <= 2)
         {
            this.setStationNameValidationMcText(GenericTextIds.REGISTER_NAMETOOSHORT);
            return;
         }
         if(!TextValide.isSmartFoxValide(param1) || param1 == "")
         {
            this.setStationNameValidationMcText(Constants_XML_Ids.TUTORIAL_TT_NAME_INVALID);
            return;
         }
         if(isWaitingForServerMessage)
         {
            return;
         }
         isWaitingForServerMessage = true;
         var _loc2_:C2SSetPlayerStationNameVO = new C2SSetPlayerStationNameVO(param1);
         BasicController.getInstance().sendServerMessageVOAndWait(_loc2_);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.target)
         {
            case this.dialog.input_stationname:
               this.dialog.proposal.visible = false;
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.CLICK_STATIONNAME);
               break;
            case this.dialog.btn_ok:
               this.sendStationName(this.dialog.input_stationname.text);
               break;
            case this.dialog.proposal.btn_close:
               this.dialog.proposal.visible = false;
               break;
            case this.dialog.proposal.name0:
            case this.dialog.proposal.name1:
            case this.dialog.proposal.name2:
            case this.dialog.proposal.name3:
               _loc2_ = (param1.target as BasicButton).textField.text;
               this.validateName(_loc2_);
         }
      }
      
      private function validateName(param1:String) : void
      {
         this.dialog.proposal.visible = false;
         this.dialog.input_stationname.text = param1;
      }
      
      protected function onFocusIn(param1:FocusEvent) : void
      {
         if(!param1.target)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.input_stationname:
               this.dialog.proposal.visible = false;
               CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.CLICK_STATIONNAME);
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
            case this.dialog.input_stationname:
               this.onStationNameFocusOutCheck();
         }
      }
      
      private function onStationNameFocusOutCheck() : void
      {
         this.dialog.stationNameValidationMc.visible = false;
         var _loc1_:String = this.dialog.input_stationname.text;
         if(_loc1_.length == 0)
         {
            this.setStationNameValidationMcText(GenericTextIds.ERROR_NAME_EMPTY);
         }
         else
         {
            if(_loc1_.length <= 2)
            {
               this.setStationNameValidationMcText(Constants_XML_Ids.TUTORIAL_TT_NAME_SHORT);
               return;
            }
            if(!TextValide.isSmartFoxValide(_loc1_) || _loc1_ == "")
            {
               this.setStationNameValidationMcText(Constants_XML_Ids.TUTORIAL_TT_NAMES_CHECK);
               return;
            }
         }
      }
      
      private function get dialog() : GalaxyTutorialSetNames
      {
         return disp as GalaxyTutorialSetNames;
      }
   }
}

