package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   
   public class AmmoComponentCreator extends AComponentCreator
   {
      
      public function AmmoComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:AmmoComponent = new AmmoComponent();
         _loc2_.damage = parseInt(param1.xmlElement.attribute("damage"));
         _loc2_.range = parseInt(param1.xmlElement.attribute("range"));
         _loc2_.splashRadius = parseInt(param1.xmlElement.attribute("splashRadius"));
         _loc2_.targets = parseInt(param1.xmlElement.attribute("targets"));
         _loc2_.moveSpeed = parseInt(param1.xmlElement.attribute("moveSpeed"));
         _loc2_.unlimited = param1.xmlElement.attribute("unlimited") == "true";
         _loc2_.exitAni = param1.xmlElement.attribute("exitAni") == "true";
         _loc2_.hitAni = param1.xmlElement.attribute("hitAni") == "true";
         _loc2_.ammoName = param1.xmlElement.attribute("name");
         _loc2_.ammoType = param1.xmlElement.attribute("type");
         _loc2_.isAutoReloadAble = param1.xmlElement.attribute("autoReload") == "true";
         _loc2_.assetId = parseInt(param1.xmlElement.attribute("assetID"));
         _loc2_.packageID = parseInt(param1.xmlElement.attribute("packageID"));
         return _loc2_;
      }
   }
}

