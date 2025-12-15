package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.enums.FactionType;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SSetPlayerFactionVO;
   import com.goodgamestudios.galaxy.controller.commandVO.account.C2SSetPlayerStationNameVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxySetFinalPlayerDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxySetFinalPlayerDialog";
      
      private var factionId:int;
      
      public function GalaxySetFinalPlayerDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.userData.setStationNameSignal.add(this.onSetStationName);
         GalaxyModel.userData.setFactionSignal.add(this.onSetFaction);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.setStationNameSignal.remove(this.onSetStationName);
         GalaxyModel.userData.setFactionSignal.remove(this.onSetFaction);
         super.removeEventsOnHide();
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,"Spielerdaten setzten");
         textFieldManager.saveAndSetText(this.dialog.btn_tutorial.textField,"Tutorial starten");
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         this.factionId = -1;
      }
      
      private function onSetStationName(param1:Array) : void
      {
         isWaitingForServerMessage = false;
         if(param1.shift() == ErrorCodes.ALL_OK)
         {
            this.sendFaction();
         }
         else
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties("onSetStationName failed","onSetStationName failed"));
         }
      }
      
      private function onSetFaction(param1:int) : void
      {
         if(param1 == ErrorCodes.ALL_OK)
         {
            this.onForceStartupData();
         }
      }
      
      private function onForceStartupData() : void
      {
         GalaxyDialogHandler.getInstance().blockDialogs = true;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_GALAXY_REQUEST_STARTUP_DATA);
         hide();
      }
      
      private function sendStationName() : void
      {
         if(isWaitingForServerMessage)
         {
            return;
         }
         isWaitingForServerMessage = true;
         var _loc1_:C2SSetPlayerStationNameVO = new C2SSetPlayerStationNameVO(this.dialog.input_stationname.text);
         BasicController.getInstance().sendServerMessageVOAndWait(_loc1_);
      }
      
      private function sendFaction() : void
      {
         if(isWaitingForServerMessage)
         {
            return;
         }
         isWaitingForServerMessage = true;
         var _loc1_:C2SSetPlayerFactionVO = new C2SSetPlayerFactionVO(this.factionId);
         BasicController.getInstance().sendServerMessageVOAndWait(_loc1_);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.dialog.mc_A:
               this.resetButtons();
               this.dialog.mc_A.gotoAndStop(2);
               this.factionId = FactionType.Servana.index;
               break;
            case this.dialog.mc_B:
               this.resetButtons();
               this.dialog.mc_B.gotoAndStop(2);
               this.factionId = FactionType.LuckyStarSystem.index;
               break;
            case this.dialog.mc_C:
               this.resetButtons();
               this.dialog.mc_C.gotoAndStop(2);
               this.factionId = FactionType.Protosyn.index;
               break;
            case this.dialog.btn_ok:
               this.sendStationName();
               break;
            case this.dialog.btn_tutorial:
               hide();
               if(this.standardDialogProperties.functionOk != null)
               {
                  this.standardDialogProperties.functionOk();
               }
         }
      }
      
      protected function get standardDialogProperties() : GalaxyStandardOkDialogProperties
      {
         return properties as GalaxyStandardOkDialogProperties;
      }
      
      private function resetButtons() : void
      {
         this.dialog.mc_A.gotoAndStop(1);
         this.dialog.mc_B.gotoAndStop(1);
         this.dialog.mc_C.gotoAndStop(1);
      }
      
      private function get dialog() : GalaxySetFinalPlayer
      {
         return disp as GalaxySetFinalPlayer;
      }
   }
}

