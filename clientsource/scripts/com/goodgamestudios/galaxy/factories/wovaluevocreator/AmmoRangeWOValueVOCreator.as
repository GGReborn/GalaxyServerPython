package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   
   public class AmmoRangeWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function AmmoRangeWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc4_:GalaxyWOValueVO = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc7_:AmmoComponent = null;
         var _loc8_:StringComponent = null;
         _loc3_ = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         var _loc5_:AmmoComponent = param1.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         if(_loc5_)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.type = Constants_XML_Ids.VALUES_TT_RANGE;
            _loc4_.sourceValue = _loc4_.value = _loc5_.range;
            _loc4_.icon = Icon_Range;
            for each(_loc6_ in _loc3_)
            {
               _loc7_ = _loc6_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
               if((Boolean(_loc7_)) && _loc7_.range > 0)
               {
                  _loc8_ = _loc6_.getComponent(StringComponent.TYPE) as StringComponent;
                  _loc4_.moduleElements.push(new DynamicToolTipElementFull(_loc8_.textId + Constants_XML_Ids.MODULE_NAME,null,"+ " + _loc7_.range));
                  _loc4_.moduleBoost += _loc7_.range;
                  ++_loc4_.moduleCount;
               }
            }
            _loc4_.value += _loc4_.moduleBoost;
            return _loc4_;
         }
         return null;
      }
   }
}

