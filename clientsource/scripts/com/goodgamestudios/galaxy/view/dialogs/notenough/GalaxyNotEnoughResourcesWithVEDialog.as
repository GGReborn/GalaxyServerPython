package com.goodgamestudios.galaxy.view.dialogs.notenough
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueMissingResourceComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumWithVEDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyNotEnoughResourcesWithVEDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyNotEnoughResourcesWithVEDialog";
      
      private var resourceComponent:GalaxyWOValueMissingResourceComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyNotEnoughResourcesWithVEDialog(param1:Sprite)
      {
         super(param1);
         this.dialog.mouseChildren = true;
         this.dialog.mouseEnabled = true;
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_yes);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.ALERT_TITLE_NOT_ENOUGH_RESOURCES);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.ALERT_COPY_NOT_ENOUGH_RESOURCES);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.resourceComponent = new GalaxyWOValueMissingResourceComponent(this.dialog.missing);
      }
      
      override public function show() : void
      {
         super.show();
         this.resourceComponent.reset();
         this.resourceComponent.show();
         this.resourceComponent.addValues(this.dialogProperties.shopComponent,this.dialogProperties.amount);
         var _loc1_:int = this.dialogProperties.shopComponent.costTitan * this.dialogProperties.amount > GalaxyModel.stationData.stationResource.titan ? int(this.dialogProperties.shopComponent.costTitan * this.dialogProperties.amount - GalaxyModel.stationData.stationResource.titan) : 0;
         var _loc2_:int = this.dialogProperties.shopComponent.costSilicon * this.dialogProperties.amount > GalaxyModel.stationData.stationResource.silicon ? int(this.dialogProperties.shopComponent.costSilicon * this.dialogProperties.amount - GalaxyModel.stationData.stationResource.silicon) : 0;
         var _loc3_:int = this.dialogProperties.shopComponent.costEnergy * this.dialogProperties.amount > GalaxyModel.stationData.stationResource.energy ? int(this.dialogProperties.shopComponent.costEnergy * this.dialogProperties.amount - GalaxyModel.stationData.stationResource.energy) : 0;
         var _loc4_:Number = SharedBalancing.calcPremiumForResources(_loc1_,_loc2_,_loc3_);
         var _loc5_:Number = this.dialogProperties.basePremium;
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,Constants_XML_Ids.BUTTONS_BTN_EXECUTE);
         textFieldManager.saveAndSetText(this.dialog.txt_premiumForResourses,Constants_XML_Ids.ALERT_COPY_MISSING_RESOURCES_LIST_RESOURCES);
         textFieldManager.setText(this.dialog.txt_premiumForResoursesValue,String(GalaxyModel.costsData.getFinalCostsPremium(_loc4_)));
         textFieldManager.saveAndSetText(this.dialog.txt_premiumBase,Constants_XML_Ids.ALERT_COPY_MISSING_RESOURCES_LIST_INSTANT);
         textFieldManager.setText(this.dialog.txt_premiumBaseValue,_loc5_.toString());
         this.premiumButton.modifyForDisplay(_loc5_);
         this.premiumButton.premiumCosts = _loc4_;
         this.dialog.btn_yes.toolTipText = Constants_XML_Ids.ALERT_TT_MISSING_RESOURCES_PREMIUM_EXECUTE;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_yes:
               if(this.dialogProperties.functionConfirm != null)
               {
                  this.dialogProperties.functionConfirm(this.dialogProperties.useAdditionalPremium,this.dialogProperties.instant,(this.dialogProperties as GalaxyUseAdditionalPremiumWithVEDialogProperties).vo);
               }
               hide();
               break;
            case this.dialog.btn_close:
               hide();
               if(this.dialogProperties.functionAbort != null)
               {
                  this.dialogProperties.functionAbort(null);
               }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      protected function get dialog() : GalaxyNotEnoughResources
      {
         return disp as GalaxyNotEnoughResources;
      }
      
      protected function get dialogProperties() : GalaxyUseAdditionalPremiumDialogProperties
      {
         return properties as GalaxyUseAdditionalPremiumDialogProperties;
      }
   }
}

