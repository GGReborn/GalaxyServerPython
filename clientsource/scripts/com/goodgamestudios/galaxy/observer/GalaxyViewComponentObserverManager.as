package com.goodgamestudios.galaxy.observer
{
   import com.goodgamestudios.galaxy.view.components.IGalaxyViewComponent;
   
   public class GalaxyViewComponentObserverManager
   {
      
      public static const NOTIFY_HIDE:String = "NOTIFY_HIDE";
      
      public static const NOTIFY_DESTROY:String = "NOTIFY_DESTROY";
      
      private var observerData:Vector.<IGalaxyViewComponent>;
      
      public function GalaxyViewComponentObserverManager()
      {
         super();
         this.observerData = new Vector.<IGalaxyViewComponent>();
      }
      
      public function subscripe(param1:IGalaxyViewComponent) : void
      {
         this.observerData.push(param1);
      }
      
      public function unsubscripe(param1:IGalaxyViewComponent) : void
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
         this.observerData = new Vector.<IGalaxyViewComponent>();
      }
      
      public function notify(param1:String) : void
      {
         var _loc2_:int = int(this.observerData.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            switch(param1)
            {
               case NOTIFY_HIDE:
                  this.observerData[_loc3_].removeEventsOnHide();
                  break;
               case NOTIFY_DESTROY:
                  this.observerData[_loc3_].removeEventsOnDestroy();
            }
            _loc3_++;
         }
      }
   }
}

