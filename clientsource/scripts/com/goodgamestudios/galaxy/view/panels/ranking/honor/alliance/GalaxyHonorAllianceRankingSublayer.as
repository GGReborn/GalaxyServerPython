package com.goodgamestudios.galaxy.view.panels.ranking.honor.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.C2SHonorCycleAllianceRankingListVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingAllianceEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingAllianceListItemVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.alliance.GalaxyHonorAllianceLeaderboardPanel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceRankingSublayer extends GalaxyCategorySubLayer
   {
      
      private var rank1Item:GalaxyHonorAllianceRankingTopItem;
      
      private var rank2Item:GalaxyHonorAllianceRankingTopItem;
      
      private var rank3Item:GalaxyHonorAllianceRankingTopItem;
      
      private var topRanks:Vector.<GalaxyHonorAllianceRankingTopItem>;
      
      private var itemList:GalaxyHonorAllianceRankingList;
      
      public function GalaxyHonorAllianceRankingSublayer(param1:DisplayObject)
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
               layoutManager.showPanel(GalaxyHonorAllianceLeaderboardPanel.NAME);
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.itemList = new GalaxyHonorAllianceRankingList(this.layer.mcItemContainer);
         this.itemList.scrollInstanceName = "item";
         this.itemList.scrollItemClass = GalaxyHonorAllianceRankingListItem;
         this.itemList.initList();
         this.itemList.naviSignal.add(this.onNaviSignal);
         this.layer.mcItemContainer.shadow.mouseEnabled = false;
         this.rank1Item = new GalaxyHonorAllianceRankingTopItem(this.layer.rank1,1);
         this.rank2Item = new GalaxyHonorAllianceRankingTopItem(this.layer.rank2,2);
         this.rank3Item = new GalaxyHonorAllianceRankingTopItem(this.layer.rank3,3);
         this.topRanks = new Vector.<GalaxyHonorAllianceRankingTopItem>();
         this.topRanks.push(this.rank1Item);
         this.topRanks.push(this.rank2Item);
         this.topRanks.push(this.rank3Item);
         this.layer.btnLeaderboard.toolTipText = Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_ALLIANCE;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.honorAllianceRankingData.rankingListUpdatedSignal.add(this.onRanksLoaded);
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
         this.itemList.naviSignal.remove(this.onNaviSignal);
         GalaxyModel.honorAllianceRankingData.rankingListUpdatedSignal.remove(this.onRanksLoaded);
         super.removeEventsOnDestroy();
      }
      
      private function onNaviSignal(param1:int) : void
      {
         this.updateList(param1);
      }
      
      private function updateList(param1:int) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorCycleAllianceRankingListVO(param1));
      }
      
      public function get layer() : HonorAllianceRankingSubLayer
      {
         return disp as HonorAllianceRankingSubLayer;
      }
      
      private function onRanksLoaded() : void
      {
         var _loc2_:HonorRankingAllianceEntryVO = null;
         var _loc3_:HonorRankingAllianceListItemVO = null;
         if(GalaxyModel.ownAllianceData.allianceId != -1)
         {
            textfieldManager.setText(this.layer.txt_name,GalaxyModel.ownAllianceData.allianceName);
            textfieldManager.setText(this.layer.txt_honor,String(GalaxyModel.honorAllianceRankingData.ownAllianceVO.honorPoints));
            textfieldManager.setText(this.layer.txt_rank,String(GalaxyModel.honorAllianceRankingData.ownAllianceVO.honorRanking));
         }
         else
         {
            textfieldManager.saveAndSetText(this.layer.txt_name,Constants_XML_Ids.ALLIANCEMENU_TT_FUNCTION_NO_ALLIANCE_LOCKED);
            textfieldManager.setText(this.layer.txt_honor,"-");
            textfieldManager.setText(this.layer.txt_rank,"-");
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.topRanks.length)
         {
            this.topRanks[_loc1_].resetValues();
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < GalaxyModel.honorAllianceRankingData.topRankingList.length)
         {
            this.topRanks[_loc1_].setValues(GalaxyModel.honorAllianceRankingData.topRankingList[_loc1_]);
            _loc1_++;
         }
         this.itemList.clear();
         this.itemList.resetItems();
         for each(_loc2_ in GalaxyModel.honorAllianceRankingData.rankingList)
         {
            _loc3_ = new HonorRankingAllianceListItemVO();
            _loc3_.rankVO = _loc2_;
            this.itemList.pushContent(_loc3_);
         }
         this.itemList.initList(0);
         this.itemList.updateNavi();
      }
   }
}

