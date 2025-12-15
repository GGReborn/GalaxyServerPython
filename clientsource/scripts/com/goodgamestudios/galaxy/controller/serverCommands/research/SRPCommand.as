package com.goodgamestudios.galaxy.controller.serverCommands.research
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class SRPCommand extends GalaxyCommand
   {
      
      public function SRPCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_SHOW_RESEARCH_PROGRESS;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.researchData.parseSRP(_loc3_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

