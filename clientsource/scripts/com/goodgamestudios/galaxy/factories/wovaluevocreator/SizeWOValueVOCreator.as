package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   
   public class SizeWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function SizeWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc3_:SizeComponent = param1.getComponent(SizeComponent.TYPE) as SizeComponent;
         if(_loc3_)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.icon = Info_Size;
            _loc4_.type = Constants_XML_Ids.VALUES_TT_UNITSTORAGE_OCCUPANCY;
            _loc4_.value = _loc3_.size * param2;
            _loc4_.enough = true;
            return _loc4_;
         }
         return null;
      }
   }
}

