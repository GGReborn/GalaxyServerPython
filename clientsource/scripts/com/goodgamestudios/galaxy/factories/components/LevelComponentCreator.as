package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   
   public class LevelComponentCreator extends AComponentCreator
   {
      
      public function LevelComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:LevelComponent = new LevelComponent();
         _loc2_.level = parseInt(param1.xmlElement.attribute("objectLevel"));
         _loc2_.isForLevel = parseInt(param1.xmlElement.attribute("level"));
         return _loc2_;
      }
   }
}

