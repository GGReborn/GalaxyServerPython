package com.goodgamestudios.galaxy.view.panels.spaceport
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxySpacePortPanelProperties extends BasicProperties
   {
      
      public var playerToSelect:String;
      
      public var stationIdToSelect:int;
      
      public function GalaxySpacePortPanelProperties(param1:String, param2:int = -1)
      {
         super();
         this.playerToSelect = param1;
         this.stationIdToSelect = param2;
      }
   }
}

