package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementLeftTextBold;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyUserAdvancedTooltip extends GalaxyDynamicElementTooltip
   {
      
      public static const NAME:String = "GalaxyUserAdvancedTooltip";
      
      public function GalaxyUserAdvancedTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc1_:Vector.<IDynamicToolTipElement> = advancedTooltipProperties.elements;
         _loc1_.push(new DynamicToolTipElementHeader(GalaxyModel.userData.userName.length > 0 ? GalaxyModel.userData.userName : Constants_XML_Ids.TUTORIAL_COPY_BASENAME_DEFAULT));
         switch(layoutManager.currentState)
         {
            case Constants_LayoutStates.STATE_USER_STATION:
            case Constants_LayoutStates.STATE_USER_STATION_BUILD_MODE:
            case Constants_LayoutStates.STATE_OUTERSPACESECTOR:
               _loc1_ = _loc1_.concat(this.addBasicToolTipInfo());
               break;
            case Constants_LayoutStates.STATE_OTHER_STATION:
            case Constants_LayoutStates.STATE_PVE_STATION:
            case Constants_LayoutStates.STATE_ATTACK:
               if(GalaxyModel.battleData.isPlayerObserver)
               {
                  _loc1_ = _loc1_.concat(this.addBasicToolTipInfo());
                  break;
               }
               _loc1_ = _loc1_.concat(this.addAttackToolTipInfo(true));
               break;
            case Constants_LayoutStates.STATE_USER_STATION_IN_ATTACK:
               _loc1_ = _loc1_.concat(this.addAttackToolTipInfo(false));
         }
         super.applyProperties();
      }
      
      private function addBasicToolTipInfo() : Vector.<IDynamicToolTipElement>
      {
         var _loc2_:Icon_Faction_Type = null;
         var _loc1_:Vector.<IDynamicToolTipElement> = advancedTooltipProperties.elements;
         if(!GalaxyModel.tutorialData.active)
         {
            _loc2_ = new Icon_Faction_Type();
            _loc2_.gotoAndStop(GalaxyModel.ownerData.getOwnInfoVO().factionId);
            _loc2_.scaleX = _loc2_.scaleY = 0.8;
            _loc1_.push(new DynamicToolTipElementFull(GalaxyModel.ownerData.getOwnInfoVO().factionId.toString() + Constants_XML_Ids.NAMES_FACTION,null,null,_loc2_));
         }
         _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_LEVEL,null,GalaxyModel.userData.userLevel));
         _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_HITPOINTS,null,"+" + Math.round(SharedBalancing.calcPercentualHpBonusFromLevel(GalaxyModel.userData.userLevel)) + "%"));
         _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_DAMAGE,null,"+" + Math.round(SharedBalancing.calcPercentualDamageBonusFromLevel(GalaxyModel.userData.userLevel)) + "%"));
         _loc1_.push(new DynamicToolTipElementPlaceHolder());
         _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_XP,null,GalaxyModel.userData.userXP));
         _loc1_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_XP_TONEXTLEVEL,null,GalaxyModel.userData.userXPtoNextLevel));
         return _loc1_;
      }
      
      private function addAttackToolTipInfo(param1:Boolean) : Vector.<IDynamicToolTipElement>
      {
         var _loc3_:IOuterSpaceObjectVO = null;
         var _loc5_:Icon_Faction_Type = null;
         var _loc6_:BoostComponent = null;
         var _loc7_:BaseDefinitionComponent = null;
         var _loc8_:DurationComponent = null;
         var _loc9_:GalaxyWorldObjectVO = null;
         var _loc2_:Vector.<IDynamicToolTipElement> = advancedTooltipProperties.elements;
         if(param1)
         {
            _loc3_ = GalaxyModel.userData.stationList.getStationVOByID(GalaxyModel.userData.stationList.lastViewedOwnStationId);
         }
         else
         {
            _loc3_ = GalaxyModel.stationData.stationInfo;
         }
         var _loc4_:String = Constants_Outerspace.getSectorNameByStationPosition(_loc3_.x,_loc3_.y);
         _loc2_.push(new DynamicToolTipElementFull(_loc3_.stationNameString,null,_loc4_));
         _loc2_.push(new DynamicToolTipElementPlaceHolder());
         if(!GalaxyModel.tutorialData.active)
         {
            _loc5_ = new Icon_Faction_Type();
            _loc5_.gotoAndStop(GalaxyModel.ownerData.getOwnInfoVO().factionId);
            _loc5_.scaleX = _loc5_.scaleY = 0.8;
            _loc2_.push(new DynamicToolTipElementFull(GalaxyModel.ownerData.getOwnInfoVO().factionId + Constants_XML_Ids.NAMES_FACTION,null,null,_loc5_));
         }
         _loc2_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_LEVEL,null,GalaxyModel.userData.userLevel));
         _loc2_.push(new DynamicToolTipElementPlaceHolder());
         if(param1)
         {
            _loc2_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.ATTACK_TT_ATTACK_BONUS));
         }
         else
         {
            _loc2_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.ATTACK_TT_DEFENSE_BONUS));
         }
         _loc2_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_HITPOINTS,null,Math.round(SharedBalancing.calcPercentualHpBonusFromLevel(GalaxyModel.userData.userLevel)) + "%"));
         _loc2_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_DAMAGE,null,Math.round(SharedBalancing.calcPercentualDamageBonusFromLevel(GalaxyModel.userData.userLevel)) + "%"));
         if(GalaxyModel.playerBooster.hasFightBooster)
         {
            _loc2_.push(new DynamicToolTipElementPlaceHolder());
            _loc2_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.PREMIUM_BONUSCATEGORY_FIGHT));
            for each(_loc9_ in GalaxyModel.playerBooster.fightBoosters)
            {
               _loc6_ = _loc9_.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc7_ = _loc9_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               _loc8_ = _loc9_.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc2_.push(new DynamicToolTipElementFull(_loc7_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc6_.boostValue],_loc8_.remainingDurationStringToolTipTime));
            }
         }
         return _loc2_;
      }
   }
}

