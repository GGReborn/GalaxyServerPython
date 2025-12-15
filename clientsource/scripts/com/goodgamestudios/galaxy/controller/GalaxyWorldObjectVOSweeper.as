package com.goodgamestudios.galaxy.controller
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.utils.Dictionary;
   
   public class GalaxyWorldObjectVOSweeper
   {
      
      protected static var instance:GalaxyWorldObjectVOSweeper;
      
      private var _storedObjects:Dictionary;
      
      public function GalaxyWorldObjectVOSweeper(param1:SingletonEnforcer)
      {
         super();
         this.storedObjects = new Dictionary(true);
      }
      
      public static function getInstance() : GalaxyWorldObjectVOSweeper
      {
         if(instance == null)
         {
            instance = new GalaxyWorldObjectVOSweeper(new SingletonEnforcer());
         }
         return instance;
      }
      
      public function addObject(param1:GalaxyWorldObjectVO) : void
      {
         this.storedObjects[param1.wodId] = param1;
      }
      
      public function removeObjectFromDictByWodId(param1:Object) : void
      {
         delete this.storedObjects[param1];
      }
      
      private function deleteObject(param1:GalaxyWorldObjectVO) : void
      {
         param1.destroy();
      }
      
      public function destroyStoredObjects() : void
      {
         var _loc1_:Object = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         for(_loc1_ in this.storedObjects)
         {
            _loc2_ = this.storedObjects[_loc1_];
            this.deleteObject(_loc2_ as GalaxyWorldObjectVO);
            this.removeObjectFromDictByWodId(_loc1_);
         }
      }
      
      private function set storedObjects(param1:Dictionary) : void
      {
         this._storedObjects = param1;
      }
      
      private function get storedObjects() : Dictionary
      {
         return this._storedObjects;
      }
   }
}

class SingletonEnforcer
{
   
   public function SingletonEnforcer()
   {
      super();
   }
}
