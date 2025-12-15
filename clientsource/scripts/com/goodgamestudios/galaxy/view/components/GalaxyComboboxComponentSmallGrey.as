package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.basic.event.BasicComboboxEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyComboboxComponentSmallGrey extends GalaxyComboboxComponentSmall
   {
      
      public function GalaxyComboboxComponentSmallGrey(param1:MovieClip, param2:String = "", param3:int = 1, param4:int = 16, param5:int = 16, param6:int = 134, param7:Boolean = false)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
         _disp.shadow.width = param6;
         _disp.shadow.visible = false;
         _disp.shadow.mouseEnabled = false;
      }
      
      override protected function showItems() : void
      {
         if(_enabled)
         {
            _disp.btn_arrow.gotoAndStop(1);
            _disp.bg.gotoAndStop(3);
            _disp.shadow.visible = true;
            _isOpen = true;
            if(_itemDir == -1)
            {
               _disp.item_Holder.y = -CLOSED_HEIGHT;
            }
            _disp.item_Holder.visible = true;
            _disp.dispatchEvent(new BasicComboboxEvent(BasicComboboxEvent.COMBOBOXSELECT,1));
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         if(!_isOpen)
         {
            _disp.shadow.visible = false;
            super.onMouseOut(param1);
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         if(!_isOpen)
         {
            _disp.shadow.visible = false;
            super.onMouseOver(param1);
         }
      }
   }
}

