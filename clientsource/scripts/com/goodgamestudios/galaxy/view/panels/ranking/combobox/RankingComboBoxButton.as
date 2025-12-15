package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.ui.combobox.AComboBoxButton;
   import com.goodgamestudios.ui.combobox.IComboBoxButton;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class RankingComboBoxButton extends AComboBoxButton implements IComboBoxButton
   {
      
      private var _selected:Boolean;
      
      public function RankingComboBoxButton()
      {
         super(new GalaxyComboboxButtonBackgroundRanking());
         this.layer.buttonMode = true;
      }
      
      public function set toolTipText(param1:String) : void
      {
         (disp as MovieClip).toolTipText = param1;
         (disp as MovieClip).mouseChildren = false;
      }
      
      override protected function _onMouseOver(param1:MouseEvent) : void
      {
         super._onMouseOver(param1);
      }
      
      override protected function _onMouseOut(param1:MouseEvent) : void
      {
         super._onMouseOut(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function get layer() : GalaxyComboboxButtonBackgroundRanking
      {
         return disp as GalaxyComboboxButtonBackgroundRanking;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         (disp as GalaxyComboboxButtonBackgroundRanking).bg.isSelected = this._selected;
      }
   }
}

