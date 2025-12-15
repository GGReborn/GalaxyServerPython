package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   
   public class BuildWOValueVOCreator implements IGalaxyWOValueVOCreator
   {
      
      public function BuildWOValueVOCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc4_:BuildComponent = null;
         var _loc5_:AllianceEffectVO = null;
         var _loc6_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:GalaxyWorldObjectVO = null;
         var _loc11_:Number = NaN;
         var _loc12_:String = null;
         var _loc13_:BoostComponent = null;
         var _loc14_:BaseDefinitionComponent = null;
         var _loc15_:DurationComponent = null;
         _loc4_ = param1.getComponent(BuildComponent.TYPE) as BuildComponent;
         if((Boolean(_loc4_)) && param1.group == GalaxyWorldObjectCreator.GROUP_BUILDING)
         {
            _loc3_ = new GalaxyWOValueVO();
            _loc3_.sourceValue = _loc4_.buildDurationFromXml * param2;
            _loc3_.type = Constants_XML_Ids.TERMS_DURATION_BUILD;
            _loc3_.icon = Icon_Time;
            _loc5_ = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_TIME_BONUS_BUILDING_BUILD);
            if(_loc5_)
            {
               _loc3_.allianceEffect = _loc5_.value;
            }
            _loc6_ = GalaxyModel.playerBooster.buildSpeedBoosters;
            _loc3_.premiumBoostElements = new Vector.<IDynamicToolTipElement>();
            _loc7_ = 0;
            _loc9_ = int.MAX_VALUE;
            for each(_loc10_ in _loc6_)
            {
               _loc13_ = _loc10_.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc14_ = _loc10_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc15_ = _loc10_.getComponent(DurationComponent.TYPE) as DurationComponent;
               if(_loc15_.remainingDurationInSeconds < _loc9_)
               {
                  _loc8_ = _loc15_.remainingDurationStringToolTipTime;
                  _loc9_ = _loc15_.remainingDurationInSeconds;
               }
               _loc7_ += _loc13_.boostValue;
            }
            if(_loc10_)
            {
               _loc3_.premiumBoostElements.push(new DynamicToolTipElementFull(_loc14_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc7_],_loc8_));
            }
            _loc11_ = _loc4_.buildDurationFromXml;
            _loc11_ = _loc11_ - Math.round(_loc3_.allianceEffect / 100 * _loc11_);
            _loc11_ = _loc11_ - Math.round(_loc7_ / 100 * _loc11_);
            _loc12_ = TimeStringHelper.getShortTimeString(param2 * _loc11_ * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
            _loc3_.value = _loc12_;
            _loc3_.enough = true;
            return _loc3_;
         }
         return null;
      }
   }
}

