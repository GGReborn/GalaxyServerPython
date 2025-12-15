package com.goodgamestudios.galaxy.view.panels.mailbox.layer
{
   import com.goodgamestudios.signal.ArraySignal;
   import flash.display.DisplayObject;
   
   public class GalaxyMailAllianceLayer extends GalaxyMailboxWriteLayer
   {
      
      public var sendBtnClicked:ArraySignal = new ArraySignal();
      
      public function GalaxyMailAllianceLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function onSendBtnClick() : void
      {
         if(isSendable())
         {
            this.sendBtnClicked.signal([writeContainer.txt_subject.text,writeContainer.txt_message.text]);
         }
      }
   }
}

