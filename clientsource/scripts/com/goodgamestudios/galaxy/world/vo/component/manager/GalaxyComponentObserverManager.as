package com.goodgamestudios.galaxy.world.vo.component.manager
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.component.IComponentObserverManager;
   import flash.utils.Dictionary;
   
   public class GalaxyComponentObserverManager implements IComponentObserverManager
   {
      
      private var observerData:Vector.<AComponent>;
      
      private var componentMessageDict:Dictionary;
      
      public function GalaxyComponentObserverManager()
      {
         super();
         this.componentMessageDict = new Dictionary();
         this.unsubscripeAllObserver();
      }
      
      public function notify(param1:int) : void
      {
         var _loc2_:int = int(this.observerData.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.observerData[_loc3_].update(param1);
            _loc3_++;
         }
      }
      
      public function subscripe(param1:AComponent) : void
      {
         this.unsubscripe(param1);
         this.observerData.push(param1);
      }
      
      public function unsubscripe(param1:AComponent) : void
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
      
      public function unsubscripeAllObserver() : void
      {
         this.observerData = new Vector.<AComponent>();
      }
   }
}

