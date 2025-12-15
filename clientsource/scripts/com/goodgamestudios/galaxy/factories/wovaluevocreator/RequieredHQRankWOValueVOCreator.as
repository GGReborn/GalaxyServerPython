package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class RequieredHQRankWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function RequieredHQRankWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc3_:ShopComponent = param1.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(Boolean(_loc3_) && _loc3_.requiredHqRank > 0)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.type = Constants_XML_Ids.TERMS_REQUIRED_STAGE_HQ;
            _loc4_.value = _loc3_.requiredHqRank;
            _loc4_.icon = Icon_NeedHQ;
            _loc4_.enough = GalaxyModel.stationData.hqLevel >= _loc3_.requiredHqRank;
            return _loc4_;
         }
         return null;
      }
   }
}

