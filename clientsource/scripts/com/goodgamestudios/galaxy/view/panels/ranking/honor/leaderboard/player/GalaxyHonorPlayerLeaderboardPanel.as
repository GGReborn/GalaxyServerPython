package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player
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
   
   public class GalaxyHonorPlayerLeaderboardPanel extends GalaxyHonorLeaderboardPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyHonorPlayerLeaderboardPanel";
      
      private var subLayerRadioGroup:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      public function GalaxyHonorPlayerLeaderboardPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.layer.txt_headline,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_USER);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_ALLTIME] = new GalaxyHonorPlayerAllTimeLeaderboardSublayer(this.layer.honorPlayerAllTimeLeaderboardSublayer);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK1] = new GalaxyHonorPlayerOneWeekLeaderboardSublayer(this.layer.honorPlayerOneWeekLeaderboardSublayer,0);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK2] = new GalaxyHonorPlayerOneWeekLeaderboardSublayer(this.layer.honorPlayerOneWeekLeaderboardSublayer,1);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK3] = new GalaxyHonorPlayerOneWeekLeaderboardSublayer(this.layer.honorPlayerOneWeekLeaderboardSublayer,2);
         _subLayer[GalaxyHonorLeaderboardPanel.LEADERBOARDSUBLAYER + GalaxyHonorLeaderboardPanel.SUBLAYER_INDEX_WEEK4] = new GalaxyHonorPlayerOneWeekLeaderboardSublayer(this.layer.honorPlayerOneWeekLeaderboardSublayer,3);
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
               layoutManager.showPanel(GalaxyRankingPanel.NAME,new GalaxyRankingPanelProperties(GalaxyRankingPanel.RANKING_HONOR,GalaxyHonorRankingSublayer.RANKING_HONOR_PLAYER));
         }
      }
      
      public function get layer() : HonorPlayerLeaderboardPanel
      {
         return disp as HonorPlayerLeaderboardPanel;
      }
   }
}

