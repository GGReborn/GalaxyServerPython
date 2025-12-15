package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorAllianceOneWeekLeaderboardEntryVO;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.GalaxyHonorOneWeekLeaderboardItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceOneWeekLeaderboardItem extends GalaxyHonorOneWeekLeaderboardItem
   {
      
      private var allianceId:int;
      
      public function GalaxyHonorAllianceOneWeekLeaderboardItem(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override public function resetValues() : void
      {
         super.resetValues();
         this.allianceId = 0;
         disp.mouseEnabled = false;
         textfieldManager.setText(this.item.header.txt_allianceName,"");
         removeEventListener();
      }
      
      public function setValues(param1:HonorAllianceOneWeekLeaderboardEntryVO) : void
      {
         this.allianceId = param1.allianceID;
         textfieldManager.setText(this.item.header.txt_allianceName,String(param1.allianceName));
         textfieldManager.setText(this.item.body.txt_honor,String(param1.cycleHonor));
         textfieldManager.setText(this.item.body.txt_rank,String(param1.rank));
         textfieldManager.setText(this.item.body.txt_gold,String(param1.gold));
         textfieldManager.setText(this.item.body.txt_silver,String(param1.silver));
         textfieldManager.setText(this.item.body.txt_bronze,String(param1.bronze));
         disp.header.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_INFO;
         addEventListener();
      }
      
      override protected function setRank(param1:int) : void
      {
         super.setRank(param1);
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(GalaxyModel.ownAllianceData.allianceId == this.allianceId)
         {
            layoutManager.showPanel(GalaxyAllianceMenuPanel.NAME);
         }
         else
         {
            layoutManager.showPanel(GalaxyAllianceExternalInfoPanel.NAME,new GalaxyAllianceExternalInfoPanelProperties(this.allianceId));
         }
      }
      
      public function get item() : HonorAllianceOneWeekLeaderboardItem
      {
         return disp as HonorAllianceOneWeekLeaderboardItem;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

