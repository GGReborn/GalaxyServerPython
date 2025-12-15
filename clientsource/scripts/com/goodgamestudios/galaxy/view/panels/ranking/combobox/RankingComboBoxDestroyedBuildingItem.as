package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BattleStatsType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxDestroyedBuildingItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxDestroyedBuildingItem()
      {
         super(new IconBuildingDestroyed(),BattleStatsType.DESTROYEDBUILDINGS,Constants_XML_Ids.TERMS_DESTROYED_BUILDINGS);
      }
      
      override public function select() : void
      {
         super.select();
         colorize();
      }
   }
}

