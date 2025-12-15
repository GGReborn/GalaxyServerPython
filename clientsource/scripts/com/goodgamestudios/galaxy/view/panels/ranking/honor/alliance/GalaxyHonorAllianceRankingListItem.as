package com.goodgamestudios.galaxy.view.panels.ranking.honor.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingAllianceEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingAllianceListItemVO;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceRankingListItem extends GalaxyScrollItem
   {
      
      public const SPECIAL_RANK_ROWS:int = 10;
      
      private var _allianceID:int;
      
      public function GalaxyHonorAllianceRankingListItem(param1:MovieClip)
      {
         super(param1);
         this.item.useHandCursor = this.item.buttonMode = false;
         this.item.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         this.item.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.item.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.item.hit_name.mouseChildren = false;
         this.item.hit_name.gotoAndStop(1);
         this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
         this.item.icon_faction.useHandCursor = this.item.icon_faction.buttonMode = false;
         this.item.icon_faction.mouseChildren = false;
         this.item.playerBorder.mouseEnabled = false;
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
      
      override protected function customFillItem() : void
      {
         super.customFillItem();
         this.item.gotoAndStop(1);
         var _loc1_:HonorRankingAllianceEntryVO = (scrollItemVO as HonorRankingAllianceListItemVO).rankVO;
         if(_loc1_.rank <= this.SPECIAL_RANK_ROWS)
         {
            this.item.gotoAndStop(2);
         }
         this.item.hit_name.addEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
         this.item.hit_name.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_INFO;
         if(_loc1_.allianceID != GalaxyModel.ownAllianceData.allianceId)
         {
            this.item.playerBorder.visible = false;
         }
         else
         {
            this.item.playerBorder.visible = true;
         }
         this.item.icon_faction.gotoAndStop(_loc1_.faction);
         this.item.icon_faction.mouseChildren = false;
         this.item.icon_faction.toolTipText = _loc1_.faction + Constants_XML_Ids.NAMES_FACTION;
         this._allianceID = _loc1_.allianceID;
         textfieldManager.setText(this.item.txt_rank,String(_loc1_.rank));
         textfieldManager.setText(this.item.txt_honor,String(_loc1_.honorPoints));
         textfieldManager.setText(this.item.hit_name.txt_allianceName,_loc1_.allianceName,false);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.rewards.length)
         {
            if(_loc1_.rewards[_loc2_].rewardType == Constants_Resources.TITAN)
            {
               textfieldManager.setText(this.item.txt_titan,String(_loc1_.rewards[_loc2_].rewardAmount));
            }
            if(_loc1_.rewards[_loc2_].rewardType == Constants_Resources.SILICON)
            {
               textfieldManager.setText(this.item.txt_silicon,String(_loc1_.rewards[_loc2_].rewardAmount));
            }
            if(_loc1_.rewards[_loc2_].rewardType == Constants_Resources.ENERGY)
            {
               textfieldManager.setText(this.item.txt_energy,String(_loc1_.rewards[_loc2_].rewardAmount));
            }
            _loc2_++;
         }
         this.item.icon_faction.gotoAndStop(_loc1_.faction);
         this.item.icon_faction.toolTipText = _loc1_.faction + Constants_XML_Ids.NAMES_FACTION;
      }
      
      override public function reset() : void
      {
         textfieldManager.setText(this.item.txt_titan,"0");
         textfieldManager.setText(this.item.txt_silicon,"0");
         textfieldManager.setText(this.item.txt_energy,"0");
         this.item.hit_name.toolTipText = null;
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
         super.reset();
      }
      
      public function get item() : HonorAllianceRankingListItem
      {
         return disp as HonorAllianceRankingListItem;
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

