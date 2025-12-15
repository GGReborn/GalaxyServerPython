package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SBugReportCommandVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   
   public class GalaxyFeedbackDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyFeedbackDialog";
      
      private var defaultText:String;
      
      public function GalaxyFeedbackDialog(param1:Sprite)
      {
         super(param1);
         this.dialog.txt_copy_field.maxChars = 512;
      }
      
      override protected function applyProperties() : void
      {
         this.dialog.btn_send.toolTipText = Constants_XML_Ids.FEEDBACK_TT_FEEDBACK_SEND;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.FEEDBACK_TITLE_FEEDBACK);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.FEEDBACK_COPY_FEEDBACK);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_send.textField,Constants_XML_Ids.FEEDBACK_BTN_FEEDBACK_SEND);
         textFieldManager.saveAndSetText(this.dialog.txt_copy_field,Constants_XML_Ids.FEEDBACK_COPY_FEEDBACK_FIELD);
         this.defaultText = this.dialog.txt_copy_field.text;
         textFieldManager.saveAndSetText(this.dialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
      }
      
      override public function addEventsOnShow() : void
      {
         this.dialog.txt_copy_field.addEventListener(FocusEvent.FOCUS_IN,this.onFocusInField);
         super.addEventsOnShow();
      }
      
      protected function onFocusInField(param1:FocusEvent) : void
      {
         if(this.dialog.txt_copy_field.text == this.defaultText)
         {
            this.dialog.txt_copy_field.text = "";
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         this.dialog.txt_copy_field.removeEventListener(FocusEvent.FOCUS_IN,this.onFocusInField);
         super.removeEventsOnHide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_send:
               this.sendFeedback();
               hide();
               break;
            case this.dialog.btn_cancel:
            case this.dialog.btn_close:
               hide();
         }
      }
      
      private function sendFeedback() : void
      {
         var _loc1_:String = TextValide.getCleanText(this.dialog.txt_copy_field.text);
         if(_loc1_ != "" && _loc1_ != this.defaultText)
         {
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SBugReportCommandVO(_loc1_));
         }
      }
      
      private function get dialog() : GalaxyFeedback
      {
         return disp as GalaxyFeedback;
      }
   }
}

