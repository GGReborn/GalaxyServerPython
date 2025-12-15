package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.GalaxyRewardComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyDefenderBattleDetailsInfoComponent extends GalaxyFlashUIComponent
   {
      
      private const REWARD_CATEGORY:String = "reward_category";
      
      private const STATISTICCATEGORY:String = "statistic_category";
      
      private var rewardComponent:GalaxyBattleReportHonorXPComponent;
      
      private var statisticsComponent:GalaxyBattleReportStatisticsComponent;
      
      private var lossesComponent:GalaxyRewardComponent;
      
      private var advertisementComponent:GalaxyBattleReportBoosterAdvertisementComponent;
      
      public function GalaxyDefenderBattleDetailsInfoComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.rewardComponent = new GalaxyBattleReportHonorXPComponent(this.battleDetailsLayer.honorXPComponent);
         this.statisticsComponent = new GalaxyBattleReportStatisticsComponent(this.battleDetailsLayer.statisticsComponent);
         this.lossesComponent = new GalaxyRewardComponent(this.battleDetailsLayer.lostComponent);
         this.advertisementComponent = new GalaxyBattleReportBoosterAdvertisementComponent(this.battleDetailsLayer.statisticsComponent);
      }
      
      public function setContent(param1:GalaxyBattleLogData, param2:String) : void
      {
         this.battleDetailsLayer.btn_reward.toolTipText = Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW;
         this.battleDetailsLayer.btn_statistics.toolTipText = Constants_XML_Ids.COMBATLOG_COPY_STATISTIC;
         textfieldManager.saveAndSetText(this.battleDetailsLayer.honorXPComponent.title.txt_reward_title,Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW_LOOT);
         textfieldManager.saveAndSetText(this.battleDetailsLayer.lostComponent.title.txt_losses_title,Constants_XML_Ids.COMBATLOG_COPY_OVERVIEW_LOSSES);
         var _loc3_:Vector.<RewardVO> = this.createLosts(param1);
         this.lossesComponent.setRewards(_loc3_);
         this.statisticsComponent.setContent(param1,false);
         this.advertisementComponent.setContent(false,param2,param1.isMessage);
         this.rewardComponent.setContent(param1);
         this.switchCategory(this.REWARD_CATEGORY);
      }
      
      private function createLosts(param1:GalaxyBattleLogData) : Vector.<RewardVO>
      {
         var _loc2_:Vector.<RewardVO> = new Vector.<RewardVO>(0);
         var _loc3_:GalaxyRewardCreator = GalaxyRewardCreator.getInstance();
         _loc2_.push(_loc3_.createRewardVObyRewardType(Constants_Resources.SILICON,param1.obtainedSilicon));
         _loc2_.push(_loc3_.createRewardVObyRewardType(Constants_Resources.ENERGY,param1.obtainedEnergy));
         _loc2_.push(_loc3_.createRewardVObyRewardType(Constants_Resources.TITAN,param1.obtainedTitan));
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
               this.lossesComponent.show();
               this.statisticsComponent.hide();
               this.advertisementComponent.hide();
               break;
            case this.STATISTICCATEGORY:
               this.statisticsComponent.show();
               this.advertisementComponent.show();
               this.lossesComponent.hide();
               this.rewardComponent.hide();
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
      
      private function get battleDetailsLayer() : DefenderBattleReportDetailsComponent
      {
         return disp as DefenderBattleReportDetailsComponent;
      }
   }
}

