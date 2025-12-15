package com.goodgamestudios.galaxy.view.dialogs.help
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.help.properties.GalaxySimpleHelpDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.ingamehelp.GalaxyIngameHelpDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxySimpleHelpDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxySimpleHelpDialog";
      
      private const BASIC_TEXT_ID:String = "helpdialog_copy_";
      
      public function GalaxySimpleHelpDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         WodPicHelper.addWodPicWithClassName("Npc_3_Preview",this.dialog.npcLayer.npcHolder,0,0,1);
         this.dialog.npcLayer.npcHolder.getChildAt(0).scaleX = this.dialog.npcLayer.npcHolder.getChildAt(0).scaleX * -1;
      }
      
      override protected function applyProperties() : void
      {
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         var _loc1_:String = this.BASIC_TEXT_ID + this.dialogProperties.helpTextId.toLowerCase();
         textFieldManager.saveAndSetText(this.dialog.txt_copy,_loc1_);
         var _loc2_:Number = Math.max(this.dialog.txt_copy.textHeight + this.dialog.toIngameHelp.height + 30,141);
         this.dialog.bg.height = _loc2_;
         this.dialog.toIngameHelp.y = this.dialog.bg.y + _loc2_ - (this.dialog.toIngameHelp.height + 5);
         this.dialog.toIngameHelp.btn_help.toolTipText = Constants_XML_Ids.HELPDIALOG_TT_INGAMEHELP_LINK;
         textFieldManager.saveAndSetText(this.dialog.toIngameHelp.txt_help,Constants_XML_Ids.HELPDIALOG_COPY_INGAMEHELP_LINK);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.toIngameHelp.btn_help:
               hide();
               layoutManager.showDialog(GalaxyIngameHelpDialog.NAME);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            if(Boolean(disp) && Boolean(disp.stage))
            {
               setDialogPosition(604,410);
            }
         }
      }
      
      protected function get dialogProperties() : GalaxySimpleHelpDialogProperties
      {
         return properties as GalaxySimpleHelpDialogProperties;
      }
      
      protected function get dialog() : GalaxySimpleHelp
      {
         return disp as GalaxySimpleHelp;
      }
   }
}

