package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.RankingHonorType;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   
   public class RankingComboBoxHonorCycleItem extends RankingComboBoxItem implements IComboBoxItem
   {
      
      public function RankingComboBoxHonorCycleItem()
      {
         super(new Icon_Honor_Simple(),RankingHonorType.CURRENTCYCLE,Constants_XML_Ids.TERMS_HONOR);
         var _loc1_:ColorMatrix = new ColorMatrix();
         _loc1_.fill(16777215);
         icon.filters = [_loc1_.filter];
      }
      
      override public function select() : void
      {
         super.select();
         icon.filters = [];
         icon.y = 2;
      }
   }
}

