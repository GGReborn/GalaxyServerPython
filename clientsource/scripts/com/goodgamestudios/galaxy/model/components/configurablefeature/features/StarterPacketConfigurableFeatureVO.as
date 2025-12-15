package com.goodgamestudios.galaxy.model.components.configurablefeature.features
{
   import com.goodgamestudios.galaxy.model.components.configurablefeature.components.AConfigurableFeatureVO;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   
   public class StarterPacketConfigurableFeatureVO extends AConfigurableFeatureVO
   {
      
      public var packetCost:int;
      
      public var restDurationInSeconds:Number;
      
      public var rewards:Vector.<RewardVO>;
      
      public function StarterPacketConfigurableFeatureVO()
      {
         super();
      }
   }
}

