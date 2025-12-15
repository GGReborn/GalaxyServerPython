package com.goodgamestudios.galaxy.view.dialogs.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceMassMailingVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailAllianceLayer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   
   public class GalaxyAllianceMassMailingDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyAllianceMassMailingDialog";
      
      private var writeLayer:GalaxyMailAllianceLayer;
      
      public function GalaxyAllianceMassMailingDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.ALLIANCEMENU_TT_OPTIONS_ALLIANCE_MESSAGE);
         this.writeLayer = new GalaxyMailAllianceLayer(this.dialog.write_container);
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         this.writeLayer.show();
         this.dialog.write_container.btn_back.visible = false;
         var _loc1_:String = GalaxyModel.ownAllianceData.allianceName;
         textFieldManager.setText(this.writeLayer.writeContainer.txt_receiver,_loc1_,false);
         this.writeLayer.writeContainer.txt_receiver.type = TextFieldType.DYNAMIC;
      }
      
      private function onSendBtnClicked(param1:Array) : void
      {
         var _loc2_:String = param1[0];
         var _loc3_:String = param1[1];
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceMassMailingVO({
            "T":_loc2_,
            "M":_loc3_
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

