package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxySendMessageDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.mailbox.layer.GalaxyMailboxWriteLayer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxySendMessageDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxySendMessageDialog";
      
      private var writeLayer:GalaxyMailboxWriteLayer;
      
      public function GalaxySendMessageDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.USERINFO_COPY_MESSAGE_SEND);
         this.writeLayer = new GalaxyMailboxWriteLayer(this.dialog.write_container);
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         this.writeLayer.show();
         this.dialog.write_container.btn_back.visible = false;
         var _loc1_:String = (properties as GalaxySendMessageDialogProperties).receiverName;
         textFieldManager.setText(this.writeLayer.writeContainer.txt_receiver,_loc1_);
      }
      
      override public function hide() : void
      {
         this.writeLayer.hide();
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.messageData.messageSentSignal.add(this.onSentMessage);
         this.writeLayer.closeLayerSignal.add(this.onCloseLayer);
         super.addEventsOnShow();
      }
      
      private function onCloseLayer() : void
      {
         this.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.messageData.messageSentSignal.remove(this.onSentMessage);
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
      
      private function onSentMessage() : void
      {
         this.hide();
      }
      
      public function get dialog() : GalaxySendMessage
      {
         return disp as GalaxySendMessage;
      }
   }
}

