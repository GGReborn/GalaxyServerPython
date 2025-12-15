package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.leaderboard.vo.HonorPlayerOneWeekLeaderboardEntryVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.GalaxyHonorOneWeekLeaderboardItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerOneWeekLeaderboardItem extends GalaxyHonorOneWeekLeaderboardItem
   {
      
      private var playerId:int;
      
      public function GalaxyHonorPlayerOneWeekLeaderboardItem(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override public function resetValues() : void
      {
         super.resetValues();
         this.playerId = 0;
         disp.mouseEnabled = false;
         textfieldManager.setText(this.item.header.txt_playerName,"");
         textfieldManager.setText(this.item.header.txt_allianceName,"");
         removeEventListener();
      }
      
      public function setValues(param1:HonorPlayerOneWeekLeaderboardEntryVO) : void
      {
         this.playerId = param1.playerID;
         textfieldManager.setText(this.item.header.txt_playerName,String(param1.playerName));
         textfieldManager.setText(this.item.header.txt_allianceName,String(param1.allianceName));
         textfieldManager.setText(this.item.body.txt_honor,String(param1.cycleHonor));
         textfieldManager.setText(this.item.body.txt_rank,String(param1.rank));
         textfieldManager.setText(this.item.body.txt_gold,String(param1.gold));
         textfieldManager.setText(this.item.body.txt_silver,String(param1.silver));
         textfieldManager.setText(this.item.body.txt_bronze,String(param1.bronze));
         if(this.playerId > 0 && this.playerId != GalaxyModel.userData.playerID)
         {
            disp.header.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
            addEventListener();
         }
      }
      
      override protected function setRank(param1:int) : void
      {
         super.setRank(param1);
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(this.playerId));
      }
      
      public function get item() : HonorPlayerOneWeekLeaderboardItem
      {
         return disp as HonorPlayerOneWeekLeaderboardItem;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

