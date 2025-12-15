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
   
   public class GalaxyChangeFactionRequestDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyChangeFactionRequestDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyChangeFactionRequestDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.requestDialog.btn_yes:
               this.onConfirm();
               hide();
               break;
            case this.requestDialog.btn_no:
            case this.requestDialog.btn_cancel:
               hide();
         }
      }
      
      override protected function init() : void
      {
         textFieldManager.saveAndSetText(this.requestDialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_FACTION_CHANGE);
         super.init();
         this.premiumButton = new PremiumButtonModel(this.requestDialog.btn_yes);
      }
      
      override public function show() : void
      {
         var _loc1_:int = SharedBalancing.PLAYER_CHANGE_FACTION_COSTS;
         textFieldManager.saveAndSetText(this.requestDialog.btn_yes.textField,Constants_XML_Ids.WARNING_BTN_FACTION_CHANGE_WARNING_ALLIANCE);
         this.premiumButton.premiumCosts = _loc1_;
         textFieldManager.saveAndSetText(this.requestDialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_FACTION_CHOOSE,[this.factionProperties.factionID + Constants_XML_Ids.NAMES_FACTION]);
         this.requestDialog.btn_yes.toolTipText = Constants_XML_Ids.WARNING_TT_FACTION_CHANGE_WARNING_ALLIANCE;
         textFieldManager.saveAndSetText(this.requestDialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         this.requestDialog.btn_no.toolTipText = Constants_XML_Ids.WARNING_BTN_FACTION_CHANGE_WARNING_ALLIANCE_CANCEL;
         this.loadNpc(this.factionProperties.factionID);
         super.show();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function loadNpc(param1:int) : void
      {
         var _loc2_:MovieClip = this.requestDialog.charLayer.holder;
         GoodgameMovieClip(_loc2_).clear();
         WodPicHelper.addWodPicWithClassName("Npc_1_" + param1 + "_Preview",_loc2_,0,0,1.2,true);
      }
      
      private function onConfirm() : void
      {
         var _loc1_:C2SChangeFactionVO = new C2SChangeFactionVO({"FID":this.factionProperties.factionID});
         GalaxyModel.smartfoxClient.sendCommandVO(_loc1_);
      }
      
      private function get factionProperties() : GalaxyChangeFactionRequestProperties
      {
         return properties as GalaxyChangeFactionRequestProperties;
      }
      
      private function get requestDialog() : GalaxyRequestWithNPC
      {
         return disp as GalaxyRequestWithNPC;
      }
   }
}

