package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceMembershipRequestVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailAllianceLayer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxySendAllianceApplicationDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxySendAllianceApplicationDialog";
      
      private var writeLayer:GalaxyMailAllianceLayer;
      
      public function GalaxySendAllianceApplicationDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.ALLIANCEAPPLICATION_TITLE_APPLICATION);
         this.writeLayer = new GalaxyMailAllianceLayer(this.dialog.write_container);
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         this.writeLayer.show();
         this.dialog.write_container.btn_back.visible = false;
         var _loc1_:String = GalaxyModel.externalAllianceData.allianceName;
         textFieldManager.setText(this.writeLayer.writeContainer.txt_receiver,_loc1_);
         textFieldManager.saveAndSetText(this.writeLayer.writeContainer.txt_subject,Constants_XML_Ids.ALLIANCEAPPLICATION_COPY_SUBJECT);
         this.writeLayer.writeContainer.txt_receiver.type = TextFieldType.DYNAMIC;
         this.writeLayer.writeContainer.txt_subject.type = TextFieldType.DYNAMIC;
      }
      
      private function onSendBtnClicked(param1:Array) : void
      {
         var _loc2_:String = param1[1];
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMembershipRequestVO({
            "AID":GalaxyModel.externalAllianceData.allianceId,
            "MTXT":_loc2_
         }));
         this.hide();
      }
      
      override public function hide() : void
      {
         this.writeLayer.hide();
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         this.writeLayer.sendBtnClicked.add(this.onSendBtnClicked);
         this.writeLayer.closeLayerSignal.add(this.onCloseLayer);
         super.addEventsOnShow();
      }
      
      private function onCloseLayer() : void
      {
         this.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.writeLayer.sendBtnClicked.remove(this.onSendBtnClicked);
         this.writeLayer.closeLayerSignal.remove(this.onCloseLayer);
         super.removeEventsOnHide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.btn_close:
               this.hide();
         }
         super.onClick(param1);
      }
      
      public function get dialog() : GalaxySendMessage
      {
         return disp as GalaxySendMessage;
      }
   }
}

