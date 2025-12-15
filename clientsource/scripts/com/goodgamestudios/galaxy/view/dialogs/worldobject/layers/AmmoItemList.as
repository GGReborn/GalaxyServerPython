package com.goodgamestudios.galaxy.view.dialogs.worldobject.layers
{
   import com.goodgamestudios.ui.scrolllist.ItemList;
   import flash.display.MovieClip;
   
   internal class AmmoItemList extends ItemList
   {
      
      public function AmmoItemList(param1:MovieClip)
      {
         super(param1);
      }
      
      protected function get btn_up() : MovieClip
      {
         return _componentDisp.btn_up;
      }
      
      override protected function updateItemList(param1:int = 0) : void
      {
         super.updateItemList(param1);
         this.btn_up.enableButton = _currentStartIndex > 0;
         this.btn_down.enableButton = _currentStartIndex < _itemCount - _itemsVisibleAtOnce;
         this.btn_up.visible = true;
         this.btn_down.visible = true;
      }
      
      protected function get btn_down() : MovieClip
      {
         return _componentDisp.btn_down;
      }
   }
}

