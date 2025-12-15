package com.goodgamestudios.galaxy.view.panels.research.list
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicWOListComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyResearchWOListComponent extends BasicWOListComponent
   {
      
      public static const ITEMSPERPAGE:int = 10;
      
      private var MAX_WIDTH:int = 100;
      
      private var MAX_HEIGHT:int = 80;
      
      private var _itemDelegates:Vector.<GalaxyResearchWOListItemDelegate>;
      
      public function GalaxyResearchWOListComponent(param1:DisplayObject)
      {
         super(param1);
         this.researchList.mc_stepper.btn_rightArrow.toolTipText = GenericTextIds.REGISTER_BTN_NEXT;
         this.researchList.mc_stepper.btn_leftArrow.toolTipText = GenericTextIds.BUTTON_GOBACK;
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc6_:GalaxyResearchWOListItemDelegate = null;
         var _loc1_:String = currentCategory.toLowerCase();
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         if(this._itemDelegates)
         {
            for each(_loc6_ in this._itemDelegates)
            {
               _loc6_.destroy();
            }
         }
         this._itemDelegates = new Vector.<GalaxyResearchWOListItemDelegate>();
         if(!GalaxyModel.researchData.getResearchItems(_loc1_))
         {
            return _loc2_;
         }
         switch(currentCategory)
         {
            case Constants_Basic.BUILDING_CATEGORY_DEFENSE:
               _loc3_ = GalaxyModel.researchData.researchedDefence;
               break;
            case Constants_Basic.UNIT_CATEGORY_UNIT:
               _loc3_ = GalaxyModel.researchData.researchedUnits;
               break;
            case Constants_Basic.BUILDING_CATEGORY_BOOSTER:
               _loc3_ = GalaxyModel.researchData.researchedBooster;
         }
         var _loc4_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.worldObjectData.getAvailableItems(_loc3_,GalaxyModel.researchData.getResearchItems(_loc1_));
         for each(_loc5_ in _loc4_)
         {
            _loc2_.push(_loc5_);
         }
         _loc2_.sort(sortShopItems);
         return _loc2_;
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         super.initItem(param1,param2);
         var _loc3_:GalaxyResearchWOListItemDelegate = new GalaxyResearchWOListItemDelegate(param1 as ResearchItem,param2);
         this._itemDelegates.push(_loc3_);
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
      
      override protected function get maxWidth() : int
      {
         return this.MAX_WIDTH;
      }
      
      override protected function get maxHeight() : int
      {
         return this.MAX_HEIGHT;
      }
      
      override protected function get itemsPerPage() : int
      {
         return ITEMSPERPAGE;
      }
      
      public function get researchList() : GalaxyResearchList
      {
         return disp as GalaxyResearchList;
      }
   }
}

