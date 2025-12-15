package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   
   public class StorageComponentCreator extends AComponentCreator
   {
      
      public function StorageComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:StorageComponent = new StorageComponent();
         _loc2_.capacity = parseInt(param1.xmlElement.attribute("capacity"));
         _loc2_.storageType = param1.name;
         return _loc2_;
      }
   }
}

