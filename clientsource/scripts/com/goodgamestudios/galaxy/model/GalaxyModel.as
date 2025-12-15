package com.goodgamestudios.galaxy.model
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.model.components.BasicLanguageData;
   import com.goodgamestudios.galaxy.model.components.GalaxyCostsData;
   import com.goodgamestudios.galaxy.model.components.GalaxyMovingData;
   import com.goodgamestudios.galaxy.model.components.GalaxyUserData;
   import com.goodgamestudios.galaxy.model.components.alliance.basicdata.GalaxyAllianceChatModel;
   import com.goodgamestudios.galaxy.model.components.alliance.basicdata.GalaxyAllianceExternalData;
   import com.goodgamestudios.galaxy.model.components.alliance.basicdata.GalaxyAllianceOwnData;
   import com.goodgamestudios.galaxy.model.components.ammo.AmmoData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyExpansionData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyGFXData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyLimitWodData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxySharedObject;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxySmartfoxClient;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxySocialData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.model.components.booster.GalaxyBoosterData;
   import com.goodgamestudios.galaxy.model.components.build.GalaxyDecoShopData;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.GalaxyConfigurableFeatureData;
   import com.goodgamestudios.galaxy.model.components.construction.BuildConstructionList;
   import com.goodgamestudios.galaxy.model.components.dailycheckin.GalaxyDailyCheckinData;
   import com.goodgamestudios.galaxy.model.components.distanceweapon.GalaxyDistanceWeaponData;
   import com.goodgamestudios.galaxy.model.components.globalinventory.GalaxyInventoryData;
   import com.goodgamestudios.galaxy.model.components.honor.GalaxyChallengeCupDecoData;
   import com.goodgamestudios.galaxy.model.components.honor.finisher.GalaxyHonorFinisherData;
   import com.goodgamestudios.galaxy.model.components.honor.teaser.GalaxyHonorTeaserData;
   import com.goodgamestudios.galaxy.model.components.honor.time.GalaxyHonorCycleTimeData;
   import com.goodgamestudios.galaxy.model.components.ingameevents.GalaxyEventMovingData;
   import com.goodgamestudios.galaxy.model.components.ingameevents.GalaxyIngameEventData;
   import com.goodgamestudios.galaxy.model.components.message.GalaxyMessageData;
   import com.goodgamestudios.galaxy.model.components.module.GalaxyModuleData;
   import com.goodgamestudios.galaxy.model.components.outerspace.GalaxyOuterSpaceSectorData;
   import com.goodgamestudios.galaxy.model.components.outerspace.GalaxyOuterSpaceSectorStationListData;
   import com.goodgamestudios.galaxy.model.components.owner.GalaxyOwnerData;
   import com.goodgamestudios.galaxy.model.components.portalwarp.GalaxyPortalWarpData;
   import com.goodgamestudios.galaxy.model.components.premiumshop.GalaxyPremiumShopData;
   import com.goodgamestudios.galaxy.model.components.quest.GalaxyQuestData;
   import com.goodgamestudios.galaxy.model.components.ranking.GalaxyRankingModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.HonorAllianceRankingData;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.HonorPlayerRankingData;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.HonorLeaderboardData;
   import com.goodgamestudios.galaxy.model.components.research.GalaxyReserachData;
   import com.goodgamestudios.galaxy.model.components.session.GalaxySessionData;
   import com.goodgamestudios.galaxy.model.components.spaceport.GalaxySpacePortData;
   import com.goodgamestudios.galaxy.model.components.station.GalaxyStationData;
   import com.goodgamestudios.galaxy.model.components.tutorial.GalaxyTutorialModel;
   import com.goodgamestudios.galaxy.model.components.unit.GalaxyConstructedUnitsData;
   import com.goodgamestudios.galaxy.model.components.unit.GalaxyUnitShopData;
   import com.goodgamestudios.galaxy.model.components.unit.UnitConstructionList;
   
   public class GalaxyModel extends BasicModel
   {
      
      public static var worldObjectData:GalaxyWodData;
      
      public static var limitWodData:GalaxyLimitWodData;
      
      public static var gfxData:GalaxyGFXData;
      
      public static var stationData:GalaxyStationData;
      
      public static var ownerData:GalaxyOwnerData;
      
      public static var buildConstructionList:BuildConstructionList;
      
      public static var unitConstructionList:UnitConstructionList;
      
      public static var decoShopData:GalaxyDecoShopData;
      
      public static var challengeCupDecoData:GalaxyChallengeCupDecoData;
      
      public static var unitShopData:GalaxyUnitShopData;
      
      public static var distanceWeaponData:GalaxyDistanceWeaponData;
      
      public static var researchData:GalaxyReserachData;
      
      public static var moduleData:GalaxyModuleData;
      
      public static var constructedUnitsData:GalaxyConstructedUnitsData;
      
      public static var outerSpaceSectorData:GalaxyOuterSpaceSectorData;
      
      public static var outerSpaceSectorStationListData:GalaxyOuterSpaceSectorStationListData;
      
      public static var costsData:GalaxyCostsData;
      
      public static var globalInventory:GalaxyInventoryData;
      
      public static var dailyCheckin:GalaxyDailyCheckinData;
      
      public static var battleData:GalaxyBattleData;
      
      public static var portalWarpData:GalaxyPortalWarpData;
      
      public static var messageData:GalaxyMessageData;
      
      public static var questData:GalaxyQuestData;
      
      public static var premiumShopData:GalaxyPremiumShopData;
      
      public static var ingameEventData:GalaxyIngameEventData;
      
      public static var ownAllianceData:GalaxyAllianceOwnData;
      
      public static var externalAllianceData:GalaxyAllianceExternalData;
      
      public static var chatData:GalaxyAllianceChatModel;
      
      public static var playerBooster:GalaxyBoosterData;
      
      public static var rankingData:GalaxyRankingModel;
      
      public static var tutorialData:GalaxyTutorialModel;
      
      public static var expansionData:GalaxyExpansionData;
      
      public static var spacePortData:GalaxySpacePortData;
      
      public static var movingData:GalaxyMovingData;
      
      public static var eventMovingData:GalaxyEventMovingData;
      
      public static var configurableFeatureData:GalaxyConfigurableFeatureData;
      
      public static var honorTeaserData:GalaxyHonorTeaserData;
      
      public static var honorFinsiherData:GalaxyHonorFinisherData;
      
      public static var honorTimeData:GalaxyHonorCycleTimeData;
      
      public static var honorAllianceRankingData:HonorAllianceRankingData;
      
      public static var honorPlayerRankingData:HonorPlayerRankingData;
      
      public static var honorLeaderboardData:HonorLeaderboardData;
      
      public static var ammoData:AmmoData;
      
      public function GalaxyModel()
      {
         super();
      }
      
      public static function get smartfoxClient() : GalaxySmartfoxClient
      {
         return _smartfoxClient as GalaxySmartfoxClient;
      }
      
      public static function set smartfoxClient(param1:GalaxySmartfoxClient) : void
      {
         _smartfoxClient = param1;
      }
      
      public static function get userData() : GalaxyUserData
      {
         return _userData as GalaxyUserData;
      }
      
      public static function set userData(param1:GalaxyUserData) : void
      {
         _userData = param1;
      }
      
      public static function get socialData() : GalaxySocialData
      {
         return _socialData as GalaxySocialData;
      }
      
      public static function set socialData(param1:GalaxySocialData) : void
      {
         _socialData = param1;
      }
      
      public static function get languageData() : BasicLanguageData
      {
         return _languageData as BasicLanguageData;
      }
      
      public static function get localData() : GalaxySharedObject
      {
         return _localData as GalaxySharedObject;
      }
      
      public static function set localData(param1:GalaxySharedObject) : void
      {
         _localData = param1;
      }
      
      public static function get sessionData() : GalaxySessionData
      {
         return _sessionData as GalaxySessionData;
      }
      
      public static function set sessionData(param1:GalaxySessionData) : void
      {
         _sessionData = param1;
      }
   }
}

