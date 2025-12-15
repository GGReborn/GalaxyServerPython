package com.goodgamestudios.galaxy.view.dialogs.tutorial
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.properties.GalaxyTutorialConfirmFactionDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyTutorialConfirmFactionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyTutorialConfirmFactionDialog";
      
      public function GalaxyTutorialConfirmFactionDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_yes.toolTipText = Constants_XML_Ids.REQUEST_TT_FACTION_CHOOSE;
         this.dialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_FACTION_CHOOSE);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_FACTION_CHOOSE,[this.dialogProperties.factionId + Constants_XML_Ids.NAMES_FACTION]);
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,Constants_XML_Ids.REQUEST_BTN_FACTION_CHOOSE);
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         this.dialog.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
         var _loc1_:emptyMC = this.dialog.charLayer.holder;
         _loc1_.clear();
         WodPicHelper.addWodPicWithClassName("Npc_1_" + this.dialogProperties.factionId + "_Preview",_loc1_,0,0,1.2,true);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_cancel:
            case this.dialog.btn_no:
               hide();
               break;
            case this.dialog.btn_yes:
               this.dialogProperties.confirmFunction(null);
               hide();
         }
      }
      
      private function get dialogProperties() : GalaxyTutorialConfirmFactionDialogProperties
      {
         return properties as GalaxyTutorialConfirmFactionDialogProperties;
      }
      
      private function get dialog() : GalaxyTutorialConfirmFaction
      {
         return disp as GalaxyTutorialConfirmFaction;
      }
   }
}

