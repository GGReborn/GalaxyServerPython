package com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primetime
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.PrimeTimeIngameEventProxy;
   
   public class GalaxyEventPrimeTimeDialogProperties extends BasicProperties
   {
      
      public var featureProxy:PrimeTimeIngameEventProxy;
      
      public function GalaxyEventPrimeTimeDialogProperties(param1:PrimeTimeIngameEventProxy)
      {
         this.featureProxy = param1;
         super();
      }
   }
}

