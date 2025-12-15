package com.goodgamestudios.isocore.vo
{
   public class WorldVO
   {
      
      public var ownerPlayerID:int;
      
      public var ownerUserID:int;
      
      public var levelVOs:Array = [];
      
      public var currentLevel:int = 0;
      
      public function WorldVO()
      {
         super();
      }
      
      public function getCurrentLevelVO() : LevelVO
      {
         return this.levelVOs[this.currentLevel];
      }
   }
}

