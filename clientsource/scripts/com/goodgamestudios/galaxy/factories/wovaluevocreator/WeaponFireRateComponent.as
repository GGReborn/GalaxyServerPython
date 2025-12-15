package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.stringhelper.NumberStringHelper;
   
   public class WeaponFireRateComponent implements IGalaxyWOValueVOCreator
   {
      
      public function WeaponFireRateComponent()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc4_:GalaxyWOValueVO = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc7_:WeaponComponent = null;
         var _loc8_:StringComponent = null;
         _loc3_ = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         var _loc5_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         if(_loc5_ != null)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.type = Constants_XML_Ids.VALUES_TT_ATTACKSPEED;
            _loc4_.sourceValue = _loc4_.value = _loc5_.firerate;
            _loc4_.icon = Icon_Firerate;
            for each(_loc6_ in _loc3_)
            {
               _loc7_ = _loc6_.getComponent(WeaponComponent.TYPE) as WeaponComponent;
               if((Boolean(_loc7_)) && _loc7_.firerate > 0)
               {
                  _loc8_ = _loc6_.getComponent(StringComponent.TYPE) as StringComponent;
                  _loc4_.moduleElements.push(new DynamicToolTipElementFull(_loc8_.textId + Constants_XML_Ids.MODULE_NAME,null,"+ " + NumberStringHelper.groupString(_loc7_.firerate,BasicModel.languageData.getTextById)));
                  _loc4_.moduleBoost += _loc7_.firerate;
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

