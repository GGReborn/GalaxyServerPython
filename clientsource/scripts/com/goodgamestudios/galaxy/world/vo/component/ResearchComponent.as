package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class ResearchComponent extends AComponent
   {
      
      public static const TYPE:String = "RESEARCH";
      
      private var _unlocksWodID:int;
      
      private var _unlocksModuleID:int;
      
      public function ResearchComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get unlocksWodID() : int
      {
         return this._unlocksWodID;
      }
      
      public function set unlocksWodID(param1:int) : void
      {
         this._unlocksWodID = param1;
      }
      
      public function get unlockedVO() : GalaxyWorldObjectVO
      {
         if(this.unlocksWodID > 0)
         {
            return GalaxyModel.worldObjectData.createVObyWOD(this.unlocksWodID) as GalaxyWorldObjectVO;
         }
         return null;
      }
      
      public function get unlocksModuleID() : int
      {
         return this._unlocksModuleID;
      }
      
      public function set unlocksModuleID(param1:int) : void
      {
         this._unlocksModuleID = param1;
      }
   }
}

