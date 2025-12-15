package com.goodgamestudios.galaxy.view.panels.premiumshop.list
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicShopWOListComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.signal.IntSignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class PremiumShopWOListComponent extends BasicShopWOListComponent
   {
      
      public var itemSelectedSignal:IntSignal = new IntSignal();
      
      public function PremiumShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
         list.mc_stepper.btn_rightArrow.toolTipText = GenericTextIds.REGISTER_BTN_NEXT;
         list.mc_stepper.btn_leftArrow.toolTipText = GenericTextIds.BUTTON_GOBACK;
      }
      
      public function get defaultItemWodID() : int
      {
         return itemsOnPage.length > 0 ? int(MovieClip(getItem(0)).wodId) : -1;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         param1.specialIconHolder.clear();
         if(GalaxyModel.costsData.primeOffer && !GalaxyModel.tutorialData.active)
         {
            param1.specialIconHolder.addChild(new GalaxyModel.costsData.primeOfferIcon() as MovieClip);
         }
      }
      
      protected function sortBySortId(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : int
      {
         var _loc3_:ShopComponent = param1.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc4_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc3_.sortId < _loc4_.sortId)
         {
            return -1;
         }
         if(_loc3_.sortId > _loc4_.sortId)
         {
            return 1;
         }
         return 0;
      }
      
      override public function fillItemsByGroup() : void
      {
         var _loc6_:MovieClip = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = getFilteredShopList();
         currentPage = Math.min(currentPage,maxPage);
         initStepper(_loc1_.length,stepLabel);
         var _loc2_:int = currentPage * itemsPerPage;
         var _loc3_:int = _loc2_;
         var _loc4_:Number = 0;
         itemCount = 0;
         itemsOnPage = new Vector.<GalaxyWorldObjectVO>();
         var _loc5_:int = 0;
         while(_loc5_ < itemsPerPage)
         {
            _loc6_ = getItem(_loc5_);
            if(_loc3_ < _loc1_.length)
            {
               ++itemCount;
               _loc6_.visible = true;
               _loc6_.bg.mouseEnabled = false;
               _loc6_.mc_contentHolder.mouseChildren = false;
               _loc6_.mc_contentHolder.mouseEnabled = false;
               _loc7_ = _loc1_[_loc3_];
               itemsOnPage.push(_loc7_);
               this.initItem(_loc6_,_loc7_);
            }
            else
            {
               _loc6_.visible = false;
               _loc6_.wodId = 0;
            }
            _loc3_++;
            _loc5_++;
         }
      }
   }
}

