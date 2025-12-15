package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.ui.combobox.AComboBoxExpandedBackground;
   import com.goodgamestudios.ui.combobox.IComboBoxExpandedBackground;
   
   public class RankingComboBoxExpandedBackground extends AComboBoxExpandedBackground implements IComboBoxExpandedBackground
   {
      
      public function RankingComboBoxExpandedBackground()
      {
         super(new GalaxyComboboxExpandedBackgroundRanking());
         disp.x = 3;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

"";

