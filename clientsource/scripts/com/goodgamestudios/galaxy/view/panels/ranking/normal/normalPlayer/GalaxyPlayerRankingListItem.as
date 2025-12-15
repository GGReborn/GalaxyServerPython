package com.goodgamestudios.galaxy.view.panels.ranking.normal.normalPlayer
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingPlayerEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.RankingPlayerListItemVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyPlayerRankingListItem extends GalaxyScrollItem
   {
      
      private var _playerID:int;
      
      public function GalaxyPlayerRankingListItem(param1:MovieClip)
      {
         super(param1);
         this.item.useHandCursor = this.item.buttonMode = false;
         this.item.hit_name.mouseChildren = false;
         this.item.hit_name.gotoAndStop(1);
         this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
         this.item.icon_faction.useHandCursor = this.item.icon_faction.buttonMode = false;
         this.item.icon_faction.mouseChildren = false;
      }
      
      private function onMouseClickHit(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(this._playerID));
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
         var _loc1_:RankingPlayerEntryVO = (scrollItemVO as RankingPlayerListItemVO).rankVO;
         if(_loc1_.playerId != GalaxyModel.userData.playerID)
         {
            this.item.hit_name.addEventListener(MouseEvent.CLICK,this.onMouseClickHit);
            this.item.hit_name.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
            this.item.hit_name.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
            this.item.hit_name.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
            this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
         }
         else
         {
            this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = false;
         }
         this._playerID = _loc1_.playerId;
         textfieldManager.setText(this.item.txt_level,String(_loc1_.playerLevel));
         textfieldManager.setText(this.item.hit_name.txt_label,_loc1_.playerName,false);
         textfieldManager.setText(this.item.hit_name.txt_alliance_name,_loc1_.allianceName,false);
         textfieldManager.setText(this.item.txt_player_rank,String(_loc1_.rank));
         textfieldManager.setText(this.item.txt_sector,Constants_Outerspace.getSectorNameByStationPosition(_loc1_.stationX,_loc1_.stationY));
         textfieldManager.setText(this.item.txt_xp,String(_loc1_.xp));
         textfieldManager.setText(this.item.txt_destroyed,String(_loc1_.destroyed));
         textfieldManager.setText(this.item.txt_totalHonor,String(_loc1_.honor));
         this.item.icon_faction.gotoAndStop(_loc1_.factionId);
         this.item.icon_faction.toolTipText = _loc1_.factionId + Constants_XML_Ids.NAMES_FACTION;
         if(_loc1_.isSearchResult)
         {
            this.item.gotoAndStop(3);
         }
         if(_loc1_.isPlayer)
         {
            this.item.gotoAndStop(2);
         }
      }
      
      override public function reset() : void
      {
         this.item.hit_name.toolTipText = null;
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
         super.reset();
      }
      
      public function get item() : PlayerRankingListItem
      {
         return disp as PlayerRankingListItem;
      }
      
      override public function remove() : void
      {
         super.remove();
         this.item.hit_name.toolTipText = null;
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
      }
   }
}

