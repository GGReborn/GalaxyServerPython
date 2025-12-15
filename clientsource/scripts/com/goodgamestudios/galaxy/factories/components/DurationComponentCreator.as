package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   
   public class DurationComponentCreator extends AComponentCreator
   {
      
      public function DurationComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:DurationComponent = new DurationComponent();
         _loc2_.duration = parseInt(param1.xmlElement.attribute("duration"));
         return _loc2_;
      }
   }
}

