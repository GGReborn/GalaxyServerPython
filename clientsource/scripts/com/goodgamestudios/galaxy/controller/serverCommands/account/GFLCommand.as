package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   
   public class GFLCommand extends GalaxyCommand
   {
      
      public function GFLCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return BasicSmartfoxConstants.S2C_GET_FORUM_LOGIN_DATA;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         if(param1 == 0)
         {
            BasicController.getInstance().cryptedForumHash = String(param2.shift());
            return true;
         }
         return false;
      }
   }
}

