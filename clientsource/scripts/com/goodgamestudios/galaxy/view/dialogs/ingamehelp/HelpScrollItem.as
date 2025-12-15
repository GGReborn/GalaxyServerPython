package com.goodgamestudios.galaxy.view.dialogs.ingamehelp
{
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class HelpScrollItem extends GalaxyScrollItem
   {
      
      public function HelpScrollItem(param1:MovieClip)
      {
         super(param1);
         param1.mouseChildren = false;
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
         if(!isActive)
         {
            _disp.gotoAndStop(2);
            _disp.parent.setChildIndex(_disp,_disp.parent.numChildren - 1);
         }
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         this.onActiveStateChange();
      }
      
      override protected function onActiveStateChange() : void
      {
         if(isActive)
         {
            _disp.gotoAndStop(3);
            _disp.parent.setChildIndex(_disp,_disp.parent.numChildren - 1);
         }
         else
         {
            _disp.gotoAndStop(1);
         }
      }
      
      override protected function customFillItem() : void
      {
         textfieldManager.saveAndSetText(_disp.txt_value,(scrollItemVO as HelpScrollItemVO).itemText);
      }
   }
}

