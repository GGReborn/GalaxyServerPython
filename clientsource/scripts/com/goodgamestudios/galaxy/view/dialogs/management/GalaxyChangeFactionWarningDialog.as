package com.goodgamestudios.galaxy.view.dialogs.management
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.management.C2SChangeFactionVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.properties.GalaxyChangeFactionRequestProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyChangeFactionWarningDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyChangeFactionWarningDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyChangeFactionWarningDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_confirm);
      }
      
      override public function show() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_FACTION_CHANGE);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.WARNING_COPY_FACTION_CHANGE_WARNING_ALLIANCE);
         textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.WARNING_COPY_FACTION_CHANGE_WARNING_ALLIANCE_REQUEST,[this.factionProperties.factionID + Constants_XML_Ids.NAMES_FACTION]);
         textFieldManager.saveAndSetText(this.dialog.btn_confirm.textField,Constants_XML_Ids.WARNING_BTN_FACTION_CHANGE_WARNING_ALLIANCE);
         var _loc1_:Number = SharedBalancing.PLAYER_CHANGE_FACTION_COSTS;
         this.premiumButton.premiumCosts = _loc1_;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.loadNpc(this.factionProperties.factionID);
         super.show();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_confirm:
               this.onConfirm();
               this.hide();
               break;
            case this.dialog.btn_close:
               this.hide();
         }
      }
      
      private function onConfirm() : void
      {
         var _loc1_:C2SChangeFactionVO = new C2SChangeFactionVO({"FID":this.factionProperties.factionID});
         GalaxyModel.smartfoxClient.sendCommandVO(_loc1_);
      }
      
      private function loadNpc(param1:int) : void
      {
         var _loc2_:MovieClip = this.dialog.npcLayer.npcHolder;
         GoodgameMovieClip(_loc2_).clear();
         WodPicHelper.addWodPicWithClassName("Npc_1_" + param1 + "_Preview",_loc2_,0,0,1.2,true);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function get factionProperties() : GalaxyChangeFactionRequestProperties
      {
         return properties as GalaxyChangeFactionRequestProperties;
      }
      
      private function get dialog() : GalaxyAlertWithNPC
      {
         return disp as GalaxyAlertWithNPC;
      }
   }
}

