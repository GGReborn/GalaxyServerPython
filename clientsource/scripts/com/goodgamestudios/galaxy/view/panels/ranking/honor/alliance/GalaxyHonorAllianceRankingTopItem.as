package com.goodgamestudios.galaxy.view.panels.ranking.honor.alliance
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingAllianceEntryVO;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyAllianceExternalInfoPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.alliance.properties.GalaxyAllianceExternalInfoPanelProperties;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.GalaxyHonorRankingTopItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceRankingTopItem extends GalaxyHonorRankingTopItem
   {
      
      private var allianceID:int;
      
      public function GalaxyHonorAllianceRankingTopItem(param1:MovieClip, param2:int)
      {
         super(param1,param2);
         this.topItem.gotoAndStop(1);
         param1.header.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_INFO;
         this.topItem.body.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.topItem.body.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         this.topItem.body.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.topItem.body.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
      }
      
      override public function resetValues() : void
      {
         super.resetValues();
         this.allianceID = 0;
         textfieldManager.setText(this.topItem.header.txt_playerName,"");
         textfieldManager.setText(this.topItem.body.txt_honor,"-");
         textfieldManager.setText(this.topItem.body.txt_titan,"-");
         textfieldManager.setText(this.topItem.body.txt_silicon,"-");
         textfieldManager.setText(this.topItem.body.txt_energy,"-");
      }
      
      public function setValues(param1:HonorRankingAllianceEntryVO) : void
      {
         this.allianceID = param1.allianceID;
         textfieldManager.setText(this.topItem.header.txt_allianceName,String(param1.allianceName));
         textfieldManager.setText(this.topItem.body.txt_honor,String(param1.honorPoints));
         var _loc2_:int = 0;
         while(_loc2_ < param1.rewards.length)
         {
            if(param1.rewards[_loc2_].rewardType == Constants_Resources.TITAN)
            {
               textfieldManager.setText(this.topItem.body.txt_titan,String(param1.rewards[_loc2_].rewardAmount));
            }
            if(param1.rewards[_loc2_].rewardType == Constants_Resources.SILICON)
            {
               textfieldManager.setText(this.topItem.body.txt_silicon,String(param1.rewards[_loc2_].rewardAmount));
            }
            if(param1.rewards[_loc2_].rewardType == Constants_Resources.ENERGY)
            {
               textfieldManager.setText(this.topItem.body.txt_energy,String(param1.rewards[_loc2_].rewardAmount));
            }
            _loc2_++;
         }
         addEventListener();
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(GalaxyModel.ownAllianceData.allianceId == this.allianceID)
         {
            layoutManager.showPanel(GalaxyAllianceMenuPanel.NAME);
         }
         else
         {
            layoutManager.showPanel(GalaxyAllianceExternalInfoPanel.NAME,new GalaxyAllianceExternalInfoPanelProperties(this.allianceID));
         }
      }
      
      public function get topItem() : HonorAllianceRankingTopItem
      {
         return disp as HonorAllianceRankingTopItem;
      }
   }
}

