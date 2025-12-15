package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   
   public class GalaxyBattleReportDialogProperties extends BasicProperties
   {
      
      public var log:GalaxyBattleLogData;
      
      public function GalaxyBattleReportDialogProperties(param1:GalaxyBattleLogData)
      {
         this.log = param1;
         super();
      }
   }
}

