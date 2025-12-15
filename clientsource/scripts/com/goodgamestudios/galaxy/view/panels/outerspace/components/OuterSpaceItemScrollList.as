package com.goodgamestudios.galaxy.view.panels.outerspace.components
{
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.MovieClip;
   
   public class OuterSpaceItemScrollList extends ItemScrollList
   {
      
      public var listUpdatedSignal:NoneValueSignal = new NoneValueSignal();
      
      public function OuterSpaceItemScrollList(param1:MovieClip, param2:MovieClip = null)
      {
         super(param1,param2);
      }
      
      override protected function updateItemList(param1:int = 0) : void
      {
         super.updateItemList(param1);
         this.listUpdatedSignal.signal();
      }
   }
}

