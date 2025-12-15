package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.clientCommands.BasicLogoutCommand;
   import com.goodgamestudios.galaxy.controller.GalaxySoundController;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
   
   public class GalaxyLogoutCommand extends BasicLogoutCommand
   {
      
      public function GalaxyLogoutCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         super.execute(param1);
         GalaxyWorldObjectVOSweeper.getInstance().destroyStoredObjects();
         (BasicController.getInstance().soundController as GalaxySoundController).destroy();
      }
   }
}

