package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.RankingHonorType;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxHonorTotalItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxHonorTotalItem()
      {
         super(new IconHonorTotal(),RankingHonorType.TOTAL,Constants_XML_Ids.TERMS_TOTAL_HONOR);
         icon.scaleX = icon.scaleY = 0.8;
      }
      
      override public function select() : void
      {
         super.select();
         colorize();
         icon.y = 2;
      }
   }
}

