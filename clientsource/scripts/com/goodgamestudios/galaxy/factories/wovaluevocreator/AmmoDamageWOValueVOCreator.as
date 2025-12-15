package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   
   public class AmmoDamageWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      private var moduleDamageWOValueVO:GalaxyWOValueVO;
      
      public function AmmoDamageWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc5_:IDynamicToolTipElement = null;
         var _loc6_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:GalaxyWorldObjectVO = null;
         var _loc11_:AllianceEffectVO = null;
         var _loc12_:BoostComponent = null;
         var _loc13_:BaseDefinitionComponent = null;
         var _loc14_:DurationComponent = null;
         var _loc4_:AmmoComponent = param1.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         if(_loc4_)
         {
            _loc3_ = new GalaxyWOValueVO();
            _loc3_.type = Constants_XML_Ids.VALUES_TT_DAMAGE;
            _loc3_.sourceValue = _loc3_.value = _loc4_.damage;
            _loc3_.icon = Icon_BonusDamage;
            for each(_loc5_ in this.moduleDamageWOValueVO.moduleElements)
            {
               _loc3_.moduleElements.push(_loc5_);
            }
            _loc3_.moduleBoost = this.moduleDamageWOValueVO.moduleBoost;
            _loc3_.moduleCount = this.moduleDamageWOValueVO.moduleCount;
            _loc3_.value += _loc3_.moduleBoost;
            _loc6_ = GalaxyModel.playerBooster.damageBoosters;
            _loc3_.premiumBoostElements = new Vector.<IDynamicToolTipElement>();
            _loc7_ = 0;
            _loc9_ = int.MAX_VALUE;
            for each(_loc10_ in _loc6_)
            {
               _loc12_ = _loc10_.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc13_ = _loc10_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc14_ = _loc10_.getComponent(DurationComponent.TYPE) as DurationComponent;
               if(_loc14_.remainingDurationInSeconds < _loc9_)
               {
                  _loc8_ = _loc14_.remainingDurationStringToolTipTime;
                  _loc9_ = _loc14_.remainingDurationInSeconds;
               }
               _loc7_ += _loc12_.boostValue;
            }
            if(_loc10_)
            {
               _loc3_.premiumBoostElements.push(new DynamicToolTipElementFull(_loc13_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc7_],_loc8_));
            }
            _loc3_.value += Math.round(_loc3_.value / 100 * _loc7_);
            _loc11_ = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_BONUS_DAMAGE);
            if(_loc11_)
            {
               _loc3_.allianceEffect = _loc11_.value;
               _loc3_.value += Math.round(_loc3_.value / 100 * _loc3_.allianceEffect);
            }
            return _loc3_;
         }
         return null;
      }
      
      public function addModuleDamageWOValueVO(param1:GalaxyWOValueVO) : void
      {
         this.moduleDamageWOValueVO = param1;
      }
   }
}

