package com.goodgamestudios.galaxy.view
{
   import com.goodgamestudios.basic.view.FlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyBuySlotDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyFeedbackDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyLostPasswordDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyOptionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyReconnectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySendMessageDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySetFinalPlayerDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyToManyBuildingsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyWorldSelectionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceChangeNameDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceCompensatePremiumForEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceCompensateResourcesForEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceFoundingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceIncreaseEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceInviteMemberDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceMassMailingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceRessourceDonationDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceUseOwnResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyLeaveAllianceDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxySendAllianceApplicationDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyUseOwnPremiumForResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ammo.GalaxyAmmoBuyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.battle.GalaxyRepairPortalAndAttackDialog;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.GalaxyAttackerBattleReportDialog;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.GalaxyDefenderBattleReportDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingDisassembleDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingUpgradeDialog;
   import com.goodgamestudios.galaxy.view.dialogs.dailylogin.GalaxyDailyLoginBonusDialog;
   import com.goodgamestudios.galaxy.view.dialogs.globalinventory.GalaxyGlobalInventoryDeleteDialog;
   import com.goodgamestudios.galaxy.view.dialogs.help.GalaxySimpleHelpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorFinisherDialog;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorTeaserDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingamehelp.GalaxyIngameHelpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.levelup.GalaxyLevelUpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationConfirmedDialog;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationDialog;
   import com.goodgamestudios.galaxy.view.dialogs.mailverification.GalaxyMailVerificationShippingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyChangeFactionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyChangeFactionRequestDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyChangeFactionWarningDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyChangeStationNameDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyManagementRepairAllBuildingsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.module.GalaxyModuleActivateDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesWithVEDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyOwnAlliancePlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalWarpMainDialog;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalWarpRequestDialog;
   import com.goodgamestudios.galaxy.view.dialogs.premiumshop.GalaxyNotEnoughStorageCapasityDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestDetailsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestPassedDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.GalaxyQuestStoryNewDialog;
   import com.goodgamestudios.galaxy.view.dialogs.research.GalaxyStartResearchDialog;
   import com.goodgamestudios.galaxy.view.dialogs.session.GalaxyOnlineTimeRewardDialog;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.GalaxySpacePortInstantCooldownDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardAlertYesNoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkTwoCopiesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardYesNoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyUsePremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyUsePremiumTwoCopiesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialConfirmFactionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialFinisherDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialSetFactionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.GalaxyTutorialSetNamesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.unit.GalaxyUnitInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectCancelProgressDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectChooseRefundDialog;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyBlendPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyChatPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyOptionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPremiumPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyRessourcePanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyUserStatePanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyVerificationPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.GalaxyAllianceFoundingPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleAttackerRewardPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleDefenderRewardPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleUnitLifeStatusPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyBattleUnitSelectionPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyEnemyVsEnemyStatePanel;
   import com.goodgamestudios.galaxy.view.panels.battle.GalaxyScoutPanel;
   import com.goodgamestudios.galaxy.view.panels.booster.GalaxyBoosterPanel;
   import com.goodgamestudios.galaxy.view.panels.buildinglist.GalaxyBuildingListPanel;
   import com.goodgamestudios.galaxy.view.panels.dailyquest.GalaxyDailyQuestPanel;
   import com.goodgamestudios.galaxy.view.panels.deco.GalaxyDecoShopPanel;
   import com.goodgamestudios.galaxy.view.panels.globalinventory.GalaxyGlobalInventoryPanel;
   import com.goodgamestudios.galaxy.view.panels.intro.GalaxyIntroComicPanel;
   import com.goodgamestudios.galaxy.view.panels.login.GalaxyLoginPanel;
   import com.goodgamestudios.galaxy.view.panels.mailbox.GalaxyInboxPanel;
   import com.goodgamestudios.galaxy.view.panels.management.GalaxyManagementPanel;
   import com.goodgamestudios.galaxy.view.panels.outerspace.GalaxyOuterSpaceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.quest.GalaxyQuestPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.alliance.GalaxyHonorAllianceLeaderboardPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player.GalaxyHonorPlayerLeaderboardPanel;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   import com.goodgamestudios.galaxy.view.panels.session.GalaxyOnlineTimeRewardButtonPanel;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanel;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitShopPanel;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitStoragePanel;
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   import com.goodgamestudios.galaxy.view.screens.GalaxyOuterSpaceSectorScreen;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialStepStartPanel;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   
   public class GalaxyUIComponentCreator
   {
      
      private var uiDict:Dictionary;
      
      public function GalaxyUIComponentCreator()
      {
         super();
         this.uiDict = new Dictionary(true);
         this.addScreens();
         this.addPanels();
         this.addDialog();
      }
      
      public function addElement(param1:String, param2:Class, param3:Class) : void
      {
         this.uiDict[param1] = new UIComponentConfigurationVO(param2,param3);
      }
      
      private function addScreens() : void
      {
         this.uiDict[GalaxyIsoScreen.NAME] = new UIComponentConfigurationVO(GalaxyIsoScreen,Sprite);
         this.uiDict[GalaxyOuterSpaceSectorScreen.NAME] = new UIComponentConfigurationVO(GalaxyOuterSpaceSectorScreen,Sprite);
      }
      
      private function addPanels() : void
      {
         this.uiDict[GalaxyLoginPanel.NAME] = new UIComponentConfigurationVO(GalaxyLoginPanel,GalaxyLogin);
         this.uiDict[GalaxyActionPanel.NAME] = new UIComponentConfigurationVO(GalaxyActionPanel,ActionPanel);
         this.uiDict[GalaxyDecoShopPanel.NAME] = new UIComponentConfigurationVO(GalaxyDecoShopPanel,DecoShopPanel);
         this.uiDict[GalaxyScoutPanel.NAME] = new UIComponentConfigurationVO(GalaxyScoutPanel,ScoutPanel);
         this.uiDict[GalaxyOptionPanel.NAME] = new UIComponentConfigurationVO(GalaxyOptionPanel,OptionsPanel);
         this.uiDict[GalaxyBuildingListPanel.NAME] = new UIComponentConfigurationVO(GalaxyBuildingListPanel,GalaxyBuildlist);
         this.uiDict[GalaxyRessourcePanel.NAME] = new UIComponentConfigurationVO(GalaxyRessourcePanel,ResourcePanel);
         this.uiDict[GalaxyUserStatePanel.NAME] = new UIComponentConfigurationVO(GalaxyUserStatePanel,UserStatePanel);
         this.uiDict[GalaxyPremiumPanel.NAME] = new UIComponentConfigurationVO(GalaxyPremiumPanel,PremiumPanel);
         this.uiDict[GalaxyEnemyStatePanel.NAME] = new UIComponentConfigurationVO(GalaxyEnemyStatePanel,EnemyStatePanel);
         this.uiDict[GalaxyEnemyVsEnemyStatePanel.NAME] = new UIComponentConfigurationVO(GalaxyEnemyVsEnemyStatePanel,EnemyVsEnemyStatePanel);
         this.uiDict[GalaxyBattleUnitSelectionPanel.NAME] = new UIComponentConfigurationVO(GalaxyBattleUnitSelectionPanel,BattleUnitSelectionPanel);
         this.uiDict[GalaxyInboxPanel.NAME] = new UIComponentConfigurationVO(GalaxyInboxPanel,GalaxyInbox);
         this.uiDict[GalaxyPremiumShopPanel.NAME] = new UIComponentConfigurationVO(GalaxyPremiumShopPanel,PremiumShopPanel);
         this.uiDict[GalaxyBattleAttackerRewardPanel.NAME] = new UIComponentConfigurationVO(GalaxyBattleAttackerRewardPanel,BattleResourceRewardPanel);
         this.uiDict[GalaxyQuestPanel.NAME] = new UIComponentConfigurationVO(GalaxyQuestPanel,QuestPanel);
         this.uiDict[GalaxyBoosterPanel.NAME] = new UIComponentConfigurationVO(GalaxyBoosterPanel,BoosterPanel);
         this.uiDict[GalaxyBlendPanel.NAME] = new UIComponentConfigurationVO(GalaxyBlendPanel,BlendPanel);
         this.uiDict[GalaxyAllianceFoundingPanel.NAME] = new UIComponentConfigurationVO(GalaxyAllianceFoundingPanel,AllianceFoundingPanel);
         this.uiDict[GalaxyAllianceMenuPanel.NAME] = new UIComponentConfigurationVO(GalaxyAllianceMenuPanel,AllianceMenuPanel);
         this.uiDict[GalaxyAllianceExternalInfoPanel.NAME] = new UIComponentConfigurationVO(GalaxyAllianceExternalInfoPanel,AllianceExternalInfoPanel);
         this.uiDict[GalaxyBattleUnitLifeStatusPanel.NAME] = new UIComponentConfigurationVO(GalaxyBattleUnitLifeStatusPanel,BattleUnitLifeStatusPanel);
         this.uiDict[GalaxyRankingPanel.NAME] = new UIComponentConfigurationVO(GalaxyRankingPanel,RankingPanel);
         this.uiDict[GalaxyHonorPlayerLeaderboardPanel.NAME] = new UIComponentConfigurationVO(GalaxyHonorPlayerLeaderboardPanel,HonorPlayerLeaderboardPanel);
         this.uiDict[GalaxyHonorAllianceLeaderboardPanel.NAME] = new UIComponentConfigurationVO(GalaxyHonorAllianceLeaderboardPanel,HonorAllianceLeaderboardPanel);
         this.uiDict[GalaxyVerificationPanel.NAME] = new UIComponentConfigurationVO(GalaxyVerificationPanel,NotificationPanel);
         this.uiDict[GalaxyTutorialStepStartPanel.NAME] = new UIComponentConfigurationVO(GalaxyTutorialStepStartPanel,GalaxyTutorialGuide);
         this.uiDict[GalaxyUnitShopPanel.NAME] = new UIComponentConfigurationVO(GalaxyUnitShopPanel,GalaxyUnitShop);
         this.uiDict[GalaxyUnitStoragePanel.NAME] = new UIComponentConfigurationVO(GalaxyUnitStoragePanel,GalaxyUnitStorage);
         this.uiDict[GalaxyResearchPanel.NAME] = new UIComponentConfigurationVO(GalaxyResearchPanel,GalaxyResearch);
         this.uiDict[GalaxyChatPanel.NAME] = new UIComponentConfigurationVO(GalaxyChatPanel,ChatPanel);
         this.uiDict[GalaxyOuterSpaceMenuPanel.NAME] = new UIComponentConfigurationVO(GalaxyOuterSpaceMenuPanel,OuterSpaceMenuPanel);
         this.uiDict[GalaxySpacePortPanel.NAME] = new UIComponentConfigurationVO(GalaxySpacePortPanel,SpacePortPanel);
         this.uiDict[GalaxyManagementPanel.NAME] = new UIComponentConfigurationVO(GalaxyManagementPanel,ManagmentPanel);
         this.uiDict[GalaxyOnlineTimeRewardButtonPanel.NAME] = new UIComponentConfigurationVO(GalaxyOnlineTimeRewardButtonPanel,OnlineTimePanel);
         this.uiDict[GalaxyGlobalInventoryPanel.NAME] = new UIComponentConfigurationVO(GalaxyGlobalInventoryPanel,GlobalInventoryPanel);
         this.uiDict[GalaxyIntroComicPanel.NAME] = new UIComponentConfigurationVO(GalaxyIntroComicPanel,GalaxyIntroComic);
         this.uiDict[GalaxyDailyQuestPanel.NAME] = new UIComponentConfigurationVO(GalaxyDailyQuestPanel,DailyQuestPanel);
         this.uiDict[GalaxyTutorialGuidePanel.NAME] = new UIComponentConfigurationVO(GalaxyTutorialGuidePanel,GalaxyTutorialGuide);
         this.uiDict[GalaxyBattleDefenderRewardPanel.NAME] = new UIComponentConfigurationVO(GalaxyBattleDefenderRewardPanel,BattleHonorRewardPanel);
      }
      
      private function addDialog() : void
      {
         this.uiDict[GalaxyIngameHelpDialog.NAME] = new UIComponentConfigurationVO(GalaxyIngameHelpDialog,GalaxyIngameHelp);
         this.uiDict[GalaxyWorldSelectionDialog.NAME] = new UIComponentConfigurationVO(GalaxyWorldSelectionDialog,GalaxyWorldSelection);
         this.uiDict[GalaxyStandardOkDialog.NAME] = new UIComponentConfigurationVO(GalaxyStandardOkDialog,GalaxyStandardOk);
         this.uiDict[GalaxyStandardOkTwoCopiesDialog.NAME] = new UIComponentConfigurationVO(GalaxyStandardOkTwoCopiesDialog,GalaxyStandardOkTwoCopies);
         this.uiDict[GalaxyUsePremiumDialog.NAME] = new UIComponentConfigurationVO(GalaxyUsePremiumDialog,UsePremiumDialog);
         this.uiDict[GalaxyUsePremiumTwoCopiesDialog.NAME] = new UIComponentConfigurationVO(GalaxyUsePremiumTwoCopiesDialog,UsePremiumTwoCopiesDialog);
         this.uiDict[GalaxyStandardYesNoDialog.NAME] = new UIComponentConfigurationVO(GalaxyStandardYesNoDialog,GalaxyStandardYesNo);
         this.uiDict[GalaxyStandardAlertYesNoDialog.NAME] = new UIComponentConfigurationVO(GalaxyStandardAlertYesNoDialog,GalaxyStandardAlertYesNo);
         this.uiDict[GalaxyLostPasswordDialog.NAME] = new UIComponentConfigurationVO(GalaxyLostPasswordDialog,GalaxyLostPassword);
         this.uiDict[GalaxyReconnectDialog.NAME] = new UIComponentConfigurationVO(GalaxyReconnectDialog,GalaxyStandardOk);
         this.uiDict[GalaxyBuildingInfoDialog.NAME] = new UIComponentConfigurationVO(GalaxyBuildingInfoDialog,GalaxyWorldObjectInfo);
         this.uiDict[GalaxyUnitInfoDialog.NAME] = new UIComponentConfigurationVO(GalaxyUnitInfoDialog,GalaxyWorldObjectInfo);
         this.uiDict[GalaxyBuildingUpgradeDialog.NAME] = new UIComponentConfigurationVO(GalaxyBuildingUpgradeDialog,GalaxyBuildingUpgrade);
         this.uiDict[GalaxyBuildingDisassembleDialog.NAME] = new UIComponentConfigurationVO(GalaxyBuildingDisassembleDialog,GalaxyBuildingDisassemble);
         this.uiDict[GalaxyNotEnoughPremiumDialog.NAME] = new UIComponentConfigurationVO(GalaxyNotEnoughPremiumDialog,GalaxyNotEnoughPremium);
         this.uiDict[GalaxyNotEnoughResourcesDialog.NAME] = new UIComponentConfigurationVO(GalaxyNotEnoughResourcesDialog,GalaxyNotEnoughResources);
         this.uiDict[GalaxyNotEnoughResourcesWithVEDialog.NAME] = new UIComponentConfigurationVO(GalaxyNotEnoughResourcesWithVEDialog,GalaxyNotEnoughResources);
         this.uiDict[GalaxyToManyBuildingsDialog.NAME] = new UIComponentConfigurationVO(GalaxyToManyBuildingsDialog,GalaxyStandardOk);
         this.uiDict[GalaxyBuildingRepairAllDialog.NAME] = new UIComponentConfigurationVO(GalaxyBuildingRepairAllDialog,GalaxyBuildingRepairAll);
         this.uiDict[GalaxyBuySlotDialog.NAME] = new UIComponentConfigurationVO(GalaxyBuySlotDialog,GalaxyCostInfo);
         this.uiDict[GalaxyWorldObjectCancelProgressDialog.NAME] = new UIComponentConfigurationVO(GalaxyWorldObjectCancelProgressDialog,GalaxyWorldObjectRefund);
         this.uiDict[GalaxyWorldObjectChooseRefundDialog.NAME] = new UIComponentConfigurationVO(GalaxyWorldObjectChooseRefundDialog,GalaxyWorldObjectChooseRefund);
         this.uiDict[GalaxyOptionDialog.NAME] = new UIComponentConfigurationVO(GalaxyOptionDialog,GalaxyOptions);
         this.uiDict[GalaxyStartResearchDialog.NAME] = new UIComponentConfigurationVO(GalaxyStartResearchDialog,GalaxyStartResearch);
         this.uiDict[GalaxyModuleActivateDialog.NAME] = new UIComponentConfigurationVO(GalaxyModuleActivateDialog,GalaxyModuleActivate);
         this.uiDict[GalaxySendMessageDialog.NAME] = new UIComponentConfigurationVO(GalaxySendMessageDialog,GalaxySendMessage);
         this.uiDict[GalaxyQuestPassedDialog.NAME] = new UIComponentConfigurationVO(GalaxyQuestPassedDialog,QuestPassedDialog);
         this.uiDict[GalaxyQuestStoryNewDialog.NAME] = new UIComponentConfigurationVO(GalaxyQuestStoryNewDialog,QuestNewDialog);
         this.uiDict[GalaxyAllianceFoundingDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceFoundingDialog,GalaxyStandardYesNo);
         this.uiDict[GalaxyAllianceInviteMemberDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceInviteMemberDialog,GalaxyStandardYesNo);
         this.uiDict[GalaxyLeaveAllianceDialog.NAME] = new UIComponentConfigurationVO(GalaxyLeaveAllianceDialog,GalaxyStandardAlertYesNo);
         this.uiDict[GalaxyAllianceRessourceDonationDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceRessourceDonationDialog,AllianceResourceDonationDialog);
         this.uiDict[GalaxySetFinalPlayerDialog.NAME] = new UIComponentConfigurationVO(GalaxySetFinalPlayerDialog,GalaxySetFinalPlayer);
         this.uiDict[GalaxyTutorialFinisherDialog.NAME] = new UIComponentConfigurationVO(GalaxyTutorialFinisherDialog,GalaxyTutorialFinisher);
         this.uiDict[GalaxyTutorialSetFactionDialog.NAME] = new UIComponentConfigurationVO(GalaxyTutorialSetFactionDialog,GalaxyTutorialSetFaction);
         this.uiDict[GalaxyTutorialConfirmFactionDialog.NAME] = new UIComponentConfigurationVO(GalaxyTutorialConfirmFactionDialog,GalaxyTutorialConfirmFaction);
         this.uiDict[GalaxyTutorialSetNamesDialog.NAME] = new UIComponentConfigurationVO(GalaxyTutorialSetNamesDialog,GalaxyTutorialSetNames);
         this.uiDict[GalaxyLevelUpDialog.NAME] = new UIComponentConfigurationVO(GalaxyLevelUpDialog,LevelUpDialog);
         this.uiDict[GalaxyFeedbackDialog.NAME] = new UIComponentConfigurationVO(GalaxyFeedbackDialog,GalaxyFeedback);
         this.uiDict[GalaxyPlayerInfoDialog.NAME] = new UIComponentConfigurationVO(GalaxyPlayerInfoDialog,PlayerInfoDialog);
         this.uiDict[GalaxyOwnAlliancePlayerInfoDialog.NAME] = new UIComponentConfigurationVO(GalaxyOwnAlliancePlayerInfoDialog,PlayerInfoDialog);
         this.uiDict[GalaxySendAllianceApplicationDialog.NAME] = new UIComponentConfigurationVO(GalaxySendAllianceApplicationDialog,GalaxySendMessage);
         this.uiDict[GalaxyMailVerificationDialog.NAME] = new UIComponentConfigurationVO(GalaxyMailVerificationDialog,MailVerificationDialog);
         this.uiDict[GalaxyMailVerificationShippingDialog.NAME] = new UIComponentConfigurationVO(GalaxyMailVerificationShippingDialog,MailVerificationShippingDialog);
         this.uiDict[GalaxyMailVerificationConfirmedDialog.NAME] = new UIComponentConfigurationVO(GalaxyMailVerificationConfirmedDialog,MailVerificationConfirmedDialog);
         this.uiDict[GalaxyAllianceMassMailingDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceMassMailingDialog,GalaxySendMessage);
         this.uiDict[GalaxyAllianceChangeNameDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceChangeNameDialog,AllianceChangeNameDialog);
         this.uiDict[GalaxyAllianceCompensateResourcesForEffectDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceCompensateResourcesForEffectDialog,AllianceCompensateDialog);
         this.uiDict[GalaxyAllianceCompensatePremiumForEffectDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceCompensatePremiumForEffectDialog,AllianceCompensateDialog);
         this.uiDict[GalaxyPortalWarpMainDialog.NAME] = new UIComponentConfigurationVO(GalaxyPortalWarpMainDialog,PortalwarpMainDialog);
         this.uiDict[GalaxyRepairPortalAndAttackDialog.NAME] = new UIComponentConfigurationVO(GalaxyRepairPortalAndAttackDialog,GalaxyBuildingRepairAll);
         this.uiDict[GalaxyPortalWarpRequestDialog.NAME] = new UIComponentConfigurationVO(GalaxyPortalWarpRequestDialog,PortalWarpRequestdialog);
         this.uiDict[GalaxyUseOwnPremiumForResourcesDialog.NAME] = new UIComponentConfigurationVO(GalaxyUseOwnPremiumForResourcesDialog,GalaxyNotEnoughResources);
         this.uiDict[GalaxyAllianceUseOwnResourcesDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceUseOwnResourcesDialog,AllianceCompensateDialog);
         this.uiDict[GalaxyNotEnoughStorageCapasityDialog.NAME] = new UIComponentConfigurationVO(GalaxyNotEnoughStorageCapasityDialog,GalaxyNotEnoughCapacity);
         this.uiDict[GalaxyChangeFactionDialog.NAME] = new UIComponentConfigurationVO(GalaxyChangeFactionDialog,GalaxyTutorialSetFaction);
         this.uiDict[GalaxyChangeFactionRequestDialog.NAME] = new UIComponentConfigurationVO(GalaxyChangeFactionRequestDialog,GalaxyRequestWithNPC);
         this.uiDict[GalaxyChangeFactionWarningDialog.NAME] = new UIComponentConfigurationVO(GalaxyChangeFactionWarningDialog,GalaxyAlertWithNPC);
         this.uiDict[GalaxyChangeStationNameDialog.NAME] = new UIComponentConfigurationVO(GalaxyChangeStationNameDialog,GalaxyChangeStationName);
         this.uiDict[GalaxySpacePortInstantCooldownDialog.NAME] = new UIComponentConfigurationVO(GalaxySpacePortInstantCooldownDialog,SpacePortCooldownDialog);
         this.uiDict[GalaxyManagementRepairAllBuildingsDialog.NAME] = new UIComponentConfigurationVO(GalaxyManagementRepairAllBuildingsDialog,GalaxyBuildingRepairAll);
         this.uiDict[GalaxyQuestDetailsDialog.NAME] = new UIComponentConfigurationVO(GalaxyQuestDetailsDialog,QuestDetailsDialog);
         this.uiDict[GalaxyDailyLoginBonusDialog.NAME] = new UIComponentConfigurationVO(GalaxyDailyLoginBonusDialog,GalaxyDailyLoginBonus);
         this.uiDict[GalaxySimpleHelpDialog.NAME] = new UIComponentConfigurationVO(GalaxySimpleHelpDialog,GalaxySimpleHelp);
         this.uiDict[GalaxyAllianceIncreaseEffectDialog.NAME] = new UIComponentConfigurationVO(GalaxyAllianceIncreaseEffectDialog,AllianceIncreaseEffectDialog);
         this.uiDict[GalaxyOnlineTimeRewardDialog.NAME] = new UIComponentConfigurationVO(GalaxyOnlineTimeRewardDialog,OnlineTimeRewardDialog);
         this.uiDict[GalaxyBuildingInfoDialog.NAME] = new UIComponentConfigurationVO(GalaxyBuildingInfoDialog,GalaxyWorldObjectInfo);
         this.uiDict[GalaxyGlobalInventoryDeleteDialog.NAME] = new UIComponentConfigurationVO(GalaxyGlobalInventoryDeleteDialog,GlobalInventoryDeleteDialog);
         this.uiDict[GalaxyHonorFinisherDialog.NAME] = new UIComponentConfigurationVO(GalaxyHonorFinisherDialog,HonorCycleFinisherDialog);
         this.uiDict[GalaxyHonorTeaserDialog.NAME] = new UIComponentConfigurationVO(GalaxyHonorTeaserDialog,HonorTeaserDialog);
         this.uiDict[GalaxyAttackerBattleReportDialog.NAME] = new UIComponentConfigurationVO(GalaxyAttackerBattleReportDialog,AttackerBattleReportDialog);
         this.uiDict[GalaxyDefenderBattleReportDialog.NAME] = new UIComponentConfigurationVO(GalaxyDefenderBattleReportDialog,DefenderBattleReportDialog);
         this.uiDict[GalaxyAmmoBuyDialog.NAME] = new UIComponentConfigurationVO(GalaxyAmmoBuyDialog,AmmoBuyDialog);
      }
      
      public function createFlashComponent(param1:String) : FlashUIComponent
      {
         var _loc2_:FlashUIComponent = null;
         var _loc3_:UIComponentConfigurationVO = null;
         if(this.uiDict[param1])
         {
            _loc3_ = this.uiDict[param1];
            return new _loc3_.uiComponentClass(new _loc3_.swcClass());
         }
         throw Error("Unknown component: " + param1);
      }
   }
}

class UIComponentConfigurationVO
{
   
   public var uiComponentClass:Class;
   
   public var swcClass:Class;
   
   public function UIComponentConfigurationVO(param1:Class, param2:Class)
   {
      super();
      this.uiComponentClass = param1;
      this.swcClass = param2;
   }
}
