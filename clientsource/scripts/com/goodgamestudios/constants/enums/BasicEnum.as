package com.goodgamestudios.constants.enums
{
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class BasicEnum
   {
      
      private static var _basicValues:Dictionary = new Dictionary();
      
      protected static const instantiationKey:Number = Math.random();
      
      private var _name:String;
      
      public function BasicEnum(param1:String, param2:Number)
      {
         super();
         if(param2 != instantiationKey)
         {
            this.throwInstantiationError();
         }
         this._name = param1;
         var _loc3_:Class = Object(this).constructor;
         if(_basicValues[_loc3_] == null)
         {
            _basicValues[_loc3_] = new Vector.<BasicEnum>();
         }
         _basicValues[_loc3_].push(this);
      }
      
      protected static function getByProperty(param1:Class, param2:String, param3:*, param4:BasicEnum) : BasicEnum
      {
         var _loc7_:BasicEnum = null;
         var _loc5_:BasicEnum = param4;
         var _loc6_:Vector.<BasicEnum> = _basicValues[param1];
         if(_loc6_ != null)
         {
            for each(_loc7_ in _loc6_)
            {
               if(Boolean(_loc7_.hasOwnProperty(param2)) && _loc7_[param2] == param3)
               {
                  _loc5_ = _loc7_;
                  break;
               }
            }
         }
         return _loc5_;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function toString() : String
      {
         return this.getClassName() + "." + this._name;
      }
      
      protected function getClassName() : String
      {
         return getQualifiedClassName(this).match("[^:]*$")[0];
      }
      
      protected function throwInstantiationError() : void
      {
         throw new Error("Only instantiate " + this.getClassName() + " within itself!");
      }
   }
}

