package com.goodgamestudios.galaxy.factories.components
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.AmmoPackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.DecorationBuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.HQBuildingStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.ResourcePackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponentDecorator;
   
   public class StringComponentCreator extends AComponentCreator
   {
      
      public function StringComponentCreator()
      {
         super();
      }
      
      override public function createComponent(param1:WodElementVO) : AComponent
      {
         var _loc2_:StringComponent = new StringComponent();
         _loc2_.objectType = String(param1.xmlElement.attribute("type"));
         _loc2_.objectName = String(param1.xmlElement.attribute("name"));
         _loc2_.objectGroup = String(param1.xmlElement.attribute("group"));
         _loc2_.level = parseInt(param1.xmlElement.attribute("objectLevel"));
         _loc2_.textId = String(param1.xmlElement.attribute("textID"));
         _loc2_.assetId = String(param1.xmlElement.attribute("asset"));
         if(_loc2_.objectGroup == GalaxyWorldObjectCreator.GROUP_CONSUMABLES && _loc2_.objectType == GalaxyWorldObjectCreator.TYPE_RESOURCEPACKAGE)
         {
            _loc2_ = decorateComponent(_loc2_,ResourcePackageStringComponent) as StringComponent;
         }
         if(_loc2_.objectGroup == GalaxyWorldObjectCreator.GROUP_CONSUMABLES && _loc2_.objectType == GalaxyWorldObjectCreator.TYPE_AMMUNITIONPACKAGE)
         {
            _loc2_ = decorateComponent(_loc2_,AmmoPackageStringComponent) as StringComponent;
         }
         if(_loc2_.objectGroup == GalaxyWorldObjectCreator.GROUP_BOOSTER)
         {
            _loc2_ = decorateComponent(_loc2_,BoosterStringComponent) as StringComponent;
         }
         if(_loc2_.objectGroup == GalaxyWorldObjectCreator.GROUP_BUILDING)
         {
            _loc2_ = decorateComponent(_loc2_,BuildingStringComponent) as StringComponent;
         }
         if(_loc2_.objectName == GalaxyWorldObjectCreator.NAME_HQ)
         {
            _loc2_ = decorateComponent(_loc2_,HQBuildingStringComponent) as StringComponent;
         }
         if(_loc2_.objectType == GalaxyWorldObjectCreator.TYPE_DECORATION)
         {
            _loc2_ = decorateComponent(_loc2_,DecorationBuildingStringComponent) as StringComponent;
         }
         return _loc2_;
      }
      
      override public function undecorateComponent(param1:AComponent) : AComponent
      {
         var _loc2_:StringComponentDecorator = param1 as StringComponentDecorator;
         return _loc2_.component;
      }
   }
}

