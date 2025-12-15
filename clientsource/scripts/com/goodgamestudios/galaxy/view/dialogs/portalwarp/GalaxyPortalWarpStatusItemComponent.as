package com.goodgamestudios.galaxy.view.dialogs.portalwarp
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.portalwarp.GalaxyPortalWarpData;
   import com.goodgamestudios.galaxy.model.components.portalwarp.PortalWarpVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyPortalWarpStatusItemComponent
   {
      
      private var statsItems:Vector.<GalaxyPortalWarpStatusItem>;
      
      private var _disp:DisplayObject;
      
      public function GalaxyPortalWarpStatusItemComponent(param1:DisplayObject)
      {
         var _loc2_:GalaxyPortalWarpStatusItem = null;
         super();
         this._disp = param1;
         this.statsItems = new Vector.<GalaxyPortalWarpStatusItem>();
         _loc2_ = new GalaxyPortalWarpStatusItem(this.layer.warp_stats_item1);
         _loc2_.setNum(1);
         this.statsItems.push(_loc2_);
         _loc2_ = new GalaxyPortalWarpStatusItem(this.layer.warp_stats_item2);
         _loc2_.setNum(2);
         this.statsItems.push(_loc2_);
         _loc2_ = new GalaxyPortalWarpStatusItem(this.layer.warp_stats_item3);
         _loc2_.setNum(3);
         this.statsItems.push(_loc2_);
      }
      
      public function show() : void
      {
         this.updateProgress();
      }
      
      public function updateProgress() : void
      {
         var _loc4_:PortalWarpVO = null;
         var _loc5_:GalaxyPortalWarpStatusItem = null;
         var _loc1_:Vector.<PortalWarpVO> = GalaxyModel.portalWarpData.warpList;
         var _loc2_:int = GalaxyPortalWarpData.NUM_WARPS;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            _loc5_ = this.statsItems[_loc3_];
            _loc5_.restInSeconds = _loc4_.restInSeconds;
            _loc3_++;
         }
      }
      
      public function get layer() : MovieClip
      {
         return this._disp as MovieClip;
      }
   }
}

