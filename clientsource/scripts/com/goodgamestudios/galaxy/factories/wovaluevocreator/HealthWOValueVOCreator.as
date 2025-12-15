package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorldObjectCollection;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.stringhelper.NumberStringHelper;
   
   public class HealthWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function HealthWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:BaseDefinitionComponent = null;
         var _loc9_:BoostComponent = null;
         var _loc10_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:int = 0;
         var _loc14_:GalaxyWorldObjectVO = null;
         var _loc15_:AllianceEffectVO = null;
         var _loc16_:HealthComponent = null;
         var _loc17_:StringComponent = null;
         var _loc18_:GalaxyWorldObjectVO = null;
         var _loc19_:BuildComponent = null;
         var _loc20_:int = 0;
         var _loc21_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc22_:GalaxyWorldObjectVO = null;
         var _loc23_:DurationComponent = null;
         var _loc3_:HealthComponent = param1.getComponent(HealthComponent.TYPE) as HealthComponent;
         var _loc5_:* = param1.getComponent(ModulesComponent.TYPE) != null;
         var _loc6_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         if(_loc3_)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.type = Constants_XML_Ids.VALUES_TT_HITPOINTS;
            _loc4_.sourceValue = _loc4_.value = _loc3_.maxHitpoints;
            _loc4_.icon = Icon_BonusShield;
            for each(_loc7_ in _loc6_)
            {
               _loc16_ = _loc7_.getComponent(HealthComponent.TYPE) as HealthComponent;
               if((Boolean(_loc16_)) && _loc16_.maxHitpoints > 0)
               {
                  _loc17_ = _loc7_.getComponent(StringComponent.TYPE) as StringComponent;
                  _loc4_.moduleElements.push(new DynamicToolTipElementFull(_loc17_.textId + Constants_XML_Ids.MODULE_NAME,null,"+ " + NumberStringHelper.groupString(_loc16_.maxHitpoints,BasicModel.languageData.getTextById)));
                  _loc4_.moduleBoost += _loc16_.maxHitpoints;
                  ++_loc4_.moduleCount;
               }
            }
            _loc4_.value += Math.round(_loc4_.moduleBoost);
            if(param1.group == GalaxyWorldObjectCreator.GROUP_BUILDING)
            {
               _loc18_ = (GalaxyLayoutManager.getInstance().isoScreen.isoWorld.objectCollection as GalaxyIsoWorldObjectCollection).getBoosterBuildingVObyBoostedType(GalaxyWorldObjectCreator.NAME_HITPOINTS);
               if(_loc18_)
               {
                  _loc19_ = _loc18_.getComponent(BuildComponent.TYPE) as BuildComponent;
                  if(_loc19_.isBuilded)
                  {
                     _loc8_ = _loc18_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
                     _loc9_ = _loc18_.getComponent(BoostComponent.TYPE) as BoostComponent;
                     _loc20_ = _loc9_.boostValue;
                     _loc21_ = GalaxyModel.moduleData.getBoughtModulesForAObject(_loc18_);
                     for each(_loc22_ in _loc21_)
                     {
                        _loc9_ = _loc22_.getComponent(BoostComponent.TYPE) as BoostComponent;
                        _loc20_ += _loc9_.boostValue;
                     }
                     _loc4_.boosterBuildingBoostElement = new DynamicToolTipElementFull(_loc8_.baseID + Constants_XML_Ids.BUILDING_NAME,null,"+ " + NumberStringHelper.groupString(_loc20_,BasicModel.languageData.getTextById) + "%");
                     _loc4_.value += Math.round(_loc4_.value / 100 * _loc20_);
                  }
               }
            }
            _loc10_ = GalaxyModel.playerBooster.hitPointBoosters;
            _loc4_.premiumBoostElements = new Vector.<IDynamicToolTipElement>();
            _loc11_ = 0;
            _loc13_ = int.MAX_VALUE;
            for each(_loc14_ in _loc10_)
            {
               _loc9_ = _loc14_.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc8_ = _loc14_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc23_ = _loc14_.getComponent(DurationComponent.TYPE) as DurationComponent;
               if(_loc23_.remainingDurationInSeconds < _loc13_)
               {
                  _loc12_ = _loc23_.remainingDurationStringToolTipTime;
                  _loc13_ = _loc23_.remainingDurationInSeconds;
               }
               _loc11_ += _loc9_.boostValue;
            }
            if(_loc14_)
            {
               _loc4_.premiumBoostElements.push(new DynamicToolTipElementFull(_loc8_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc11_],_loc12_));
            }
            _loc4_.value += Math.round(_loc4_.value / 100 * _loc11_);
            _loc15_ = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_BONUS_SHIELD);
            if(_loc15_)
            {
               _loc4_.allianceEffect = _loc15_.value;
               _loc4_.value += Math.round(_loc4_.value / 100 * _loc4_.allianceEffect);
            }
            return _loc4_;
         }
         return null;
      }
   }
}

