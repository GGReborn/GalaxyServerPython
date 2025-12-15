package com.goodgamestudios.galaxy.constants.shared
{
   public class BuildingState
   {
      
      public static const COMPLETE:int = 0;
      
      public static const TOREMOVE:int = 1;
      
      public static const BUILDINPROGRESS:int = 2;
      
      public static const BUILDSTOPPED:int = 3;
      
      public static const UPGRADEINPROGRESS:int = 4;
      
      public static const UPGRADESTOPPED:int = 5;
      
      public static const REPAIRINPROGRESS:int = 6;
      
      public static const WAITFORSERVER:int = 100;
      
      public function BuildingState()
      {
         super();
      }
   }
}

