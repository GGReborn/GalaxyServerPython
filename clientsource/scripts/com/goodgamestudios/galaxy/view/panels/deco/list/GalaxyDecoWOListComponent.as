package com.goodgamestudios.galaxy.view.panels.deco.list
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicShopWOListComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyDecoWOListComponent extends BasicShopWOListComponent
   {
      
      public function GalaxyDecoWOListComponent(param1:DisplayObject)
      {
         super(param1);
         this.decoList.mc_stepper.btn_rightArrow.toolTipText = GenericTextIds.REGISTER_BTN_NEXT;
         this.decoList.mc_stepper.btn_leftArrow.toolTipText = GenericTextIds.BUTTON_GOBACK;
      }
      
      protected function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
      }
      
      override protected function get maxAvailablePage() : int
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:ShopComponent = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = getFilteredShopList();
         var _loc2_:int = -1;
         for each(_loc3_ in _loc1_)
         {
            _loc4_ = _loc3_.getComponent(ShopComponent.TYPE) as ShopComponent;
            _loc2_++;
         }
         return int(_loc2_ / itemsPerPage);
      }
      
      override public function changeCategory(param1:String) : void
      {
         if(currentCategory == param1)
         {
            return;
         }
         currentPage = 0;
         currentCategory = param1;
         fillItemsByGroup();
      }
      
      override public function onRemoveDragItem() : void
      {
         this.decoList.i0.bg.alpha = 1;
         this.decoList.i1.bg.alpha = 1;
         this.decoList.i2.bg.alpha = 1;
         this.decoList.i3.bg.alpha = 1;
         this.decoList.i4.bg.alpha = 1;
      }
      
      private function get decoList() : MovieClip
      {
         return disp as MovieClip;
      }
   }
}

