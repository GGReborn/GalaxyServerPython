package com.goodgamestudios.isocore
{
   import com.goodgamestudios.isocore.objects.FloorObject;
   import com.goodgamestudios.isocore.objects.IsoMovingObject;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class IsoWorldObjectCollection
   {
      
      protected var _isoObjects:Array = [];
      
      protected var _levelObjects:Array = [];
      
      private var _objectsByGroup:Dictionary = new Dictionary();
      
      private var _allMutableReferences:Array = [];
      
      private var _allImmutableReferences:Array = [];
      
      public function IsoWorldObjectCollection()
      {
         super();
      }
      
      public function addObject(param1:VisualElement) : void
      {
         this.addToLevelObjectArray(param1);
         if(param1.isMutable)
         {
            this.allMutableReferences.push(param1);
         }
         else
         {
            this.allImmutableReferences.push(param1);
         }
         if(!DictionaryUtil.containsKey(this.objectsByGroup,param1.group))
         {
            this.objectsByGroup[param1.group] = [];
         }
         (this.objectsByGroup[param1.group] as Array).push(param1);
      }
      
      protected function addToLevelObjectArray(param1:VisualElement) : void
      {
         if(param1 is FloorObject || param1 is IsoMovingObject)
         {
            this._isoObjects.push(param1);
         }
         else
         {
            this._levelObjects.push(param1);
         }
      }
      
      public function removeObject(param1:VisualElement) : void
      {
         if(param1 is IsoObject)
         {
            this._isoObjects.splice(this.getIndexByElement(param1,this._isoObjects),1);
         }
         else
         {
            this._levelObjects.splice(this.getIndexByElement(param1,this._levelObjects),1);
         }
         this.removeFromMutable(param1);
      }
      
      protected function removeFromMutable(param1:VisualElement) : void
      {
         if(param1.isMutable)
         {
            this._allMutableReferences.splice(this.getIndexByElement(param1,this._allMutableReferences),1);
         }
         else
         {
            this._allImmutableReferences.splice(this.getIndexByElement(param1,this._allImmutableReferences),1);
         }
         var _loc2_:Array = this.objectsByGroup[param1.group] as Array;
         if(_loc2_)
         {
            _loc2_.splice(this.getIndexByElement(param1,_loc2_),1);
         }
      }
      
      public function getIsoObjectById(param1:int) : VisualElement
      {
         var _loc2_:VisualElement = null;
         for each(_loc2_ in this.isoObjects)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in this._levelObjects)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getIsoObjectByPoint(param1:Point) : IsoObject
      {
         var _loc3_:IsoObject = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.isoObjects.length)
         {
            _loc3_ = this.isoObjects[_loc2_] as IsoObject;
            if(_loc3_.isoGridPos)
            {
               if(_loc3_.isoGridPos.equals(param1))
               {
                  return _loc3_;
               }
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getIsoObjectsByPoint(param1:Point) : Array
      {
         var _loc4_:IsoObject = null;
         var _loc2_:Array = new Array();
         var _loc3_:int = 0;
         while(_loc3_ < this.isoObjects.length)
         {
            _loc4_ = this.isoObjects[_loc3_] as IsoObject;
            if(_loc4_.isoGridPos)
            {
               if(_loc4_.isoGridPos.equals(param1))
               {
                  _loc2_.push(_loc4_);
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getIsoObjectsByPointOverlapping(param1:Point) : Array
      {
         var _loc4_:IsoObject = null;
         var _loc2_:Array = new Array();
         var _loc3_:int = 0;
         while(_loc3_ < this.isoObjects.length)
         {
            _loc4_ = this.isoObjects[_loc3_] as IsoObject;
            if(_loc4_.isoGridPos)
            {
               if(_loc4_.getRect().containsPoint(param1))
               {
                  _loc2_.push(_loc4_);
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getObjectByGroupAndId(param1:String, param2:int) : VisualElement
      {
         var _loc3_:VisualElement = null;
         var _loc4_:Array = this.objectsByGroup[param1] as Array;
         for each(_loc3_ in _loc4_)
         {
            if(_loc3_.objectID == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getObjectByGroupAndWodId(param1:String, param2:int) : VisualElement
      {
         var _loc3_:VisualElement = null;
         var _loc4_:Array = this.objectsByGroup[param1] as Array;
         for each(_loc3_ in _loc4_)
         {
            if(_loc3_.wodId == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      protected function getIndexByElement(param1:VisualElement, param2:Array) : int
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_] == param1)
            {
               break;
            }
            _loc3_++;
         }
         return _loc3_;
      }
      
      public function getObjectsByGroup(param1:String) : Array
      {
         return this.objectsByGroup[param1] as Array;
      }
      
      public function handleObjectDependencies() : void
      {
         var _loc2_:IsoObject = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.isoObjects.length)
         {
            _loc2_ = this.isoObjects[_loc1_] as IsoObject;
            _loc2_.handleObjectDependencies();
            _loc1_++;
         }
      }
      
      public function get objectsByGroup() : Dictionary
      {
         return this._objectsByGroup;
      }
      
      public function get isoObjects() : Array
      {
         return this._isoObjects;
      }
      
      public function get levelObjects() : Array
      {
         return this._levelObjects;
      }
      
      public function get allMutableReferences() : Array
      {
         return this._allMutableReferences;
      }
      
      public function get allImmutableReferences() : Array
      {
         return this._allImmutableReferences;
      }
      
      public function get allObjects() : Array
      {
         return this._allMutableReferences.concat(this._allImmutableReferences);
      }
   }
}

