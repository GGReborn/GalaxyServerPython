package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BattleStatsType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxDestroyedUnitsItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxDestroyedUnitsItem()
      {
         super(new IconUnitsDestroyed(),BattleStatsType.DESTROYEDUNITS,Constants_XML_Ids.TERMS_DESTROYED_UNITS);
         icon.scaleX = icon.scaleY = 0.8;
      }
      
      override public function select() : void
      {
         super.select();
         icon.x = 1;
         icon.y = 2;
         colorize();
      }
   }
}

