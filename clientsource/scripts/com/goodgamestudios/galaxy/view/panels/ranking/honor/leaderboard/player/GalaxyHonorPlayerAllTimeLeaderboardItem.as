package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorPlayerAlltimeLeaderboardEntryVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.GalaxyHonorAllTimeLeaderboadItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerAllTimeLeaderboardItem extends GalaxyHonorAllTimeLeaderboadItem
   {
      
      private var playerId:int;
      
      public function GalaxyHonorPlayerAllTimeLeaderboardItem(param1:MovieClip, param2:int)
      {
         super(param1,param2);
         this.item.nameplate.gotoAndStop(1);
         this.item.txt_playerName.mouseEnabled = false;
         this.item.txt_allianceName.mouseEnabled = false;
      }
      
      override public function resetValues() : void
      {
         super.resetValues();
         this.playerId = 0;
         textfieldManager.setText(this.item.txt_playerName,"");
         textfieldManager.setText(this.item.txt_allianceName,"");
      }
      
      public function setValues(param1:HonorPlayerAlltimeLeaderboardEntryVO = null) : void
      {
         this.playerId = param1.playerID;
         textfieldManager.setText(this.item.txt_playerName,String(param1.playerName));
         textfieldManager.setText(this.item.txt_allianceName,String(param1.allianceName));
         textfieldManager.setText(this.item.txt_honor,String(param1.totalHonor));
         textfieldManager.setText(this.item.txt_rank,String(param1.rank));
         textfieldManager.setText(this.item.txt_gold,String(param1.gold));
         textfieldManager.setText(this.item.txt_silver,String(param1.silver));
         textfieldManager.setText(this.item.txt_bronze,String(param1.bronze));
         if(this.playerId > 0 && this.playerId != GalaxyModel.userData.playerID)
         {
            disp.nameplate.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
            addEventListener();
         }
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(this.playerId));
      }
      
      public function get item() : HonorPlayerAllTimeLeaderboardItem
      {
         return disp as HonorPlayerAllTimeLeaderboardItem;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

