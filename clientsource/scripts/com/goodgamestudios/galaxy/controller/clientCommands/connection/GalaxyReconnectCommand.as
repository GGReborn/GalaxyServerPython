package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.clientCommands.BasicReconnectCommand;
   import com.goodgamestudios.commanding.CommandController;
   
   public class GalaxyReconnectCommand extends BasicReconnectCommand
   {
      
      public function GalaxyReconnectCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         super.execute(param1);
         CommandController.instance.executeCommand(BasicController.COMMAND_INITALIZE_CONTROLLER);
      }
   }
}

