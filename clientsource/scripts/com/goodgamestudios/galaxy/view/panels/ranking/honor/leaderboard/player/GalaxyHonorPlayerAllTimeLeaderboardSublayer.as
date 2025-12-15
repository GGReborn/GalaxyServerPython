package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerAllTimeLeaderboardSublayer extends GalaxyCategorySubLayer
   {
      
      private var topRanks:Vector.<GalaxyHonorPlayerAllTimeLeaderboardItem>;
      
      public function GalaxyHonorPlayerAllTimeLeaderboardSublayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.topRanks = new Vector.<GalaxyHonorPlayerAllTimeLeaderboardItem>(3,true);
         this.topRanks[0] = new GalaxyHonorPlayerAllTimeLeaderboardItem(this.layer.item0,1);
         this.topRanks[1] = new GalaxyHonorPlayerAllTimeLeaderboardItem(this.layer.item1,2);
         this.topRanks[2] = new GalaxyHonorPlayerAllTimeLeaderboardItem(this.layer.item2,3);
      }
      
      override public function show() : void
      {
         super.show();
         this.updateList();
      }
      
      override public function updateContent() : void
      {
         super.updateContent();
         this.updateList();
      }
      
      private function updateList() : void
      {
         GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.requestAlltimeLeaderboard();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.playerAllTimeLeaderboardUpdatedSignal.add(this.onLeaderboardLoaded);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.playerAllTimeLeaderboardUpdatedSignal.remove(this.onLeaderboardLoaded);
      }
      
      private function onLeaderboardLoaded() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.topRanks.length)
         {
            this.topRanks[_loc1_].resetValues();
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.allTimeRanks.length)
         {
            this.topRanks[_loc1_].setValues(GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.allTimeRanks[_loc1_]);
            _loc1_++;
         }
      }
      
      public function get layer() : HonorPlayerAllTimeLeaderboardSublayer
      {
         return disp as HonorPlayerAllTimeLeaderboardSublayer;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

