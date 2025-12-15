package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.basic.event.BasicComboboxEvent;
   import com.goodgamestudios.basic.view.BasicComboboxComponent;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyMultiLineAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyTextLineAdvancedTooltipProperties;
   import com.goodgamestudios.signal.IntSignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyComboboxComponentSmall extends BasicComboboxComponent
   {
      
      public var comboboxSelectItemSignal:IntSignal = new IntSignal();
      
      private var _tooltipTextId:String;
      
      private var _tooltipTextParams:Array;
      
      private var _ttEnabled:Boolean = false;
      
      public function GalaxyComboboxComponentSmall(param1:MovieClip, param2:String = "", param3:int = 1, param4:int = 16, param5:int = 16, param6:int = 134, param7:Boolean = false)
      {
         super(param1,GalaxyComboboxItemBlue,param2,param3,param4,param5,param6,param7);
         _disp.btn_arrow.x = ITEM_WIDTH - 17 / 2;
      }
      
      override protected function onClickArrow() : void
      {
         if(_disp.bg.scaleY > 1 || isOpen)
         {
            hideItems();
         }
         else
         {
            this.showItems();
         }
      }
      
      override protected function showItems() : void
      {
         if(_enabled)
         {
            _disp.btn_arrow.gotoAndStop(1);
            _isOpen = true;
            if(_itemDir == -1)
            {
               _disp.item_Holder.y = -CLOSED_HEIGHT;
            }
            _disp.item_Holder.visible = true;
            _disp.dispatchEvent(new BasicComboboxEvent(BasicComboboxEvent.COMBOBOXSELECT,1));
         }
      }
      
      override public function selectItemIndex(param1:int) : void
      {
         super.selectItemIndex(param1);
         this.comboboxSelectItemSignal.signal(param1);
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyTooltipVO = null;
         if(!enabled)
         {
            return;
         }
         super.onMouseOver(param1);
         if(param1.target == disp.bg)
         {
            disp.bg.gotoAndStop(2);
            if(this._ttEnabled)
            {
               _loc2_ = new GalaxyTooltipVO();
               _loc2_.advancedTooltipID = GalaxyMultiLineAdvancedTooltip.NAME;
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(this._tooltipTextId,this._tooltipTextParams);
               this.layoutManager.tooltipManager.showAdvancedTooltip(_loc2_,DisplayObject(param1.target));
            }
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         if(!enabled)
         {
            return;
         }
         super.onMouseOut(param1);
         if(param1.target == disp.bg)
         {
            disp.bg.gotoAndStop(1);
            this.layoutManager.tooltipManager.hideAdvancedTooltip();
         }
      }
      
      override public function set enabled(param1:Boolean) : void
      {
         _enabled = param1;
         if(!enabled)
         {
            hideItems();
         }
         disp.btn_arrow.enableButton = _enabled;
      }
      
      public function setTooltip(param1:String, param2:Array = null) : void
      {
         this._ttEnabled = true;
         this._tooltipTextId = param1;
         this._tooltipTextParams = param2;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

