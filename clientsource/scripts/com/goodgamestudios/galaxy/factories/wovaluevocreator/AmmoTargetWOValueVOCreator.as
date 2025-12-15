package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.stringhelper.NumberStringHelper;
   
   public class AmmoTargetWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function AmmoTargetWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc7_:GalaxyWOValueVO = null;
         var _loc8_:GalaxyWorldObjectVO = null;
         var _loc9_:AmmoComponent = null;
         var _loc3_:StringComponent = param1.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc4_:String = _loc3_.objectType;
         var _loc5_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         var _loc6_:AmmoComponent = param1.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         if(_loc6_)
         {
            _loc7_ = new GalaxyWOValueVO();
            _loc7_.type = Constants_XML_Ids.VALUES_TT_TARGETS;
            _loc7_.sourceValue = _loc7_.value = _loc6_.targets;
            _loc7_.icon = Icon_Targets;
            for each(_loc8_ in _loc5_)
            {
               _loc9_ = _loc8_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
               if((Boolean(_loc9_)) && _loc9_.targets > 0)
               {
                  _loc3_ = _loc8_.getComponent(StringComponent.TYPE) as StringComponent;
                  _loc7_.moduleElements.push(new DynamicToolTipElementFull(_loc3_.textId + Constants_XML_Ids.MODULE_NAME,null,"+ " + NumberStringHelper.groupString(_loc9_.targets,BasicModel.languageData.getTextById)));
                  _loc7_.moduleBoost += _loc9_.targets;
                  ++_loc7_.moduleCount;
               }
            }
            _loc7_.value += _loc7_.moduleBoost;
            return _loc7_;
         }
         return null;
      }
   }
}

