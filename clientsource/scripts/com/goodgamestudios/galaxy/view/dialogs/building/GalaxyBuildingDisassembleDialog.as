package com.goodgamestudios.galaxy.view.dialogs.building
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueRefundComponent;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectDialog;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyBuildingDisassembleDialog extends GalaxyWorldObjectDialog
   {
      
      public static const NAME:String = "GalaxyBuildingDisassembleDialog";
      
      public function GalaxyBuildingDisassembleDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_yes.textField,Constants_XML_Ids.WARNING_BTN_BUILDING_DESTROY);
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.WARNING_TITLE_BUILDING_DESTROY);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.WARNING_COPY_BUILDING_DESTROY_REGULAR);
         textFieldManager.saveAndSetText(this.dialog.txt_level,Constants_XML_Ids.TERMS_TT_STAGE,[currentLevel.level.toString()]);
         var _loc1_:GalaxyWOValueRefundComponent = new GalaxyWOValueRefundComponent(this.dialog.refundComponent);
         _loc1_.addValues(dialogProperties.vo,1,SharedBalancing.DISASSEMBLE_BUILDING_RESOURCE_PERCENT);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_yes:
               if(dialogProperties.functionOne != null)
               {
                  dialogProperties.functionOne();
               }
               hide();
               break;
            case this.dialog.btn_no:
            case this.dialog.btn_close:
               hide();
         }
      }
      
      protected function get dialog() : GalaxyBuildingDisassemble
      {
         return disp as GalaxyBuildingDisassemble;
      }
   }
}

