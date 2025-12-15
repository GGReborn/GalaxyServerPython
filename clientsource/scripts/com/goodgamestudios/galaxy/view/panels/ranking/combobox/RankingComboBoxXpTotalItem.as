package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.RankingXpType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxXpTotalItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxXpTotalItem()
      {
         super(new Icon_XP(),RankingXpType.TOTAL,Constants_XML_Ids.TERMS_TT_TOTAL_XP);
         icon.x = -2;
         icon.y = 0;
      }
      
      override public function select() : void
      {
         super.select();
         icon.y = 1;
      }
   }
}

