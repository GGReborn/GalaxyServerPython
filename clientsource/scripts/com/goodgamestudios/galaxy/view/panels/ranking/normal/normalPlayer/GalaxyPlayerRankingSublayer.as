package com.goodgamestudios.galaxy.view.panels.ranking.normal.normalPlayer
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.PlayerRankingOrder;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.C2SRankingPlayerCommandVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingPlayerEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingPlayerListItemVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.*;
   import com.goodgamestudios.galaxy.view.panels.ranking.combobox.*;
   import com.goodgamestudios.ui.combobox.IComboBoxButton;
   import com.goodgamestudios.ui.combobox.IComboBoxExpandedBackground;
   import flash.display.DisplayObject;
   
   public class GalaxyPlayerRankingSublayer extends GalaxyCategorySubLayer implements IGalaxyRankingSublayer
   {
      
      private var itemList:GalaxyPlayerRankingList;
      
      private var comboBoxXp:RankingComboBoxComponent;
      
      private var comboBoxDestroyed:RankingComboBoxComponent;
      
      private var comboBoxHonor:RankingComboBoxComponent;
      
      private var currentOrder:int;
      
      private var _serverListParams:Object;
      
      public function GalaxyPlayerRankingSublayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc3_:int = 0;
         super.init();
         this.itemList = new GalaxyPlayerRankingList(this.layer.mc_itemContainer);
         this.itemList.scrollInstanceName = "i";
         this.itemList.scrollItemClass = GalaxyPlayerRankingListItem;
         this.itemList.initList();
         this.itemList.naviSignal.add(this.onNaviSignal);
         this.layer.icon_level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.layer.icon_sector.toolTipText = Constants_XML_Ids.TERMS_SECTOR;
         this.layer.icon_faction.toolTipText = Constants_XML_Ids.TERMS_FACTION;
         this.layer.icon_rank.toolTipText = Constants_XML_Ids.TERMS_USER_RANK;
         textfieldManager.saveAndSetText(this.layer.txt_tite_aliance_name,Constants_XML_Ids.RANKING_COPY_ALLIANCE_NAME);
         textfieldManager.saveAndSetText(this.layer.txt_title_user_name,GenericTextIds.COMMON_NAME);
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
         this.currentOrder = PlayerRankingOrder.XP;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.rankingData.rankingPlayerInfoLoadedSignal.add(this.onRanksLoaded);
      }
      
      override public function show() : void
      {
         super.show();
         this._serverListParams = new Object();
         GalaxyModel.rankingData.lastSearchValue = GalaxyModel.userData.userName;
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
         GalaxyModel.rankingData.rankingPlayerInfoLoadedSignal.remove(this.onRanksLoaded);
         super.removeEventsOnDestroy();
      }
      
      private function onNaviSignal(param1:int) : void
      {
         this.updateList(param1.toString());
      }
      
      private function changeColumnXp() : void
      {
         this.comboBoxDestroyed.setToDefault();
         this.comboBoxHonor.setToDefault();
         this.comboBoxXp.selected = true;
         this.comboBoxDestroyed.selected = false;
         this.comboBoxHonor.selected = false;
         this.currentOrder = PlayerRankingOrder.XP;
         this.updateList(GalaxyModel.rankingData.lastSearchValue);
      }
      
      private function changeColumnDestroyed() : void
      {
         this.comboBoxXp.setToDefault();
         this.comboBoxHonor.setToDefault();
         this.comboBoxXp.selected = false;
         this.comboBoxDestroyed.selected = true;
         this.comboBoxHonor.selected = false;
         this.currentOrder = PlayerRankingOrder.BATTLESTATS;
         this.updateList(GalaxyModel.rankingData.lastSearchValue);
      }
      
      private function changeColumnHonor() : void
      {
         this.comboBoxXp.setToDefault();
         this.comboBoxDestroyed.setToDefault();
         this.comboBoxXp.selected = false;
         this.comboBoxDestroyed.selected = false;
         this.comboBoxHonor.selected = true;
         this.currentOrder = PlayerRankingOrder.HONOR;
         this.updateList(GalaxyModel.rankingData.lastSearchValue);
      }
      
      private function updateList(param1:String) : void
      {
         this._serverListParams.SV = param1;
         this._serverListParams.OB = this.currentOrder;
         this._serverListParams.XT = this.comboBoxXp.item.type;
         this._serverListParams.BT = this.comboBoxDestroyed.item.type;
         this._serverListParams.HT = this.comboBoxHonor.item.type;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SRankingPlayerCommandVO(this._serverListParams));
      }
      
      public function get layer() : PlayerRankingListLayer
      {
         return disp as PlayerRankingListLayer;
      }
      
      private function onRanksLoaded() : void
      {
         var _loc1_:RankingPlayerEntryVO = null;
         var _loc2_:RankingPlayerListItemVO = null;
         this.itemList.clear();
         this.itemList.resetItems();
         for each(_loc1_ in GalaxyModel.rankingData.playerRankingEntries)
         {
            _loc2_ = new RankingPlayerListItemVO();
            _loc2_.rankVO = _loc1_;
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

