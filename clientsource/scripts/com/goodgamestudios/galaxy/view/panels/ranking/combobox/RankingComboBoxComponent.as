package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.ui.combobox.ComboBoxComponent;
   import com.goodgamestudios.ui.combobox.IComboBoxButton;
   
   public class RankingComboBoxComponent extends ComboBoxComponent
   {
      
      private var _selected:Boolean;
      
      public function RankingComboBoxComponent()
      {
         super();
      }
      
      override public function addButton(param1:IComboBoxButton) : void
      {
         super.addButton(param1);
         setSelectedItemOffset(param1.width / 2);
         setItemOffset(param1.width / 2);
         param1.x = param1.width / 2;
         expandedBackground.x = param1.width / 2;
      }
      
      override protected function setSelectedState(param1:String) : void
      {
         super.setSelectedState(param1);
         (comboBoxButton as RankingComboBoxButton).toolTipText = this.item.toolTipText;
      }
      
      public function get item() : RankingComboBoxItem
      {
         return selectedItem as RankingComboBoxItem;
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         (comboBoxButton as RankingComboBoxButton).selected = this._selected;
      }
   }
}

