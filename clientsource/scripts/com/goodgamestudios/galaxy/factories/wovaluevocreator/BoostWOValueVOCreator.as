package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.stringhelper.NumberStringHelper;
   
   public class BoostWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function BoostWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc4_:GalaxyWOValueVO = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc7_:BoostComponent = null;
         var _loc8_:StringComponent = null;
         _loc3_ = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         var _loc5_:BoostComponent = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
         if(_loc5_)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.isPercentageValue = true;
            switch(_loc5_.boostType)
            {
               case Constants_Storage.RESOURCE:
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_BOOST_RESOURCE;
                  _loc4_.icon = Icon_BoosterDeco;
                  break;
               case Constants_Resources.TITAN:
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_BOOST_TITANPRODUCTION;
                  _loc4_.icon = Icon_BoosterTitan;
                  break;
               case Constants_Resources.SILICON:
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_BOOST_SILICONPRODUCTION;
                  _loc4_.icon = Icon_BoosterSilicon;
                  break;
               case Constants_Resources.ENERGY:
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_BOOST_ENERGYPRODUCTION;
                  _loc4_.icon = Icon_BoosterEnergy;
                  break;
               case GalaxyWorldObjectCreator.NAME_HITPOINTS:
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_BOOST_HITPOINTS;
                  _loc4_.icon = Icon_BoosterHitpoints;
            }
            _loc4_.sourceValue = _loc4_.value = _loc5_.boostValue;
            for each(_loc6_ in _loc3_)
            {
               _loc7_ = _loc6_.getComponent(BoostComponent.TYPE) as BoostComponent;
               if((Boolean(_loc7_)) && _loc7_.boostValue > 0)
               {
                  _loc8_ = _loc6_.getComponent(StringComponent.TYPE) as StringComponent;
                  _loc4_.moduleElements.push(new DynamicToolTipElementFull(_loc8_.textId + Constants_XML_Ids.MODULE_NAME,null,"+ " + NumberStringHelper.groupString(_loc7_.boostValue,BasicModel.languageData.getTextById) + "%"));
                  _loc4_.moduleBoost += _loc7_.boostValue;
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

