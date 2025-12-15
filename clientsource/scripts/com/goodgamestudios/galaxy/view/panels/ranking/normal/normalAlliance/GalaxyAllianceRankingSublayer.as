package com.goodgamestudios.galaxy.view.panels.ranking.normal.normalAlliance
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.AllianceRankingOrder;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.C2SRankingAllianceVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingAllianceListItemVO;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingAllianceVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.*;
   import com.goodgamestudios.galaxy.view.panels.ranking.combobox.*;
   import com.goodgamestudios.ui.combobox.IComboBoxButton;
   import com.goodgamestudios.ui.combobox.IComboBoxExpandedBackground;
   import flash.display.DisplayObject;
   
   public class GalaxyAllianceRankingSublayer extends GalaxyCategorySubLayer implements IGalaxyRankingSublayer
   {
      
      private var itemList:GalaxyAllianceRankingList;
      
      private var _serverListParams:Object;
      
      private var comboBoxXp:RankingComboBoxComponent;
      
      private var comboBoxDestroyed:RankingComboBoxComponent;
      
      private var comboBoxHonor:RankingComboBoxComponent;
      
      private var currentOrder:int;
      
      public function GalaxyAllianceRankingSublayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc3_:int = 0;
         super.init();
         this.itemList = new GalaxyAllianceRankingList(this.layer.mc_itemContainer);
         this.itemList.scrollItemClass = GalaxyAllianceRankingListItem;
         this.itemList.initList();
         this.itemList.naviSignal.add(this.onNaviSignal);
         this.layer.icon_membercount.toolTipText = Constants_XML_Ids.TERMS_MEMBERCOUNT;
         this.layer.icon_alliance_power.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_POWER;
         this.layer.icon_rank.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_RANK;
         this.layer.icon_faction.toolTipText = Constants_XML_Ids.TERMS_FACTION;
         textfieldManager.saveAndSetText(this.layer.txt_title_alliancename,Constants_XML_Ids.RANKING_COPY_ALLIANCE_NAME);
         var _loc1_:IComboBoxExpandedBackground = new RankingComboBoxExpandedBackground();
         var _loc2_:IComboBoxButton = new RankingComboBoxButton();
         this.comboBoxXp = new RankingComboBoxComponent();
         this.comboBoxXp.setSelectedItemHolder(this.layer.comboBoxSelectedItemHolderXP);
         this.comboBoxXp.setListItemHolder(this.layer.comboBoxListItemHolderXP);
         this.comboBoxXp.addExpandedBackground(_loc1_);
         this.comboBoxXp.addButton(_loc2_);
         this.comboBoxXp.addItem(new RankingComboBoxXpTotalItem());
         this.comboBoxXp.addItem(new RankingComboBoxXpMissionsItem());
         this.comboBoxXp.addItem(new RankingComboBoxXpBuildingItem());
         this.comboBoxXp.addItem(new RankingComboBoxXpMilitaryItem());
         this.comboBoxXp.addItem(new RankingComboBoxXpResearchItem());
         _loc3_ = 0;
         while(_loc3_ < this.comboBoxXp.items.length)
         {
            this.comboBoxXp.items[_loc3_].setClickFunction(this.changeColumnXp);
            _loc3_++;
         }
         this.comboBoxXp.arrangeItems();
         this.comboBoxXp.selected = true;
         var _loc4_:IComboBoxExpandedBackground = new RankingComboBoxExpandedBackground();
         var _loc5_:IComboBoxButton = new RankingComboBoxButton();
         this.comboBoxDestroyed = new RankingComboBoxComponent();
         this.comboBoxDestroyed.setSelectedItemHolder(this.layer.comboBoxSelectedItemHolderDestroyed);
         this.comboBoxDestroyed.setListItemHolder(this.layer.comboBoxListItemHolderDestroyed);
         this.comboBoxDestroyed.addExpandedBackground(_loc4_);
         this.comboBoxDestroyed.addButton(_loc5_);
         this.comboBoxDestroyed.addItem(new RankingComboBoxDestroyedBuildingItem());
         this.comboBoxDestroyed.addItem(new RankingComboBoxDestroyedUnitsItem());
         this.comboBoxDestroyed.addItem(new RankingComboBoxLostBuildingItem());
         this.comboBoxDestroyed.addItem(new RankingComboBoxLostUnitsItem());
         _loc3_ = 0;
         while(_loc3_ < this.comboBoxDestroyed.items.length)
         {
            this.comboBoxDestroyed.items[_loc3_].setClickFunction(this.changeColumnDestroyed);
            _loc3_++;
         }
         this.comboBoxDestroyed.arrangeItems();
         var _loc6_:IComboBoxExpandedBackground = new RankingComboBoxExpandedBackground();
         var _loc7_:IComboBoxButton = new RankingComboBoxButton();
         this.comboBoxHonor = new RankingComboBoxComponent();
         this.comboBoxHonor.setSelectedItemHolder(this.layer.comboBoxSelectedItemHolderHonor);
         this.comboBoxHonor.setListItemHolder(this.layer.comboBoxListItemHolderHonor);
         this.comboBoxHonor.addExpandedBackground(_loc6_);
         this.comboBoxHonor.addButton(_loc7_);
         this.comboBoxHonor.addItem(new RankingComboBoxHonorTotalItem());
         this.comboBoxHonor.addItem(new RankingComboBoxHonorCycleItem());
         _loc3_ = 0;
         while(_loc3_ < this.comboBoxHonor.items.length)
         {
            this.comboBoxHonor.items[_loc3_].setClickFunction(this.changeColumnHonor);
            _loc3_++;
         }
         this.comboBoxHonor.arrangeItems();
         this.currentOrder = AllianceRankingOrder.XP;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.rankingData.allianceRankingInfoLoadedSignal.add(this.onRanksLoaded);
      }
      
      override public function show() : void
      {
         super.show();
         this._serverListParams = new Object();
         GalaxyModel.rankingData.lastSearchValue = GalaxyModel.ownAllianceData.allianceId != -1 ? GalaxyModel.ownAllianceData.allianceName : "";
         this.comboBoxXp.setToDefault();
         this.comboBoxDestroyed.setToDefault();
         this.comboBoxHonor.setToDefault();
         this.changeColumnXp();
      }
      
      override public function destroy() : void
      {
         this.itemList.remove();
         this.comboBoxXp.destroy();
         this.comboBoxDestroyed.destroy();
         this.comboBoxHonor.destroy();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.itemList.naviSignal.remove(this.onNaviSignal);
         GalaxyModel.rankingData.allianceRankingInfoLoadedSignal.remove(this.onRanksLoaded);
         super.removeEventsOnDestroy();
      }
      
      private function changeColumnXp() : void
      {
         this.comboBoxDestroyed.setToDefault();
         this.comboBoxHonor.setToDefault();
         this.comboBoxXp.selected = true;
         this.comboBoxDestroyed.selected = false;
         this.comboBoxHonor.selected = false;
         this.currentOrder = AllianceRankingOrder.XP;
         this.updateList(GalaxyModel.rankingData.lastSearchValue);
      }
      
      private function changeColumnDestroyed() : void
      {
         this.comboBoxXp.setToDefault();
         this.comboBoxHonor.setToDefault();
         this.comboBoxXp.selected = false;
         this.comboBoxDestroyed.selected = true;
         this.comboBoxHonor.selected = false;
         this.currentOrder = AllianceRankingOrder.BATTLESTATS;
         this.updateList(GalaxyModel.rankingData.lastSearchValue);
      }
      
      private function changeColumnHonor() : void
      {
         this.comboBoxXp.setToDefault();
         this.comboBoxDestroyed.setToDefault();
         this.comboBoxXp.selected = false;
         this.comboBoxDestroyed.selected = false;
         this.comboBoxHonor.selected = true;
         this.currentOrder = AllianceRankingOrder.HONOR;
         this.updateList(GalaxyModel.rankingData.lastSearchValue);
      }
      
      private function updateList(param1:String) : void
      {
         this._serverListParams.SV = param1;
         this._serverListParams.OB = this.currentOrder;
         this._serverListParams.XT = this.comboBoxXp.item.type;
         this._serverListParams.BT = this.comboBoxDestroyed.item.type;
         this._serverListParams.HT = this.comboBoxHonor.item.type;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SRankingAllianceVO(this._serverListParams));
      }
      
      private function onNaviSignal(param1:int) : void
      {
         this.updateList(param1.toString());
      }
      
      public function get layer() : AllianceRankingListLayer
      {
         return disp as AllianceRankingListLayer;
      }
      
      private function onRanksLoaded() : void
      {
         var _loc1_:RankingAllianceVO = null;
         var _loc2_:RankingAllianceListItemVO = null;
         this.itemList.clear();
         for each(_loc1_ in GalaxyModel.rankingData.allianceRankingEntries)
         {
            _loc2_ = new RankingAllianceListItemVO();
            _loc2_.rankingAllianceVO = _loc1_;
            this.itemList.pushContent(_loc2_);
         }
         this.itemList.initList(0);
         this.itemList.updateNavi();
      }
      
      public function get serverListParams() : Object
      {
         return this._serverListParams;
      }
   }
}

