package com.goodgamestudios.ai.pathfinding
{
   import flash.Boot;
   
   public class IndexedPriorityQueue
   {
      
      public var _size:int;
      
      public var _indexValues:Array;
      
      public var _compareValues:Vector.<int>;
      
      public function IndexedPriorityQueue(param1:Vector.<int> = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         _indexValues = [];
         _compareValues = param1;
         _size = 0;
      }
      
      public function sortUpTheHeap(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = int(_indexValues[param1]);
         var _loc3_:int = _compareValues[_loc2_];
         var _loc4_:* = param1 >> 1;
         while(_loc4_ > 0)
         {
            _loc5_ = int(_indexValues[_loc4_]);
            if(_loc3_ >= _compareValues[_loc5_])
            {
               break;
            }
            _indexValues[param1] = _loc5_;
            param1 = _loc4_;
            _loc4_ >>= 1;
         }
         _indexValues[param1] = _loc2_;
      }
      
      public function sortInto(param1:int) : void
      {
         ++_size;
         _indexValues[_size] = param1;
         sortUpTheHeap(_size);
      }
      
      public function sortDownTheHeap(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = int(_indexValues[param1]);
         var _loc3_:int = _compareValues[_loc2_];
         var _loc4_:* = param1 << 1;
         while(_loc4_ < _size)
         {
            if(_loc4_ < _size - 1)
            {
               if(_compareValues[int(_indexValues[_loc4_])] > _compareValues[int(_indexValues[_loc4_ + 1])])
               {
                  _loc4_++;
               }
            }
            _loc5_ = int(_indexValues[_loc4_]);
            if(_loc3_ <= _compareValues[_loc5_])
            {
               break;
            }
            _indexValues[param1] = _loc5_;
            param1 = _loc4_;
            _loc4_ <<= 1;
         }
         _indexValues[param1] = _loc2_;
      }
      
      public function pop() : int
      {
         var _loc6_:int = 0;
         var _loc1_:int = int(_indexValues[1]);
         _indexValues[1] = int(_indexValues[_size]);
         var _loc2_:int = 1;
         var _loc3_:int = int(_indexValues[_loc2_]);
         var _loc4_:int = _compareValues[_loc3_];
         var _loc5_:* = _loc2_ << 1;
         while(_loc5_ < _size)
         {
            if(_loc5_ < _size - 1)
            {
               if(_compareValues[int(_indexValues[_loc5_])] > _compareValues[int(_indexValues[_loc5_ + 1])])
               {
                  _loc5_++;
               }
            }
            _loc6_ = int(_indexValues[_loc5_]);
            if(_loc4_ <= _compareValues[_loc6_])
            {
               break;
            }
            _indexValues[_loc2_] = _loc6_;
            _loc2_ = _loc5_;
            _loc5_ <<= 1;
         }
         _indexValues[_loc2_] = _loc3_;
         --_size;
         return _loc1_;
      }
      
      public function length() : int
      {
         return _size;
      }
   }
}

