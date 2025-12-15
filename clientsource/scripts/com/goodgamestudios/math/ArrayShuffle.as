package com.goodgamestudios.math
{
   public class ArrayShuffle
   {
      
      public function ArrayShuffle()
      {
         super();
      }
      
      public static function shuffle(param1:Array) : Array
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:Array = new Array(_loc2_);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_[_loc4_] = param1.splice(int(Math.random() * (_loc2_ - _loc4_)),1)[0];
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

