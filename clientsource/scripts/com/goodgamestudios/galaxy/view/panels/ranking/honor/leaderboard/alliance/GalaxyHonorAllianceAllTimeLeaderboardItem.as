package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorAllianceAllTimeLeaderboardEntryVO;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.GalaxyHonorAllTimeLeaderboadItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceAllTimeLeaderboardItem extends GalaxyHonorAllTimeLeaderboadItem
   {
      
      private var allianceId:int;
      
      public function GalaxyHonorAllianceAllTimeLeaderboardItem(param1:MovieClip, param2:int)
      {
         super(param1,param2);
         this.item.nameplate.gotoAndStop(1);
         this.item.txt_allianceName.mouseEnabled = false;
      }
      
      override public function resetValues() : void
      {
         super.resetValues();
         this.allianceId = 0;
         textfieldManager.setText(this.item.txt_allianceName,"");
      }
      
      public function setValues(param1:HonorAllianceAllTimeLeaderboardEntryVO = null) : void
      {
         this.allianceId = param1.allianceID;
         textfieldManager.setText(this.item.txt_allianceName,String(param1.allianceName));
         textfieldManager.setText(this.item.txt_honor,String(param1.totalHonor));
         textfieldManager.setText(this.item.txt_rank,String(param1.rank));
         textfieldManager.setText(this.item.txt_gold,String(param1.gold));
         textfieldManager.setText(this.item.txt_silver,String(param1.silver));
         textfieldManager.setText(this.item.txt_bronze,String(param1.bronze));
         disp.nameplate.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_INFO;
         addEventListener();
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
      
      public function get item() : HonorAllianceAllTimeLeaderboardItem
      {
         return disp as HonorAllianceAllTimeLeaderboardItem;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

