package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.constants.shared.ConfigurableFeature;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.components.IConfigurableFeature;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.features.StarterPacketConfigurableFeatureProxy;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class DynamicFeatureCreator
   {
      
      private var featureDict:Dictionary;
      
      public function DynamicFeatureCreator()
      {
         super();
         this.createFeatureDict();
      }
      
      private function createFeatureDict() : void
      {
         this.featureDict = new Dictionary(true);
         this.featureDict[ConfigurableFeature.STARTERPACKETONE] = StarterPacketConfigurableFeatureProxy;
      }
      
      public function createFeature(param1:int) : IConfigurableFeature
      {
         var _loc2_:IConfigurableFeature = null;
         if(this.featureDict[param1])
         {
            return new this.featureDict[param1]();
         }
         throw new Error("FEATURE NOT FOUND" + param1);
      }
   }
}

