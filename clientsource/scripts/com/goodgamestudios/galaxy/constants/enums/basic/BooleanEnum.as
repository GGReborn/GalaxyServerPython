package com.goodgamestudios.galaxy.constants.enums.basic
{
   import flash.utils.getQualifiedClassName;
   
   public class BooleanEnum
   {
      
      protected var _name:String;
      
      protected var _boolKey:int;
      
      public function BooleanEnum(param1:String, param2:int)
      {
         super();
         this._name = param1;
         this._boolKey = param2;
      }
      
      public function toString() : String
      {
         return this.getClassName() + "." + this._name;
      }
      
      public function get bool() : Boolean
      {
         return this._boolKey == 1;
      }
      
      protected function getClassName() : String
      {
         return getQualifiedClassName(this).match("[^:]*$")[0];
      }
      
      protected function throwInstantiationError() : void
      {
         throw new Error("Don\'t instantiate " + this.getClassName() + "!");
      }
   }
}

