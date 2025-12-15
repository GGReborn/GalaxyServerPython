package
{
   public class CheckBoxButton extends BasicButton
   {
      
      public function CheckBoxButton()
      {
         super();
      }
      
      override protected function init() : void
      {
         if(!isSelected)
         {
            this.deselected();
         }
         super.init();
      }
      
      override public function set isSelected(param1:Boolean) : void
      {
         _selected = param1;
         if(_selected)
         {
            this.selected();
         }
         else
         {
            this.deselected();
         }
      }
      
      public function selected() : void
      {
         if(!enabled)
         {
            return;
         }
         _selected = true;
         this.gotoAndStop(2);
      }
      
      public function deselected() : void
      {
         if(!enabled)
         {
            return;
         }
         _selected = false;
         this.gotoAndStop(1);
      }
      
      public function toggleSelected() : void
      {
         this.isSelected = !isSelected;
      }
   }
}

