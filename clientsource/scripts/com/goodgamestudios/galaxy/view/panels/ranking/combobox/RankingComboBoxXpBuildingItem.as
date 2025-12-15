package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.RankingXpType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxXpBuildingItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxXpBuildingItem()
      {
         super(new IconXPBuilding(),RankingXpType.BUILDING,Constants_XML_Ids.TERMS_XP_INFRASTRUCTURE);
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

