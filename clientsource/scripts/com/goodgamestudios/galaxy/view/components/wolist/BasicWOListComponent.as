package com.goodgamestudios.galaxy.view.components.wolist
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.components.BasicValueStepperDelegate;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class BasicWOListComponent extends GalaxyFlashUIComponent
   {
      
      private var MAX_WIDTH:int = 70;
      
      private var _maxWidth:int;
      
      private var MAX_HEIGHT:int = 90;
      
      private var _maxHeight:int;
      
      private var _itemsPerPage:int = 5;
      
      private var _currentCategory:String;
      
      private var _maxPage:int = 0;
      
      private var _currentPage:int = 0;
      
      protected var itemCount:int;
      
      private var _pageStepper:BasicValueStepperDelegate;
      
      private var _stepLabel:String = "";
      
      protected var itemsOnPage:Vector.<GalaxyWorldObjectVO>;
      
      public function BasicWOListComponent(param1:DisplayObject)
      {
         super(param1);
         this.list.mouseChildren = true;
         this.list.mouseEnabled = true;
         if(this.list.mc_stepper)
         {
            this.stepLabel = Constants_XML_Ids.TERMS_COPY_PAGESWITCH;
            this._pageStepper = new BasicValueStepperDelegate(this.list.mc_stepper);
         }
      }
      
      public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         return null;
      }
      
      protected function sortShopItems(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : int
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
      
      public function fillItemsByGroup() : void
      {
         var _loc6_:MovieClip = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = this.getFilteredShopList();
         this.currentPage = Math.min(this.currentPage,this.maxPage);
         this.initStepper(_loc1_.length,this.stepLabel);
         var _loc2_:int = this.currentPage * this.itemsPerPage;
         var _loc3_:int = _loc2_;
         var _loc4_:Number = 0;
         this.itemCount = 0;
         this.itemsOnPage = new Vector.<GalaxyWorldObjectVO>();
         var _loc5_:int = 0;
         while(_loc5_ < this.itemsPerPage)
         {
            _loc6_ = this.getItem(_loc5_);
            if(_loc3_ < _loc1_.length)
            {
               ++this.itemCount;
               _loc6_.visible = true;
               if(_loc6_.bg)
               {
                  _loc6_.bg.mouseEnabled = false;
               }
               if(_loc6_.mc_contentHolder)
               {
                  _loc6_.mc_contentHolder.mouseChildren = false;
                  _loc6_.mc_contentHolder.mouseEnabled = false;
               }
               _loc7_ = _loc1_[_loc3_];
               this.initItem(_loc6_,_loc7_);
               this.itemsOnPage.push(_loc7_);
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
      
      protected function getItem(param1:int) : MovieClip
      {
         return this.list["v" + param1] as MovieClip;
      }
      
      protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         if(!param1 || !param2)
         {
            return;
         }
         param1.wodId = param2.wodId;
      }
      
      protected function initStepper(param1:int, param2:String) : void
      {
         this.maxPage = (param1 - 1) / this.itemsPerPage;
         if(this._pageStepper)
         {
            this._pageStepper.updateSteps(this.currentPage,this.maxPage,param2);
         }
         this.stepLabel = param2;
      }
      
      protected function get maxAvailablePage() : int
      {
         return int(this.getFilteredShopList().length / this.itemsPerPage);
      }
      
      override public function addEventsOnShow() : void
      {
         var _loc2_:MovieClip = null;
         super.addEventsOnShow();
         var _loc1_:int = 0;
         while(_loc1_ < this.itemsPerPage)
         {
            _loc2_ = this.getItem(_loc1_);
            _loc2_.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverItem);
            _loc2_.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutItem);
            _loc1_++;
         }
         if(this._pageStepper)
         {
            this._pageStepper.stepperSwitchPageSignal.add(this.onSwitchPage);
         }
      }
      
      protected function onRollOverItem(param1:MouseEvent) : void
      {
      }
      
      protected function onRollOutItem(param1:MouseEvent) : void
      {
      }
      
      override public function removeEventsOnHide() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.itemsPerPage)
         {
            _loc2_ = this.getItem(_loc1_);
            _loc2_.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverItem);
            _loc2_.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutItem);
            _loc1_++;
         }
         if(this._pageStepper)
         {
            this._pageStepper.stepperSwitchPageSignal.remove(this.onSwitchPage);
         }
      }
      
      public function changeCategory(param1:String) : void
      {
         this.currentCategory = param1;
      }
      
      private function onSwitchPage(param1:int) : void
      {
         this.currentPage = param1;
         this.fillItemsByGroup();
      }
      
      public function get list() : MovieClip
      {
         return disp as MovieClip;
      }
      
      protected function get itemsPerPage() : int
      {
         return this._itemsPerPage;
      }
      
      protected function set itemsPerPage(param1:int) : void
      {
         this._itemsPerPage = param1;
      }
      
      protected function get currentPage() : int
      {
         return this._currentPage;
      }
      
      protected function set currentPage(param1:int) : void
      {
         this._currentPage = param1;
      }
      
      public function set maxPage(param1:int) : void
      {
         this._maxPage = param1;
      }
      
      public function get maxPage() : int
      {
         return this._maxPage;
      }
      
      protected function get currentCategory() : String
      {
         return this._currentCategory;
      }
      
      protected function set currentCategory(param1:String) : void
      {
         this._currentCategory = param1;
      }
      
      protected function get maxWidth() : int
      {
         return this.MAX_WIDTH;
      }
      
      protected function get maxHeight() : int
      {
         return this.MAX_HEIGHT;
      }
      
      public function get stepLabel() : String
      {
         return this._stepLabel;
      }
      
      public function set stepLabel(param1:String) : void
      {
         this._stepLabel = param1;
      }
   }
}

