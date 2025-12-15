package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.GalaxyRewardComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFullBlue;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAttackerBattleDetailsInfoComponent extends GalaxyFlashUIComponent
   {
      
      private const REWARD_CATEGORY:String = "reward_category";
      
      private const STATISTICCATEGORY:String = "statistic_category";
      
      private var honorXPRewardComponent:GalaxyBattleReportHonorXPComponent;
      
      private var rewardComponent:GalaxyRewardComponent;
      
      private var statisticsComponent:GalaxyBattleReportStatisticsComponent;
      
      private var advertisementComponent:GalaxyBattleReportBoosterAdvertisementComponent;
      
      public function GalaxyAttackerBattleDetailsInfoComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.rewardComponent = new GalaxyRewardComponent(this.battleDetailsLayer.rewardComponent);
         this.advertisementComponent = new GalaxyBattleReportBoosterAdvertisementComponent(this.battleDetailsLayer.statisticsComponent);
         this.statisticsComponent = new GalaxyBattleReportStatisticsComponent(this.battleDetailsLayer.statisticsComponent);
         this.honorXPRewardComponent = new GalaxyBattleReportHonorXPComponent(this.battleDetailsLayer.honorXPComponent);
      }
      
      public function setContent(param1:GalaxyBattleLogData, param2:String) : void
      {
         this.battleDetailsLayer.btn_reward.toolTipText = Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW;
         this.battleDetailsLayer.btn_statistics.toolTipText = Constants_XML_Ids.COMBATLOG_COPY_STATISTIC;
         textfieldManager.saveAndSetText(this.battleDetailsLayer.honorXPComponent.title.txt_reward_title,Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW_LOOT);
         var _loc3_:Vector.<RewardVO> = this.createReward(param1);
         this.rewardComponent.setRewards(_loc3_);
         this.honorXPRewardComponent.setContent(param1);
         this.statisticsComponent.setContent(param1,true);
         this.advertisementComponent.setContent(true,param2,param1.isMessage);
         this.switchCategory(this.REWARD_CATEGORY);
      }
      
      private function createReward(param1:GalaxyBattleLogData) : Vector.<RewardVO>
      {
         var _loc2_:Vector.<RewardVO> = new Vector.<RewardVO>(0);
         var _loc3_:GalaxyRewardCreator = GalaxyRewardCreator.getInstance();
         var _loc4_:RewardVO = _loc3_.createRewardVObyRewardType(Constants_Resources.SILICON,param1.obtainedSilicoBoosted);
         this.addSiliconToolTip(_loc4_,param1);
         _loc2_.push(_loc4_);
         _loc4_ = _loc3_.createRewardVObyRewardType(Constants_Resources.ENERGY,param1.obtainedEnergyBoosted);
         this.addEnergyToolTip(_loc4_,param1);
         _loc2_.push(_loc4_);
         _loc4_ = _loc3_.createRewardVObyRewardType(Constants_Resources.TITAN,param1.obtainedTitanBoosted);
         this.addTitanToolTip(_loc4_,param1);
         _loc2_.push(_loc4_);
         return _loc2_;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.battleDetailsLayer.btn_reward:
               this.switchCategory(this.REWARD_CATEGORY);
               break;
            case this.battleDetailsLayer.btn_statistics:
               this.switchCategory(this.STATISTICCATEGORY);
         }
      }
      
      private function switchCategory(param1:String) : void
      {
         switch(param1)
         {
            case this.REWARD_CATEGORY:
               this.rewardComponent.show();
               this.honorXPRewardComponent.show();
               this.statisticsComponent.hide();
               this.advertisementComponent.hide();
               break;
            case this.STATISTICCATEGORY:
               this.statisticsComponent.show();
               this.advertisementComponent.show();
               this.rewardComponent.hide();
               this.honorXPRewardComponent.hide();
         }
         this.sortsBtns(param1);
      }
      
      private function sortsBtns(param1:String) : void
      {
         switch(param1)
         {
            case this.REWARD_CATEGORY:
               this.battleDetailsLayer.setChildIndex(this.battleDetailsLayer.btn_reward,this.battleDetailsLayer.numChildren - 1);
               this.battleDetailsLayer.setChildIndex(this.battleDetailsLayer.btn_statistics,0);
               this.battleDetailsLayer.btn_reward.isSelected = true;
               this.battleDetailsLayer.btn_statistics.isSelected = false;
               break;
            case this.STATISTICCATEGORY:
               this.battleDetailsLayer.btn_reward.isSelected = false;
               this.battleDetailsLayer.btn_statistics.isSelected = true;
               this.battleDetailsLayer.setChildIndex(this.battleDetailsLayer.btn_statistics,this.battleDetailsLayer.numChildren - 1);
               this.battleDetailsLayer.setChildIndex(this.battleDetailsLayer.btn_reward,0);
         }
      }
      
      private function addSiliconToolTip(param1:RewardVO, param2:GalaxyBattleLogData) : void
      {
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc6_:DurationComponent = null;
         var _loc7_:String = null;
         var _loc8_:DynamicToolTipElementFull = null;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_RESOURCE_SILICON));
         _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW_LOOT,null,param2.obtainedSilicon,new Icon_Silicon()));
         if(param2.resourceLootBoost > 0)
         {
            _loc5_ = GalaxyModel.playerBooster.resourcelootBooster;
            _loc7_ = "";
            if(Boolean(_loc5_) && !param2.isMessage)
            {
               _loc6_ = _loc5_.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc7_ = _loc6_.remainingDurationStringToolTipTime;
            }
            _loc8_ = new DynamicToolTipElementFull("70130" + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[param2.resourceLootBoost],[_loc7_]);
            _loc4_.push(_loc8_);
         }
         _loc4_.push(new DynamicToolTipElementFullBlue(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,param2.obtainedSilicoBoosted));
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param1.toolTipProperty = _loc3_;
      }
      
      private function addEnergyToolTip(param1:RewardVO, param2:GalaxyBattleLogData) : void
      {
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc6_:DurationComponent = null;
         var _loc7_:String = null;
         var _loc8_:DynamicToolTipElementFull = null;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_RESOURCE_ENERGY));
         _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW_LOOT,null,param2.obtainedEnergy,new Icon_Energy()));
         if(param2.resourceLootBoost > 0)
         {
            _loc5_ = GalaxyModel.playerBooster.resourcelootBooster;
            _loc7_ = "";
            if(Boolean(_loc5_) && !param2.isMessage)
            {
               _loc6_ = _loc5_.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc7_ = _loc6_.remainingDurationStringToolTipTime;
            }
            _loc8_ = new DynamicToolTipElementFull("70130" + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[param2.resourceLootBoost],[_loc7_]);
            _loc4_.push(_loc8_);
         }
         _loc4_.push(new DynamicToolTipElementFullBlue(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,param2.obtainedEnergyBoosted));
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param1.toolTipProperty = _loc3_;
      }
      
      private function addTitanToolTip(param1:RewardVO, param2:GalaxyBattleLogData) : void
      {
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc6_:DurationComponent = null;
         var _loc7_:String = null;
         var _loc8_:DynamicToolTipElementFull = null;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_RESOURCE_TITAN));
         _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW_LOOT,null,param2.obtainedTitan,new Icon_Titan()));
         if(param2.resourceLootBoost > 0)
         {
            _loc5_ = GalaxyModel.playerBooster.resourcelootBooster;
            _loc7_ = "";
            if(Boolean(_loc5_) && !param2.isMessage)
            {
               _loc6_ = _loc5_.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc7_ = _loc6_.remainingDurationStringToolTipTime;
            }
            _loc8_ = new DynamicToolTipElementFull("70130" + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[param2.resourceLootBoost],[_loc7_]);
            _loc4_.push(_loc8_);
         }
         _loc4_.push(new DynamicToolTipElementFullBlue(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,param2.obtainedTitanBoosted));
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param1.toolTipProperty = _loc3_;
      }
      
      private function get battleDetailsLayer() : AttackerBattleReportDetailsComponent
      {
         return disp as AttackerBattleReportDetailsComponent;
      }
   }
}

