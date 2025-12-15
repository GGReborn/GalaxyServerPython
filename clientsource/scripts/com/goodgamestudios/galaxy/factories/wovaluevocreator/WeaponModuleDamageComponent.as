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
   
   public class WeaponModuleDamageComponent implements IGalaxyWOValueVOCreator
   {
      
      public function WeaponModuleDamageComponent()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc5_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc6_:WeaponComponent = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:StringComponent = null;
         var _loc4_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         _loc5_ = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         if(_loc4_)
         {
            _loc3_ = new GalaxyWOValueVO();
            _loc3_.type = Constants_XML_Ids.VALUES_TT_DAMAGE;
            _loc3_.sourceValue = _loc3_.value = _loc4_.moduleDamage;
            _loc3_.icon = Icon_BonusDamage;
            for each(_loc7_ in _loc5_)
            {
               _loc6_ = _loc7_.getComponent(WeaponComponent.TYPE) as WeaponComponent;
               if((Boolean(_loc6_)) && _loc6_.moduleDamage > 0)
               {
                  _loc8_ = _loc7_.getComponent(StringComponent.TYPE) as StringComponent;
                  _loc3_.moduleElements.push(new DynamicToolTipElementFull(_loc8_.textId + Constants_XML_Ids.MODULE_NAME,null,"+ " + NumberStringHelper.groupString(_loc6_.moduleDamage,BasicModel.languageData.getTextById)));
                  _loc3_.moduleBoost += _loc6_.moduleDamage;
                  ++_loc3_.moduleCount;
               }
            }
            _loc3_.value += _loc3_.moduleBoost;
            return _loc3_;
         }
         return null;
      }
   }
}

