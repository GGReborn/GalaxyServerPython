package com.goodgamestudios.galaxy.view.panels.starterpacket
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.features.StarterPacketConfigurableFeatureProxy;
   
   public class GalaxyStarterPacketProperties extends BasicProperties
   {
      
      public var featureProxy:StarterPacketConfigurableFeatureProxy;
      
      public function GalaxyStarterPacketProperties(param1:StarterPacketConfigurableFeatureProxy)
      {
         this.featureProxy = param1;
         super();
      }
   }
}

