package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.RankingXpType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxXpMissionsItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxXpMissionsItem()
      {
         super(new IconXPMissions(),RankingXpType.QUEST,Constants_XML_Ids.TERMS_XP_QUEST);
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

