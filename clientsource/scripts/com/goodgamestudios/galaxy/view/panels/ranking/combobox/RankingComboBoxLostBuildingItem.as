package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BattleStatsType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxLostBuildingItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxLostBuildingItem()
      {
         super(new IconBuildingLost(),BattleStatsType.LOSTBUILDINGS,Constants_XML_Ids.TERMS_LOST_BUILDINGS);
      }
      
      override public function select() : void
      {
         super.select();
         colorize();
      }
   }
}

