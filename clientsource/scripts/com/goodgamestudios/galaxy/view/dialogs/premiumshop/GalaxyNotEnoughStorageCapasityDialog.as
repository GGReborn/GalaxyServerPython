package com.goodgamestudios.galaxy.view.dialogs.premiumshop
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyNotEnoughStorageCapasityDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyNotEnoughStorageCapasityDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyNotEnoughStorageCapasityDialog";
      
      public function GalaxyNotEnoughStorageCapasityDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.alertDialog.txt_title,Constants_XML_Ids.WARNING_TITLE_RESOURCEPACK_LOW_CAPACITY);
         textFieldManager.saveAndSetText(this.alertDialog.txt_copy1,Constants_XML_Ids.WARNING_COPY_RESOURCEPACK_LOW_CAPACITY,[GalaxyModel.stationData.stationResource.allStorage]);
         textFieldManager.saveAndSetText(this.alertDialog.txt_copy2,Constants_XML_Ids.WARNING_COPY_RESOURCEPACK_LOW_CAPACITY_REQUEST);
         textFieldManager.saveAndSetText(this.alertDialog.txt_title_resources,Constants_XML_Ids.WARNING_COPY_RESOURCEPACK_LOW_CAPACITY_QUANTITY);
         this.alertDialog.btn_yes.toolTipText = Constants_XML_Ids.WARNING_TT_RESOURCEPACK_LOW_CAPACITY;
         this.alertDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.alertDialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.alertDialog.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.alertDialog.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.alertDialog.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.alertDialog.btn_yes.textField,Constants_XML_Ids.WARNING_BTN_RESOURCEPACK_LOW_CAPACITY);
         textFieldManager.saveAndSetText(this.alertDialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         this.setLostResources(this.standardDialogProperties.resourceGainComponent);
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.alertDialog.btn_yes,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse);
            layoutManager.tutorialLayoutElementsManager.spotOnElement(this.alertDialog.btn_yes);
         }
      }
      
      private function setLostResources(param1:ResourceGainComponent) : void
      {
         textFieldManager.setText(this.alertDialog.txt_copy_cost_energy,String(Math.max(param1.gainEnergy - GalaxyModel.stationData.stationResource.freeEnergyStorage,0)));
         textFieldManager.setText(this.alertDialog.txt_copy_cost_titan,String(Math.max(param1.gainTitan - GalaxyModel.stationData.stationResource.freeTitanStorage,0)));
         textFieldManager.setText(this.alertDialog.txt_copy_cost_silicon,String(Math.max(param1.gainSilicon - GalaxyModel.stationData.stationResource.freeSiliconStorage,0)));
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.alertDialog.btn_yes:
               hide();
               if(this.standardDialogProperties.functionYes != null)
               {
                  this.standardDialogProperties.functionYes();
               }
               break;
            case this.alertDialog.btn_close:
            case this.alertDialog.btn_no:
               hide();
         }
      }
      
      protected function get standardDialogProperties() : GalaxyNotEnoughStorageCapasityDialogProperties
      {
         return properties as GalaxyNotEnoughStorageCapasityDialogProperties;
      }
      
      protected function get alertDialog() : GalaxyNotEnoughCapacity
      {
         return disp as GalaxyNotEnoughCapacity;
      }
   }
}

