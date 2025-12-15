package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFullBlue;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightTextRed;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyBuildingAdvancedTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.DisplayObject;
   
   public class GalaxyBuildingAdvancedTooltip extends GalaxyDynamicElementTooltip
   {
      
      public static const NAME:String = "GalaxyBuildingAdvancedTooltip";
      
      public function GalaxyBuildingAdvancedTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc13_:String = null;
         var _loc15_:GalaxyWorldObjectVO = null;
         var _loc17_:BoostComponent = null;
         var _loc18_:String = null;
         var _loc19_:BoostComponent = null;
         var _loc20_:BaseDefinitionComponent = null;
         var _loc21_:DurationComponent = null;
         var _loc1_:Vector.<IDynamicToolTipElement> = advancedTooltipProperties.elements;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,this.buildingAdvancedTooltipProperties.wodId) as GalaxyWorldObjectVO;
         var _loc3_:BaseDefinitionComponent = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:ShopComponent = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc5_:BuildComponent = _loc2_.getComponent(BuildComponent.TYPE) as BuildComponent;
         var _loc6_:int = _loc3_.baseID;
         var _loc7_:int = _loc4_.costPopulation;
         var _loc8_:String = TimeStringHelper.getShortTimeStringBySeconds(_loc5_.buildDurationFromXml,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         _loc1_.push(new DynamicToolTipElementHeader(_loc6_ + Constants_XML_Ids.BUILDING_NAME));
         if(_loc4_.shopCategory == Constants_Basic.BUILDING_CATEGORY_DECO)
         {
            _loc1_.push(new DynamicToolTipElementRightText(Constants_XML_Ids.DECORATION_TT_SHORT_INFO));
            _loc17_ = _loc2_.getComponent(BoostComponent.TYPE) as BoostComponent;
            _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.BUILDMENU_TT_DECORATION_EFFECT_VALUE,[_loc17_.boostValue],null,new Icon_BoosterDeco()));
         }
         else
         {
            _loc1_.push(new DynamicToolTipElementRightText(_loc6_ + Constants_XML_Ids.BUILDING_SHORT_INFO));
         }
         _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.BUILDMENU_TT_POPULATION_REQUIRED,null,String(_loc7_),new Icon_Population()));
         _loc1_.push(new DynamicToolTipElementFullBlue(Constants_XML_Ids.TERMS_DURATION_BUILD,[1],_loc8_,new Icon_Time()));
         var _loc9_:AllianceEffectVO = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_TIME_BONUS_BUILDING_BUILD);
         var _loc10_:int = 0;
         if(Boolean(_loc9_) && _loc9_.value > 0)
         {
            _loc10_ = _loc9_.value;
            _loc18_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc10_]);
            _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_ALLIANCE_EFFECT,null,_loc18_));
         }
         var _loc11_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.playerBooster.buildSpeedBoosters;
         var _loc12_:int = 0;
         var _loc14_:int = int.MAX_VALUE;
         for each(_loc15_ in _loc11_)
         {
            _loc19_ = _loc15_.getComponent(BoostComponent.TYPE) as BoostComponent;
            _loc20_ = _loc15_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc21_ = _loc15_.getComponent(DurationComponent.TYPE) as DurationComponent;
            if(_loc21_.remainingDurationInSeconds < _loc14_)
            {
               _loc13_ = _loc21_.remainingDurationStringToolTipTime;
               _loc14_ = _loc21_.remainingDurationInSeconds;
            }
            _loc12_ += _loc19_.boostValue;
         }
         if(_loc15_)
         {
            _loc1_.push(new DynamicToolTipElementFull(_loc20_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc12_],_loc13_));
         }
         var _loc16_:Number = _loc5_.buildDurationFromXml;
         _loc16_ = _loc16_ - Math.round(_loc10_ / 100 * _loc16_);
         _loc16_ = _loc16_ - Math.round(_loc12_ / 100 * _loc16_);
         _loc8_ = TimeStringHelper.getShortTimeString(_loc16_ * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         _loc1_.push(new DynamicToolTipElementFullBlue(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,_loc8_));
         if(!_loc4_.hasUserLevelToBuy)
         {
            _loc1_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.TERMS_TT_REQUIRED_USER_LEVEL,[_loc4_.requiredLevel]));
         }
         else if(_loc4_.requiredHqRank > GalaxyModel.stationData.hqLevel)
         {
            _loc1_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_HQ,[_loc4_.requiredHqRank]));
         }
         else if((_loc2_.type.toUpperCase() == Constants_Basic.BUILDING_CATEGORY_DEFENSE || _loc2_.type.toUpperCase() == Constants_Basic.BUILDING_CATEGORY_BOOSTER) && !GalaxyModel.researchData.isItemResearched(_loc2_.type.toUpperCase(),_loc2_.wodId))
         {
            _loc1_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING,[GalaxyModel.researchData.getRequiredTechLevelToUnlock(_loc2_.type.toUpperCase(),_loc2_.wodId)]));
         }
         if(GalaxyModel.tutorialData.active && _loc2_.wodId != GalaxyModel.tutorialData.currentStep.toCreateElementWodId)
         {
            _loc1_.push(new DynamicToolTipElementRightTextRed(Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS));
         }
         _loc2_.destroy();
         super.applyProperties();
      }
      
      private function get buildingAdvancedTooltipProperties() : GalaxyBuildingAdvancedTooltipProperties
      {
         return properties as GalaxyBuildingAdvancedTooltipProperties;
      }
   }
}

