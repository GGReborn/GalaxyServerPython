package com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers
{
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.MovieClip;
   
   public class GalaxyAllianceMemberScrollList extends ItemScrollList
   {
      
      public function GalaxyAllianceMemberScrollList(param1:MovieClip, param2:MovieClip = null)
      {
         super(param1,param2);
      }
      
      override protected function updateItemList(param1:int = 0) : void
      {
         super.updateItemList(param1);
         _componentDisp.btn_up.visible = true;
         _componentDisp.btn_down.visible = true;
         _componentDisp.btn_up.enableButton = _currentStartIndex > 0;
         _componentDisp.btn_down.enableButton = _currentStartIndex < _itemCount - _itemsVisibleAtOnce;
      }
   }
}

