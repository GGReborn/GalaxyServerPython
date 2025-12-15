package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.components.GalaxyRadioGroupComponent;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanelProperties;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.GalaxyHonorRankingSublayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.*;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceLeaderboardPanel extends GalaxyHonorLeaderboardPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyHonorAllianceLeaderboardPanel";
      
      private var subLayerRadioGroup:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      public function GalaxyHonorAllianceLeaderboardPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.layer.txt_headline,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_ALLIANCE);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_ALLTIME] = new GalaxyHonorAllianceAllTimeLeaderboardSublayer(this.layer.honorAllianceAllTimeLeaderboardSublayer);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK1] = new GalaxyHonorAllianceOneWeekLeaderboardSublayer(this.layer.honorAllianceOneWeekLeaderboardSublayer,0);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK2] = new GalaxyHonorAllianceOneWeekLeaderboardSublayer(this.layer.honorAllianceOneWeekLeaderboardSublayer,1);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK3] = new GalaxyHonorAllianceOneWeekLeaderboardSublayer(this.layer.honorAllianceOneWeekLeaderboardSublayer,2);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK4] = new GalaxyHonorAllianceOneWeekLeaderboardSublayer(this.layer.honorAllianceOneWeekLeaderboardSublayer,3);
      }
      
      override public function show() : void
      {
         super.show();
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
            case this.layer.btn_close:
               hide();
               layoutManager.showPanel(GalaxyRankingPanel.NAME,new GalaxyRankingPanelProperties(GalaxyRankingPanel.RANKING_HONOR,GalaxyHonorRankingSublayer.RANKING_HONOR_ALLIANCE));
         }
      }
      
      private function get layer() : HonorAllianceLeaderboardPanel
      {
         return disp as HonorAllianceLeaderboardPanel;
      }
   }
}

