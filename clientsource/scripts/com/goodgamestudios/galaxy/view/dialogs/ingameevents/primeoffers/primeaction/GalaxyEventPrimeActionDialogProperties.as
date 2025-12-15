package com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primeaction
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.PrimeActionIngameEventProxy;
   
   public class GalaxyEventPrimeActionDialogProperties extends BasicProperties
   {
      
      public var featureProxy:PrimeActionIngameEventProxy;
      
      public function GalaxyEventPrimeActionDialogProperties(param1:PrimeActionIngameEventProxy)
      {
         this.featureProxy = param1;
         super();
      }
   }
}

