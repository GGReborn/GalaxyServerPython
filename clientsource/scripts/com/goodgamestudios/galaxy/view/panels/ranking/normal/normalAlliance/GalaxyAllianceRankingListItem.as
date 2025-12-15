package com.goodgamestudios.galaxy.view.panels.ranking.normal.normalAlliance
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingAllianceListItemVO;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingAllianceVO;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceRankingListItem extends GalaxyScrollItem
   {
      
      private var _allianceID:int;
      
      public function GalaxyAllianceRankingListItem(param1:MovieClip)
      {
         super(param1);
         param1.useHandCursor = param1.buttonMode = false;
         this.item.hit_name.addEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
         this.item.hit_name.toolTipText = Constants_XML_Ids.ALLIANCEINFO_TITLE_ALLIANCEINFO;
         this.item.hit_name.mouseChildren = false;
         this.item.hit_name.gotoAndStop(1);
         this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
      }
      
      private function onMouseClickHit(param1:MouseEvent) : void
      {
         if(GalaxyModel.ownAllianceData.allianceId == this._allianceID)
         {
            layoutManager.showPanel(GalaxyAllianceMenuPanel.NAME);
         }
         else
         {
            layoutManager.showPanel(GalaxyAllianceExternalInfoPanel.NAME,new GalaxyAllianceExternalInfoPanelProperties(this._allianceID));
         }
      }
      
      private function onRollOverHit(param1:MouseEvent) : void
      {
         this.item.hit_name.gotoAndStop(2);
      }
      
      private function onRollOutHit(param1:MouseEvent) : void
      {
         this.item.hit_name.gotoAndStop(1);
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      override protected function customFillItem() : void
      {
         super.customFillItem();
         this.item.gotoAndStop(1);
         var _loc1_:RankingAllianceVO = (scrollItemVO as RankingAllianceListItemVO).rankingAllianceVO;
         this._allianceID = _loc1_.allianceID;
         textfieldManager.setText(this.item.hit_name.txt_player_name,_loc1_.name,false);
         textfieldManager.setText(this.item.txt_member_count,String(_loc1_.memberCount));
         textfieldManager.setText(this.item.txt_player_rank,String(_loc1_.rank));
         textfieldManager.setText(this.item.txt_power,String(_loc1_.power));
         textfieldManager.setText(this.item.txt_xp,String(_loc1_.xp));
         textfieldManager.setText(this.item.txt_destroyed,String(_loc1_.destroyed));
         textfieldManager.setText(this.item.txt_totalHonor,String(_loc1_.honor));
         this.item.icon_faction.gotoAndStop(_loc1_.faction);
         this.item.icon_faction.mouseChildren = false;
         this.item.icon_faction.toolTipText = _loc1_.faction + Constants_XML_Ids.NAMES_FACTION;
         if(_loc1_.isSearchResult)
         {
            this.item.gotoAndStop(3);
         }
         if(_loc1_.isPlayerAlliance)
         {
            this.item.gotoAndStop(2);
         }
      }
      
      private function get item() : AllianceRankingListItem
      {
         return disp as AllianceRankingListItem;
      }
   }
}

