package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   
   public class StorageWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function StorageWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc4_:StorageComponent = param1.getComponent(StorageComponent.TYPE) as StorageComponent;
         if(_loc4_)
         {
            _loc3_ = new GalaxyWOValueVO();
            switch(_loc4_.storageType)
            {
               case GalaxyWorldObjectCreator.NAME_PORTAL:
                  _loc3_.type = Constants_XML_Ids.VALUES_TT_CAPACITY_PORTAL;
                  _loc3_.icon = Icon_CapacityPortal;
                  break;
               case Constants_Storage.UNIT:
                  _loc3_.type = Constants_XML_Ids.VALUES_TT_CAPACITY_UNIT;
                  _loc3_.icon = Icon_CapacityUnits;
                  break;
               case Constants_Storage.RESOURCE:
                  _loc3_.type = Constants_XML_Ids.VALUES_TT_CAPACITY_RESOURCE;
                  _loc3_.icon = Icon_CapacityResources;
            }
            _loc3_.sourceValue = _loc3_.value = _loc4_.capacity;
            return _loc3_;
         }
         return null;
      }
   }
}

