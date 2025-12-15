package com.goodgamestudios.galaxy.view.panels.booster.list
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.booster.ActiveBoosterContentVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems.AActiveBoosterListItem;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyActiveBoosterUIList extends GalaxyFlashUIComponent
   {
      
      public static const SINGLE_ITEM_TWEEN_TIME:Number = 0.05;
      
      public static const DEFAULT_ITEM_COUNT:int = 2;
      
      public static const MAX_VISIBLE_ITEMS:int = 10;
      
      private var itemRenders:Vector.<IItemRender>;
      
      public function GalaxyActiveBoosterUIList(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.itemRenders = new Vector.<IItemRender>();
      }
      
      public function updateList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:IItemRender = null;
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc3_:Vector.<IItemRender> = new Vector.<IItemRender>();
         var _loc4_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.playerBooster.viewboosterList;
         _loc1_ = 0;
         while(_loc1_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc1_];
            _loc2_ = GalaxyModel.playerBooster.activeBoosterListItemFactory.createItem(_loc5_.type);
            _loc2_.addDisp((_loc2_ as AActiveBoosterListItem).createDisp(),this.itemHolder);
            _loc2_.content = new ActiveBoosterContentVO(_loc5_);
            _loc2_.y = _loc1_ * _loc2_.height;
            _loc3_.push(_loc2_);
            _loc1_++;
         }
         this.destroyItemsFromList();
         this.itemRenders = _loc3_;
      }
      
      public function tweenItemsIn() : void
      {
         var _loc1_:AActiveBoosterListItem = null;
         var _loc3_:Number = NaN;
         var _loc2_:int = DEFAULT_ITEM_COUNT;
         while(_loc2_ < this.itemRenders.length)
         {
            if(_loc2_ <= MAX_VISIBLE_ITEMS)
            {
               _loc1_ = this.itemRenders[_loc2_] as AActiveBoosterListItem;
               _loc1_.activeBoosterListItem.visible = true;
               _loc1_.activeBoosterListItem.alpha = 0;
               GTweener.removeTweens(_loc1_.activeBoosterListItem);
               _loc3_ = _loc2_ * SINGLE_ITEM_TWEEN_TIME;
               GTweener.to(_loc1_.activeBoosterListItem,GalaxyActiveBoosterUIList.SINGLE_ITEM_TWEEN_TIME,{"alpha":1},{"delay":_loc3_});
            }
            _loc2_++;
         }
      }
      
      public function tweenItemsOut() : void
      {
         var _loc1_:AActiveBoosterListItem = null;
         var _loc3_:Number = NaN;
         var _loc2_:int = int(this.itemRenders.length - 1);
         while(_loc2_ > DEFAULT_ITEM_COUNT - 1)
         {
            if(_loc2_ <= MAX_VISIBLE_ITEMS)
            {
               _loc1_ = this.itemRenders[_loc2_] as AActiveBoosterListItem;
               GTweener.removeTweens(_loc1_.activeBoosterListItem);
               if(_loc1_.activeBoosterListItem.alpha < 1)
               {
                  _loc3_ = 0;
               }
               else
               {
                  _loc3_ = (Math.min(this.itemRenders.length,MAX_VISIBLE_ITEMS) - _loc2_) * SINGLE_ITEM_TWEEN_TIME;
               }
               GTweener.to(_loc1_.activeBoosterListItem,GalaxyActiveBoosterUIList.SINGLE_ITEM_TWEEN_TIME,{"alpha":0},{
                  "delay":_loc3_,
                  "onComplete":this.onTweenItemsOutComplete
               });
            }
            _loc2_--;
         }
      }
      
      private function onTweenItemsOutComplete(param1:GTween) : void
      {
         (param1.target as MovieClip).visible = false;
      }
      
      private function get itemHolder() : emptyMC
      {
         return disp as emptyMC;
      }
      
      override public function destroy() : void
      {
         this.destroyItemsFromList();
         super.destroy();
      }
      
      public function get contentHeight() : Number
      {
         return this.itemRenders.length * AActiveBoosterListItem.MAX_HEIGHT;
      }
      
      public function get countItems() : int
      {
         return this.itemRenders.length;
      }
      
      private function destroyItemsFromList() : void
      {
         while(this.itemRenders.length > 0)
         {
            this.itemRenders[0].destroy();
            this.itemRenders.splice(0,1);
         }
      }
   }
}

