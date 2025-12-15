package com.goodgamestudios.galaxy.world
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.objects.notification.BasicNotification;
   import com.goodgamestudios.galaxy.world.objects.rangecircle.BasicRangeCircle;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.BasicUnit;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.BasicWeaponEffect;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.isocore.IsoWorldObjectCollection;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.isocore.objects.IsoObject;
   
   public class GalaxyIsoWorldObjectCollection extends IsoWorldObjectCollection
   {
      
      private var _unitObjects:Array = [];
      
      private var _weaponEffectObjects:Array = [];
      
      private var _notificationObjects:Array = [];
      
      private var _circleObjects:Array = [];
      
      public function GalaxyIsoWorldObjectCollection()
      {
         super();
         this._unitObjects = new Array();
      }
      
      public function get unitObjects() : Array
      {
         return this._unitObjects;
      }
      
      public function set unitObjects(param1:Array) : void
      {
         this._unitObjects = param1;
      }
      
      override protected function addToLevelObjectArray(param1:VisualElement) : void
      {
         if(param1 is BasicUnit)
         {
            this.unitObjects.push(param1);
         }
         else if(param1 is BasicWeaponEffect)
         {
            this._weaponEffectObjects.push(param1);
         }
         else if(param1 is BasicNotification)
         {
            this._notificationObjects.push(param1);
         }
         else if(param1 is BasicRangeCircle)
         {
            this._circleObjects.push(param1);
         }
         else
         {
            super.addToLevelObjectArray(param1);
         }
      }
      
      override public function getIsoObjectById(param1:int) : VisualElement
      {
         var _loc2_:VisualElement = null;
         for each(_loc2_ in this.unitObjects)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in this._weaponEffectObjects)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in this._notificationObjects)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         return super.getIsoObjectById(param1);
      }
      
      override public function removeObject(param1:VisualElement) : void
      {
         if(param1 is BasicUnit)
         {
            this.unitObjects.splice(getIndexByElement(param1,this.unitObjects),1);
            removeFromMutable(param1);
         }
         else if(param1 is BasicWeaponEffect)
         {
            this._weaponEffectObjects.splice(getIndexByElement(param1,this._weaponEffectObjects),1);
            removeFromMutable(param1);
         }
         else if(param1 is BasicNotification)
         {
            this._notificationObjects.splice(getIndexByElement(param1,this._notificationObjects),1);
            removeFromMutable(param1);
         }
         else if(param1 is BasicRangeCircle)
         {
            this._circleObjects.splice(getIndexByElement(param1,this._circleObjects),1);
            removeFromMutable(param1);
         }
         else
         {
            super.removeObject(param1);
         }
      }
      
      public function getBoosterBuildingVObyBoostedType(param1:String) : GalaxyWorldObjectVO
      {
         var _loc2_:IsoObject = null;
         for each(_loc2_ in _isoObjects)
         {
            if(_loc2_.type == GalaxyWorldObjectCreator.TYPE_BOOSTER && _loc2_.name == param1)
            {
               return _loc2_.getVisualVO() as GalaxyWorldObjectVO;
            }
         }
         return null;
      }
   }
}

