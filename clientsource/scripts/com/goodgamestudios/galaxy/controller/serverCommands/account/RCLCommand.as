package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import flash.external.ExternalInterface;
   
   public class RCLCommand extends GalaxyCommand
   {
      
      public function RCLCommand()
      {
         super();
      }
      
      public static function reload() : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call("document.location.reload()");
         }
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_RELOAD_CLIENTS;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               reload();
               return true;
            default:
               return false;
         }
      }
   }
}

