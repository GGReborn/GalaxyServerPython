package com.goodgamestudios.galaxy.view.panels.ranking.honor.player
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingPlayerEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingPlayerListItemVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player.GalaxyHonorPlayerLeaderboardPanel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerRankingSublayer extends GalaxyCategorySubLayer
   {
      
      private var rank1Item:GalaxyHonorPlayerRankingTopItem;
      
      private var rank2Item:GalaxyHonorPlayerRankingTopItem;
      
      private var rank3Item:GalaxyHonorPlayerRankingTopItem;
      
      private var topRanks:Vector.<GalaxyHonorPlayerRankingTopItem>;
      
      private var itemList:GalaxyHonorPlayerRankingList;
      
      public function GalaxyHonorPlayerRankingSublayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.layer.btnLeaderboard:
               layoutManager.showPanel(GalaxyHonorPlayerLeaderboardPanel.NAME);
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.itemList = new GalaxyHonorPlayerRankingList(this.layer.mcItemContainer);
         this.itemList.scrollInstanceName = "item";
         this.itemList.scrollItemClass = GalaxyHonorPlayerRankingListItem;
         this.itemList.initList();
         this.itemList.naviSignal.add(this.onNaviSignal);
         this.layer.mcItemContainer.shadow.mouseEnabled = false;
         this.rank1Item = new GalaxyHonorPlayerRankingTopItem(this.layer.rank1,1);
         this.rank2Item = new GalaxyHonorPlayerRankingTopItem(this.layer.rank2,2);
         this.rank3Item = new GalaxyHonorPlayerRankingTopItem(this.layer.rank3,3);
         this.topRanks = new Vector.<GalaxyHonorPlayerRankingTopItem>();
         this.topRanks.push(this.rank1Item);
         this.topRanks.push(this.rank2Item);
         this.topRanks.push(this.rank3Item);
         this.layer.btnLeaderboard.toolTipText = Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_USER;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.honorPlayerRankingData.rankingListUpdatedSignal.add(this.onRanksLoaded);
      }
      
      override public function show() : void
      {
         super.show();
         textfieldManager.saveAndSetText(this.layer.btnLeaderboard.textField,Constants_XML_Ids.RANKING_BTN_HONOR_LEADERBOARD);
         this.updateList(-1);
      }
      
      override public function destroy() : void
      {
         this.itemList.remove();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.honorPlayerRankingData.rankingListUpdatedSignal.remove(this.onRanksLoaded);
         this.itemList.naviSignal.remove(this.onNaviSignal);
         super.removeEventsOnDestroy();
      }
      
      private function onNaviSignal(param1:int) : void
      {
         this.updateList(param1);
      }
      
      private function updateList(param1:int) : void
      {
         GalaxyModel.honorPlayerRankingData.requestList(param1);
      }
      
      private function onRanksLoaded() : void
      {
         var _loc2_:HonorRankingPlayerEntryVO = null;
         var _loc3_:HonorRankingPlayerListItemVO = null;
         textfieldManager.setText(this.layer.txt_name,GalaxyModel.userData.userName);
         textfieldManager.setText(this.layer.txt_honor,String(GalaxyModel.honorPlayerRankingData.ownHonorVO.honorPoints));
         textfieldManager.setText(this.layer.txt_rank,String(GalaxyModel.honorPlayerRankingData.ownHonorVO.honorRanking));
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.topRanks.length)
         {
            this.topRanks[_loc1_].resetValues();
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < GalaxyModel.honorPlayerRankingData.topRankingList.length)
         {
            this.topRanks[_loc1_].setValues(GalaxyModel.honorPlayerRankingData.topRankingList[_loc1_]);
            _loc1_++;
         }
         this.itemList.clear();
         this.itemList.resetItems();
         for each(_loc2_ in GalaxyModel.honorPlayerRankingData.rankingList)
         {
            _loc3_ = new HonorRankingPlayerListItemVO();
            _loc3_.rankVO = _loc2_;
            this.itemList.pushContent(_loc3_);
         }
         this.itemList.initList(0);
         this.itemList.updateNavi();
      }
      
      public function get layer() : HonorPlayerRankingSubLayer
      {
         return disp as HonorPlayerRankingSubLayer;
      }
   }
}

