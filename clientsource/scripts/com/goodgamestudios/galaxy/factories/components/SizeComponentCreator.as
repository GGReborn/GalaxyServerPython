package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   
   public class SizeComponentCreator extends AComponentCreator
   {
      
      public function SizeComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:SizeComponent = new SizeComponent();
         _loc2_.size = parseInt(param1.xmlElement.attribute("size"));
         return _loc2_;
      }
   }
}

