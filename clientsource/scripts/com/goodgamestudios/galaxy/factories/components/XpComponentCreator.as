package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.XPComponent;
   
   public class XpComponentCreator extends AComponentCreator
   {
      
      public function XpComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:XPComponent = new XPComponent();
         _loc2_.xp = parseInt(param1.xmlElement.attribute("xp"));
         return _loc2_;
      }
   }
}

