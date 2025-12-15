package com.goodgamestudios.galaxy.view.dialogs.worldobject
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueRefundComponent;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectCancelDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyWorldObjectCancelProgressDialog extends GalaxyWorldObjectDialog
   {
      
      public static const NAME:String = "GalaxyWorldObjectCancelProgressDialog";
      
      public function GalaxyWorldObjectCancelProgressDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         textFieldManager.saveAndSetText(this.dialog.txt_title,this.cancelProperties.title);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,this.cancelProperties.copy);
         var _loc1_:GalaxyWOValueRefundComponent = new GalaxyWOValueRefundComponent(this.dialog.refundComponent);
         this.dialog.line.visible = _loc1_.addValues(dialogProperties.vo,this.cancelProperties.amount,SharedBalancing.CANCEL_BUILD_PROGRESS_RESOURCE_PERCENT);
         if(this.cancelProperties.closerSignal)
         {
            this.cancelProperties.closerSignal.addOnce(this.closeOnComplete);
         }
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,this.cancelProperties.buttonLabel_yes);
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,this.cancelProperties.buttonLabel_no);
      }
      
      override protected function addPic() : void
      {
      }
      
      private function closeOnComplete() : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         this.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_yes:
               _loc2_ = {
                  "WID":dialogProperties.vo.wodId,
                  "A":this.cancelProperties.amount
               };
               if(dialogProperties.functionOne != null)
               {
                  dialogProperties.functionOne(_loc2_);
               }
               this.hide();
               break;
            case this.dialog.btn_close:
            case this.dialog.btn_no:
               this.hide();
         }
      }
      
      protected function get cancelProperties() : GalaxyWorldObjectCancelDialogProperties
      {
         return properties as GalaxyWorldObjectCancelDialogProperties;
      }
      
      protected function get dialog() : GalaxyWorldObjectRefund
      {
         return disp as GalaxyWorldObjectRefund;
      }
      
      override public function hide() : void
      {
         if(this.cancelProperties.closerSignal)
         {
            this.cancelProperties.closerSignal.remove(this.closeOnComplete);
         }
         super.hide();
      }
   }
}

