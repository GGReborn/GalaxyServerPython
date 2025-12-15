package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBuySlotDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyBuySlotDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyBuySlotDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyBuySlotDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         textFieldManager.saveAndSetText(this.costInfoDialog.txt_title,this.buySlotProperties.titleTextId);
         textFieldManager.saveAndSetText(this.costInfoDialog.txt_copy,this.buySlotProperties.copyTextId,[this.buySlotProperties.timestring]);
         textFieldManager.saveAndSetText(this.costInfoDialog.txt_copy2,Constants_XML_Ids.REQUEST_COPY_BUILDSLOT_RENT,[this.buySlotProperties.timestring]);
         this.costInfoDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.costInfoDialog.btn_ok.toolTipText = Constants_XML_Ids.BUILDPROGRESS_TT_BUILDSLOT_RENT;
         this.premiumButton = new PremiumButtonModel(this.costInfoDialog.btn_ok);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.costInfoDialog.btn_ok.textField,Constants_XML_Ids.BUILDPROGRESS_BTN_BUILDSLOT_RENT);
         this.premiumButton.premiumCosts = SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.costInfoDialog.btn_ok:
               hide();
               if(this.buySlotProperties.functionOk != null)
               {
                  this.buySlotProperties.functionOk(null);
               }
               break;
            case this.costInfoDialog.btn_close:
               if(this.buySlotProperties.functionCloseAbort != null)
               {
                  this.buySlotProperties.functionCloseAbort(null);
               }
               hide();
         }
      }
      
      protected function get costInfoDialog() : GalaxyCostInfo
      {
         return disp as GalaxyCostInfo;
      }
      
      protected function get buySlotProperties() : GalaxyBuySlotDialogProperties
      {
         return properties as GalaxyBuySlotDialogProperties;
      }
   }
}

