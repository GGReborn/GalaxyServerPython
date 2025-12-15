package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.TransportCapacityComponent;
   
   public class TransportWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function TransportWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc5_:int = 0;
         var _loc4_:TransportCapacityComponent = param1.getComponent(TransportCapacityComponent.TYPE) as TransportCapacityComponent;
         if(_loc4_)
         {
            _loc5_ = _loc4_.capacity;
            _loc3_ = new GalaxyWOValueVO();
            _loc3_.type = Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY;
            _loc3_.sourceValue = _loc3_.value = _loc5_;
            _loc3_.icon = Icon_SpacePort;
            return _loc3_;
         }
         return null;
      }
   }
}

