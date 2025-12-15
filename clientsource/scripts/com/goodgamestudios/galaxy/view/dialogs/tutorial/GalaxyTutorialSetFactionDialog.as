package com.goodgamestudios.galaxy.view.dialogs.tutorial
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.constants.enums.FactionType;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.Faction;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SSetPlayerFactionVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.properties.GalaxyTutorialConfirmFactionDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.login.GalaxyLoginPanel;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyTutorialSetFactionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyTutorialSetFactionDialog";
      
      private var factionId:int;
      
      public function GalaxyTutorialSetFactionDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_close.visible = false;
         this.dialog.btn_help.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this.dialog.btn_help.visible = false;
      }
      
      override public function show() : void
      {
         super.show();
         this.resetButtons();
         layoutManager.hidePanel(GalaxyLoginPanel.NAME);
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
               textFieldManager.saveAndSetText(this.dialog.mc_A.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(2));
               textFieldManager.saveAndSetText(this.dialog.mc_A.btn_choose.textField,Constants_XML_Ids.TUTORIAL_BTN_FACTION_CHOOSE);
               this.dialog.mc_A.btn_choose.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FACTION_CHOOSE;
               this.loadNpc(param1.target as MovieClip,FactionType.Servana.index);
               break;
            case this.dialog.mc_B:
               this.resetAllFactions(this.dialog.mc_B);
               this.dialog.mc_B.gotoAndStop(2);
               textFieldManager.saveAndSetText(this.dialog.mc_B.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(3));
               textFieldManager.saveAndSetText(this.dialog.mc_B.btn_choose.textField,Constants_XML_Ids.TUTORIAL_BTN_FACTION_CHOOSE);
               this.dialog.mc_B.btn_choose.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FACTION_CHOOSE;
               this.loadNpc(param1.target as MovieClip,FactionType.LuckyStarSystem.index);
               break;
            case this.dialog.mc_C:
               this.resetAllFactions(this.dialog.mc_C);
               this.dialog.mc_C.gotoAndStop(2);
               textFieldManager.saveAndSetText(this.dialog.mc_C.txt_copy,GalaxyModel.tutorialData.currentStep.getTutorialCopyText(4));
               textFieldManager.saveAndSetText(this.dialog.mc_C.btn_choose.textField,Constants_XML_Ids.TUTORIAL_BTN_FACTION_CHOOSE);
               this.dialog.mc_C.btn_choose.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FACTION_CHOOSE;
               this.loadNpc(param1.target as MovieClip,FactionType.Protosyn.index);
         }
      }
      
      private function loadNpc(param1:MovieClip, param2:int) : void
      {
         var _loc3_:emptyMC = param1.layer.npcHolder;
         _loc3_.clear();
         WodPicHelper.addWodPicWithClassName("Npc_1_" + param2 + "_Preview",_loc3_,0,0,1.2,true);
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
         switch(param1.target)
         {
            case this.dialog.mc_A.btn_choose:
               this.factionId = Faction.A;
               this.sendFaction();
               break;
            case this.dialog.mc_B.btn_choose:
               this.factionId = Faction.B;
               this.sendFaction();
               break;
            case this.dialog.mc_C.btn_choose:
               this.factionId = Faction.C;
               this.sendFaction();
         }
      }
      
      private function sendFaction() : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.CLICK_FACTION);
         layoutManager.showDialog(GalaxyTutorialConfirmFactionDialog.NAME,new GalaxyTutorialConfirmFactionDialogProperties(this.factionId,this.onConfirmFaction));
      }
      
      private function onConfirmFaction(param1:Object = null) : void
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.SEND_FACTION);
         if(this.factionId <= Faction.UNDEFINED)
         {
            return;
         }
         var _loc2_:C2SSetPlayerFactionVO = new C2SSetPlayerFactionVO(this.factionId);
         controller.sendServerMessageVOAndWait(_loc2_);
      }
      
      private function resetButtons() : void
      {
         this.dialog.mc_A.gotoAndStop(1);
         this.dialog.mc_B.gotoAndStop(1);
         this.dialog.mc_C.gotoAndStop(1);
      }
      
      private function get dialog() : GalaxyTutorialSetFaction
      {
         return disp as GalaxyTutorialSetFaction;
      }
   }
}

