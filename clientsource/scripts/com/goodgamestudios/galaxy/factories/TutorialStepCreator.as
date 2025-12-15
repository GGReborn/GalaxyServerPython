package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.AbstractTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildDecorationBuildingStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildEnergyBuildingTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildLaserDefenceBuildingTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildPopulationBuildingTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildResourceStorageBuildingStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildShipyardProductionBuildingStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.BuildTechBuildingTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.ExpandGroundTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.IntroComicTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.OpenQuestMenuTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.RecruitCorvetteUnitStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.ResearchLaserDefenceBuildingToLevel1;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.SelectNameStationNameAndFactionTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.SpyAndBattleAttackTutorialStep;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UpgradeHqBuildingToLevel2;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UpgradeTitanResourceBuildingToLevel2;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UseResourcePackageTutorialStep;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class TutorialStepCreator
   {
      
      private var stepDict:Dictionary;
      
      public function TutorialStepCreator()
      {
         super();
         this.createStepDict();
      }
      
      public function create(param1:int) : AbstractTutorialStep
      {
         var _loc2_:AbstractTutorialStep = null;
         if(DictionaryUtil.containsKey(this.stepDict,param1))
         {
            return new this.stepDict[param1]() as AbstractTutorialStep;
         }
         return _loc2_;
      }
      
      private function createStepDict() : void
      {
         this.stepDict = new Dictionary();
         this.stepDict[Constants_Tutorial.STEP_START] = IntroComicTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_BUILD_POPULATION_BUILDING] = BuildPopulationBuildingTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_OPEN_QUEST_MENU] = OpenQuestMenuTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_BUILD_ENERGY_BUILDING] = BuildEnergyBuildingTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_BUILD_TECH_BUILDING] = BuildTechBuildingTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_RESEARCH_LASER_DEFENCE_BUILDING_TO_LEVEL_1] = ResearchLaserDefenceBuildingToLevel1;
         this.stepDict[Constants_Tutorial.STEP_BUILD_LASER_DEFENCE_BUILDING] = BuildLaserDefenceBuildingTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_BUILD_SHIPYARD_PRODUCTION_BUILDING] = BuildShipyardProductionBuildingStep;
         this.stepDict[Constants_Tutorial.STEP_RECRUIT_CORVETTE_UNIT] = RecruitCorvetteUnitStep;
         this.stepDict[Constants_Tutorial.STEP_SPY_AND_BATTLE_ATTACK] = SpyAndBattleAttackTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_SELECT_NAME_STATIONNAME_AND_FACTION] = SelectNameStationNameAndFactionTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_UPGRADE_HQ_BUILDING_TO_LEVEL_2] = UpgradeHqBuildingToLevel2;
         this.stepDict[Constants_Tutorial.STEP_EXPAND_GROUND] = ExpandGroundTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_UPGRADE_TITAN_RESOURCE_BUILDING_TO_LEVEL_2] = UpgradeTitanResourceBuildingToLevel2;
         this.stepDict[Constants_Tutorial.STEP_BUILD_RESOURCE_STORAGE_BUILDING] = BuildResourceStorageBuildingStep;
         this.stepDict[Constants_Tutorial.STEP_USE_RESSOURCE_PACKAGE] = UseResourcePackageTutorialStep;
         this.stepDict[Constants_Tutorial.STEP_BUILD_DECORATION_BUILDING] = BuildDecorationBuildingStep;
      }
   }
}

