package com.goodgamestudios.galaxy.view.dialogs.spaceport.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxySpacePortInstantDialogProperties extends BasicProperties
   {
      
      public var forStationId:int;
      
      public var onPressInstant:Function;
      
      public function GalaxySpacePortInstantDialogProperties(param1:Function, param2:int)
      {
         super();
         this.onPressInstant = param1;
         this.forStationId = param2;
      }
   }
}

