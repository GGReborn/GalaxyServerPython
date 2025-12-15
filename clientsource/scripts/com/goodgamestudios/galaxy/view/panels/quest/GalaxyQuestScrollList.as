package com.goodgamestudios.galaxy.view.panels.quest
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.MovieClip;
   
   public class GalaxyQuestScrollList extends ItemScrollList
   {
      
      public function GalaxyQuestScrollList(param1:MovieClip, param2:MovieClip = null)
      {
         super(param1,param2);
         _componentDisp.btn_up.toolTipText = Constants_XML_Ids.QUESTMENU_TT_UP;
         _componentDisp.btn_down.toolTipText = Constants_XML_Ids.QUESTMENU_TT_DOWN;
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

