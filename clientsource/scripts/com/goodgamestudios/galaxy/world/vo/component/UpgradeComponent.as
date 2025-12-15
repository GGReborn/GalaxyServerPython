package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class UpgradeComponent extends AComponent
   {
      
      public static const TYPE:String = "UPGRADE";
      
      private var _upgradeWodID:int;
      
      public function UpgradeComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get upgradeWodID() : int
      {
         return this._upgradeWodID;
      }
      
      public function set upgradeWodID(param1:int) : void
      {
         this._upgradeWodID = param1;
      }
      
      public function get isUpgradable() : Boolean
      {
         return this._upgradeWodID != -1;
      }
      
      public function get upgradeVO() : GalaxyWorldObjectVO
      {
         if(this.upgradeWodID > 0)
         {
            return GalaxyModel.worldObjectData.createVObyWOD(this.upgradeWodID) as GalaxyWorldObjectVO;
         }
         return null;
      }
   }
}

