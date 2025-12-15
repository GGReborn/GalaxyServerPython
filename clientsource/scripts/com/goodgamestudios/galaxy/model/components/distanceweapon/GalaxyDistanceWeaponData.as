package com.goodgamestudios.galaxy.model.components.distanceweapon
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.signal.ArraySignal;
   
   public class GalaxyDistanceWeaponData extends GalaxyBasicData
   {
      
      private var _weapons:Vector.<GalaxyWorldObjectVO>;
      
      public var changeDistanceWeaponCoolDownSignal:ArraySignal = new ArraySignal();
      
      public function GalaxyDistanceWeaponData()
      {
         super();
         destroy();
         this.buildDistanceWeapons();
         updateInterval = 500;
      }
      
      private function buildDistanceWeapons() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         this._weapons = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node == GalaxyWodData.DISTANCEWEAPONS)
            {
               _loc2_ = GalaxyModel.worldObjectData.createVObyWOD(_loc1_.wodID) as GalaxyWorldObjectVO;
               this._weapons.push(_loc2_);
            }
         }
      }
      
      public function getWeaponById(param1:int) : GalaxyWorldObjectVO
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         for each(_loc2_ in this._weapons)
         {
            if(_loc2_.wodId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get weapons() : Vector.<GalaxyWorldObjectVO>
      {
         return this._weapons;
      }
   }
}

