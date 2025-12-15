package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class PopulationCostWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function PopulationCostWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc3_:ShopComponent = param1.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(Boolean(_loc3_) && _loc3_.costPopulationUpgrade > 0)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.type = Constants_XML_Ids.VALUES_TT_POPULATION;
            _loc4_.value = _loc3_.costPopulationUpgrade * param2;
            _loc4_.icon = Icon_Population;
            _loc4_.enough = GalaxyModel.stationData.stationResource.freePopulation >= _loc3_.costPopulationUpgrade * param2;
            return _loc4_;
         }
         return null;
      }
   }
}

