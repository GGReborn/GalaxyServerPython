package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class LPFCommand extends GalaxyCommand
   {
      
      public function LPFCommand()
      {
         super();
      }
      
      public static function onSetFaction() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onSetFaction);
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_SET_PLAYER_FACTION;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               _loc4_ = int(_loc3_.FID);
               GalaxyModel.ownerData.getOwnInfoVO().factionId = _loc4_;
               GalaxyModel.userData.setFactionSignal.signal(param1);
               if(GalaxyModel.tutorialData.active)
               {
                  onSetFaction();
               }
               return true;
            default:
               return false;
         }
      }
   }
}

