package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   
   public class UpgradeComponentCreator extends AComponentCreator
   {
      
      public function UpgradeComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:UpgradeComponent = new UpgradeComponent();
         _loc2_.upgradeWodID = parseInt(param1.xmlElement.attribute("upgradeWodID"));
         return _loc2_;
      }
   }
}

