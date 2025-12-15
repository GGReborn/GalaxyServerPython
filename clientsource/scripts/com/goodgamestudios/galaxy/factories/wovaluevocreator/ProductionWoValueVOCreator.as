package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorldObjectCollection;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.math.MathBase;
   
   public class ProductionWoValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function ProductionWoValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc9_:BaseDefinitionComponent = null;
         var _loc10_:int = 0;
         var _loc11_:BoostComponent = null;
         var _loc12_:DurationComponent = null;
         var _loc13_:String = null;
         var _loc14_:int = 0;
         var _loc15_:GalaxyWorldObjectVO = null;
         var _loc16_:int = 0;
         var _loc17_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc18_:GalaxyWorldObjectVO = null;
         var _loc19_:GalaxyWorldObjectVO = null;
         var _loc20_:BuildComponent = null;
         var _loc21_:int = 0;
         var _loc22_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc23_:GalaxyWorldObjectVO = null;
         var _loc3_:ProductionComponent = param1.getComponent(ProductionComponent.TYPE) as ProductionComponent;
         var _loc5_:* = param1.getComponent(ModulesComponent.TYPE) != null;
         var _loc6_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.moduleData.getBoughtModulesForAObject(param1);
         if(_loc3_)
         {
            _loc4_ = new GalaxyWOValueVO();
            switch(_loc3_.resourceType)
            {
               case Constants_Resources.POPULATION:
                  _loc4_.value = _loc3_.production;
                  _loc4_.icon = Icon_Population;
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_POPULATION;
                  break;
               case Constants_Resources.SHIPYARD:
                  _loc4_.value = _loc3_.queueLimit;
                  _loc4_.icon = Icon_UnitConstruction;
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_UNIT_CONSTRUCTION_SLOT;
                  break;
               default:
                  _loc4_.icon = Icon_ProductionRate;
                  _loc4_.value = _loc3_.production;
                  _loc4_.isHourlyValue = true;
                  _loc4_.type = Constants_XML_Ids.VALUES_TT_PRODUCTION_RESOURCE;
            }
            _loc4_.sourceValue = _loc4_.value;
            _loc4_.decorationBuildingBoost = MathBase.round(GalaxyLayoutManager.getInstance().isoScreen.isoWorld.findDecorationBuildingAndCalcRangeBoost(param1),2);
            if(Boolean(_loc4_.decorationBuildingBoost) && _loc4_.decorationBuildingBoost > 0)
            {
               _loc4_.value += _loc4_.value / 100 * _loc4_.decorationBuildingBoost;
            }
            _loc8_ = GalaxyModel.playerBooster.getResourceBoosterByName(_loc3_.resourceType);
            _loc4_.premiumBoostElements = new Vector.<IDynamicToolTipElement>();
            _loc10_ = 0;
            _loc14_ = int.MAX_VALUE;
            for each(_loc15_ in _loc8_)
            {
               _loc11_ = _loc15_.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc9_ = _loc15_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc12_ = _loc15_.getComponent(DurationComponent.TYPE) as DurationComponent;
               if(_loc12_.remainingDurationInSeconds < _loc14_)
               {
                  _loc13_ = _loc12_.remainingDurationStringToolTipTime;
                  _loc14_ = _loc12_.remainingDurationInSeconds;
               }
               _loc10_ += _loc11_.boostValue;
            }
            if(_loc15_)
            {
               _loc4_.premiumBoostElements.push(new DynamicToolTipElementFull(_loc9_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc10_],_loc13_));
            }
            _loc4_.value += Math.round(_loc4_.value / 100 * _loc10_);
            _loc16_ = 0;
            _loc17_ = GalaxyModel.playerBooster.resourceProductionBooster;
            _loc14_ = int.MAX_VALUE;
            for each(_loc18_ in _loc17_)
            {
               _loc11_ = _loc18_.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc9_ = _loc18_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc12_ = _loc18_.getComponent(DurationComponent.TYPE) as DurationComponent;
               if(_loc12_.remainingDurationInSeconds < _loc14_)
               {
                  _loc13_ = _loc12_.remainingDurationStringToolTipTime;
                  _loc14_ = _loc12_.remainingDurationInSeconds;
               }
               _loc16_ += _loc11_.boostValue;
            }
            if(_loc18_)
            {
               _loc4_.premiumBoostElements.push(new DynamicToolTipElementFull(_loc9_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc16_],_loc13_));
            }
            _loc4_.value += Math.round(_loc4_.value / 100 * _loc16_);
            _loc19_ = (GalaxyLayoutManager.getInstance().isoScreen.isoWorld.objectCollection as GalaxyIsoWorldObjectCollection).getBoosterBuildingVObyBoostedType(_loc3_.resourceType);
            if(_loc19_)
            {
               _loc20_ = _loc19_.getComponent(BuildComponent.TYPE) as BuildComponent;
               if(_loc20_.isBuilded)
               {
                  _loc9_ = _loc19_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
                  _loc11_ = _loc19_.getComponent(BoostComponent.TYPE) as BoostComponent;
                  _loc21_ = _loc11_.boostValue;
                  _loc22_ = GalaxyModel.moduleData.getBoughtModulesForAObject(_loc19_);
                  for each(_loc23_ in _loc22_)
                  {
                     _loc11_ = _loc23_.getComponent(BoostComponent.TYPE) as BoostComponent;
                     _loc21_ += _loc11_.boostValue;
                  }
                  _loc4_.boosterBuildingBoostElement = new DynamicToolTipElementFull(_loc9_.baseID + Constants_XML_Ids.BUILDING_NAME,null,"+ " + _loc21_ + "%");
                  _loc4_.value += _loc4_.value / 100 * _loc21_;
               }
            }
            return _loc4_;
         }
         return null;
      }
   }
}

