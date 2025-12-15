package com.goodgamestudios.galaxy.view.dialogs.tutorial.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyTutorialConfirmFactionDialogProperties extends BasicProperties
   {
      
      public var factionId:int;
      
      public var confirmFunction:Function;
      
      public function GalaxyTutorialConfirmFactionDialogProperties(param1:int, param2:Function)
      {
         super();
         this.factionId = param1;
         this.confirmFunction = param2;
      }
   }
}

