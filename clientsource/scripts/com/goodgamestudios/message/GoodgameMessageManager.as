package com.goodgamestudios.message
{
   import flash.utils.Dictionary;
   
   public class GoodgameMessageManager implements IMessageManager
   {
      
      private var componentMessageDict:Dictionary;
      
      public function GoodgameMessageManager()
      {
         super();
         this.componentMessageDict = new Dictionary();
      }
      
      public function subscripeToManager(param1:String, param2:Function) : void
      {
         var _loc3_:Vector.<Function> = null;
         if(this.componentMessageDict[param1])
         {
            _loc3_ = this.componentMessageDict[param1];
         }
         else
         {
            _loc3_ = new Vector.<Function>();
            this.componentMessageDict[param1] = _loc3_;
         }
         _loc3_.push(param2);
      }
      
      public function unsubscripeFromManager(param1:String, param2:Function) : void
      {
         var _loc3_:Vector.<Function> = null;
         var _loc4_:Function = null;
         var _loc5_:int = 0;
         if(this.componentMessageDict[param1])
         {
            _loc3_ = this.componentMessageDict[param1];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc4_ == param2)
               {
                  _loc3_.splice(_loc5_,1);
               }
               _loc5_++;
            }
         }
      }
      
      public function notifyFunctions(param1:String, param2:Array) : void
      {
         var _loc3_:Vector.<Function> = null;
         var _loc4_:Function = null;
         if(this.componentMessageDict[param1])
         {
            _loc3_ = this.componentMessageDict[param1];
            for each(_loc4_ in _loc3_)
            {
               _loc4_.call(null,param2);
            }
         }
      }
   }
}

