package com.goodgamestudios.galaxy.model.components
{
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.ui.scrolllist.ScrollItem;
   import flash.display.MovieClip;
   
   public class GalaxyScrollItem extends ScrollItem
   {
      
      public function GalaxyScrollItem(param1:MovieClip)
      {
         super(param1);
         param1.useHandCursor = param1.buttonMode = true;
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

