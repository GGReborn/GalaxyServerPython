package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.RankingXpType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxXpMilitaryItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxXpMilitaryItem()
      {
         super(new IconXPMilitary(),RankingXpType.BATTLE,Constants_XML_Ids.TERMS_XP_MILITARY);
      }
      
      override public function select() : void
      {
         super.select();
         icon.x = 0;
         icon.y = 1;
         colorize();
      }
   }
}

