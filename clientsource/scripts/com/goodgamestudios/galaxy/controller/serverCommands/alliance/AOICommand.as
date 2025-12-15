package com.goodgamestudios.galaxy.controller.serverCommands.alliance
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class AOICommand extends GalaxyCommand
   {
      
      public function AOICommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_ALLIANCE_OWN_INFO;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.ownAllianceData.parseAML(_loc3_.AM);
               GalaxyModel.ownAllianceData.parseAOI(_loc3_);
               GalaxyModel.chatData.parseAllianceChatMessages(_loc3_.AC);
               GalaxyModel.ownAllianceData.joinedAllianceSignal.signal();
         }
         return false;
      }
   }
}

