package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   
   public class ResourceGainComponentCreator extends AComponentCreator
   {
      
      public function ResourceGainComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:ResourceGainComponent = new ResourceGainComponent();
         _loc2_.gainEnergy = parseInt(param1.xmlElement.attribute("energy"));
         _loc2_.gainTitan = parseInt(param1.xmlElement.attribute("titanium"));
         _loc2_.gainSilicon = parseInt(param1.xmlElement.attribute("silicon"));
         _loc2_.size = param1.xmlElement.attribute("size");
         return _loc2_;
      }
   }
}

