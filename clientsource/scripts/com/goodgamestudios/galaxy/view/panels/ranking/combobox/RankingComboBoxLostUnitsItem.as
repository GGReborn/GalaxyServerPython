package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BattleStatsType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxLostUnitsItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxLostUnitsItem()
      {
         super(new IconUnitsLost(),BattleStatsType.LOSTUNITS,Constants_XML_Ids.TERMS_LOST_UNITS);
      }
      
      override public function select() : void
      {
         super.select();
         colorize();
      }
   }
}

