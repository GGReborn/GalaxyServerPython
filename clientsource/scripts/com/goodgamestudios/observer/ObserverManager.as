package com.goodgamestudios.observer
{
   public class ObserverManager implements IObserver
   {
      
      private var observerData:Vector.<IUpdatable>;
      
      public function ObserverManager()
      {
         super();
         this.observerData = new Vector.<IUpdatable>();
      }
      
      public function subscribeOnce(param1:IUpdatable) : void
      {
         var _loc2_:int = int(this.observerData.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1 === this.observerData[_loc3_])
            {
               return;
            }
            _loc3_++;
         }
         this.observerData.push(param1);
      }
      
      public function subscribe(param1:IUpdatable) : void
      {
         this.observerData.push(param1);
      }
      
      public function unsubscribe(param1:IUpdatable) : void
      {
         var _loc2_:int = int(this.observerData.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1 === this.observerData[_loc3_])
            {
               this.observerData.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function unsubscribeAllObserver() : void
      {
         this.observerData = new Vector.<IUpdatable>();
      }
      
      public function notify(param1:Number) : void
      {
         var _loc2_:int = int(this.observerData.length - 1);
         while(_loc2_ >= 0)
         {
            this.observerData[_loc2_].update(param1);
            _loc2_--;
         }
      }
   }
}

