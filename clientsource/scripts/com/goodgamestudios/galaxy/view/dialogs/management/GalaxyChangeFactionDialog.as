package com.goodgamestudios.galaxy.view.dialogs.management
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.FactionType;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.Faction;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.properties.GalaxyChangeFactionRequestProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyChangeFactionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyChangeFactionDialog";
      
      private var factionId:int;
      
      public function GalaxyChangeFactionDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_close.visible = true;
         this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
      }
      
      override public function show() : void
      {
         super.show();
         this.resetButtons();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.userData.setFactionSignal.add(this.onSetFaction);
         this.dialog.mc_A.addEventListener(MouseEvent.ROLL_OVER,this.onOverFaction);
         this.dialog.mc_B.addEventListener(MouseEvent.ROLL_OVER,this.onOverFaction);
         this.dialog.mc_C.addEventListener(MouseEvent.ROLL_OVER,this.onOverFaction);
         this.dialog.mc_A.addEventListener(MouseEvent.ROLL_OUT,this.onOutFaction);
         this.dialog.mc_B.addEventListener(MouseEvent.ROLL_OUT,this.onOutFaction);
         this.dialog.mc_C.addEventListener(MouseEvent.ROLL_OUT,this.onOutFaction);
         GalaxyModel.userData.setFactionSignal.add(this.onFactionSet);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.setFactionSignal.remove(this.onSetFaction);
         this.dialog.mc_A.removeEventListener(MouseEvent.ROLL_OVER,this.onOverFaction);
         this.dialog.mc_B.removeEventListener(MouseEvent.ROLL_OVER,this.onOverFaction);
         this.dialog.mc_C.removeEventListener(MouseEvent.ROLL_OVER,this.onOverFaction);
         this.dialog.mc_A.removeEventListener(MouseEvent.ROLL_OUT,this.onOutFaction);
         this.dialog.mc_B.removeEventListener(MouseEvent.ROLL_OUT,this.onOutFaction);
         this.dialog.mc_C.removeEventListener(MouseEvent.ROLL_OUT,this.onOutFaction);
         GalaxyModel.userData.setFactionSignal.remove(this.onFactionSet);
         super.removeEventsOnHide();
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         this.factionId = -1;
      }
      
      public function onSetFaction(param1:int) : void
      {
         if(param1 == ErrorCodes.ALL_OK)
         {
            hide();
         }
      }
      
      private function onOverFaction(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.dialog.mc_A:
               this.resetAllFactions(this.dialog.mc_A);
               this.dialog.mc_A.gotoAndStop(2);
               textFieldManager.saveAndSetText(this.dialog.mc_A.txt_copy,"10_2" + Constants_XML_Ids.TUTORIAL_COPY);
               textFieldManager.saveAndSetText(this.dialog.mc_A.btn_choose.textField,Constants_XML_Ids.MANAGEMENTMENU_BTN_FACTION_CHANGE);
               this.loadNpc(param1.target as MovieClip,FactionType.Servana.index);
               if(GalaxyModel.ownerData.getOwnInfoVO().factionId == FactionType.Servana.index)
               {
                  this.dialog.mc_A.btn_choose.enableButton = false;
                  this.dialog.mc_A.btn_choose.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE_LOCKED;
                  break;
               }
               this.dialog.mc_A.btn_choose.enableButton = true;
               this.dialog.mc_A.btn_choose.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE;
               break;
            case this.dialog.mc_B:
               this.resetAllFactions(this.dialog.mc_B);
               this.dialog.mc_B.gotoAndStop(2);
               textFieldManager.saveAndSetText(this.dialog.mc_B.txt_copy,"10_3" + Constants_XML_Ids.TUTORIAL_COPY);
               textFieldManager.saveAndSetText(this.dialog.mc_B.btn_choose.textField,Constants_XML_Ids.MANAGEMENTMENU_BTN_FACTION_CHANGE);
               this.loadNpc(param1.target as MovieClip,FactionType.LuckyStarSystem.index);
               if(GalaxyModel.ownerData.getOwnInfoVO().factionId == FactionType.LuckyStarSystem.index)
               {
                  this.dialog.mc_B.btn_choose.enableButton = false;
                  this.dialog.mc_B.btn_choose.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE_LOCKED;
                  break;
               }
               this.dialog.mc_B.btn_choose.enableButton = true;
               this.dialog.mc_B.btn_choose.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE;
               break;
            case this.dialog.mc_C:
               this.resetAllFactions(this.dialog.mc_C);
               this.dialog.mc_C.gotoAndStop(2);
               textFieldManager.saveAndSetText(this.dialog.mc_C.txt_copy,"10_4" + Constants_XML_Ids.TUTORIAL_COPY);
               textFieldManager.saveAndSetText(this.dialog.mc_C.btn_choose.textField,Constants_XML_Ids.MANAGEMENTMENU_BTN_FACTION_CHANGE);
               this.loadNpc(param1.target as MovieClip,Faction.C);
               if(GalaxyModel.ownerData.getOwnInfoVO().factionId == Faction.C)
               {
                  this.dialog.mc_C.btn_choose.enableButton = false;
                  this.dialog.mc_C.btn_choose.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE_LOCKED;
                  break;
               }
               this.dialog.mc_C.btn_choose.enableButton = true;
               this.dialog.mc_C.btn_choose.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE;
         }
      }
      
      private function resetAllFactions(param1:MovieClip) : void
      {
         if(param1 != this.dialog.mc_A)
         {
            this.dialog.mc_A.gotoAndStop(1);
         }
         if(param1 != this.dialog.mc_B)
         {
            this.dialog.mc_B.gotoAndStop(1);
         }
         if(param1 != this.dialog.mc_C)
         {
            this.dialog.mc_C.gotoAndStop(1);
         }
      }
      
      private function onFactionSet(param1:int) : void
      {
         hide();
      }
      
      private function loadNpc(param1:MovieClip, param2:int) : void
      {
         var _loc3_:emptyMC = param1.layer.npcHolder;
         _loc3_.clear();
         WodPicHelper.addWodPicWithClassName("Npc_1_" + param2 + "_Preview",_loc3_,0,0,1.2,true);
      }
      
      private function onOutFaction(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.dialog.mc_A:
               this.dialog.mc_A.gotoAndStop(1);
               break;
            case this.dialog.mc_B:
               this.dialog.mc_B.gotoAndStop(1);
               break;
            case this.dialog.mc_C:
               this.dialog.mc_C.gotoAndStop(1);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.mc_A.btn_choose:
               this.factionId = Faction.A;
               this.onChangeFaction();
               break;
            case this.dialog.mc_B.btn_choose:
               this.factionId = Faction.B;
               this.onChangeFaction();
               break;
            case this.dialog.mc_C.btn_choose:
               this.factionId = Faction.C;
               this.onChangeFaction();
               break;
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      private function onChangeFaction() : void
      {
         var _loc1_:GalaxyChangeFactionRequestProperties = new GalaxyChangeFactionRequestProperties();
         _loc1_.factionID = this.factionId;
         if(GalaxyModel.ownAllianceData.playerIsAllied)
         {
            layoutManager.showDialog(GalaxyChangeFactionWarningDialog.NAME,_loc1_);
         }
         else
         {
            layoutManager.showDialog(GalaxyChangeFactionRequestDialog.NAME,_loc1_);
         }
      }
      
      private function resetButtons() : void
      {
         this.dialog.mc_A.gotoAndStop(1);
         this.dialog.mc_A.enabled = true;
         this.dialog.mc_B.gotoAndStop(1);
         this.dialog.mc_B.enabled = true;
         this.dialog.mc_C.gotoAndStop(1);
         this.dialog.mc_C.enabled = true;
      }
      
      private function get dialog() : GalaxyTutorialSetFaction
      {
         return disp as GalaxyTutorialSetFaction;
      }
   }
}

