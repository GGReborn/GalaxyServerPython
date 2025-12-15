package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard.player
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.galaxy.constants.Constants_Assets;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerOneWeekLeaderboardSublayer extends GalaxyCategorySubLayer
   {
      
      private var topRanks:Vector.<GalaxyHonorPlayerOneWeekLeaderboardItem>;
      
      private var weekIndex:int;
      
      public function GalaxyHonorPlayerOneWeekLeaderboardSublayer(param1:DisplayObject, param2:int)
      {
         super(param1);
         this.weekIndex = param2;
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
         this.layer.bgHolder.clear();
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_FILENAME);
         var _loc2_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_LEADERBOARD_CLASS,_loc1_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
         this.layer.bgHolder.addChild(_loc2_ as DisplayObject);
         this.topRanks = new Vector.<GalaxyHonorPlayerOneWeekLeaderboardItem>(3,true);
         this.topRanks[0] = new GalaxyHonorPlayerOneWeekLeaderboardItem(this.layer.item0,1);
         this.topRanks[1] = new GalaxyHonorPlayerOneWeekLeaderboardItem(this.layer.item1,2);
         this.topRanks[2] = new GalaxyHonorPlayerOneWeekLeaderboardItem(this.layer.item2,3);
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
         GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.requestOneWeekLeaderboard(this.weekIndex);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.playerOneWeekLeaderboardUpdatedSignal.add(this.onRanksLoaded);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.playerOneWeekLeaderboardUpdatedSignal.remove(this.onRanksLoaded);
      }
      
      private function onRanksLoaded() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.topRanks.length)
         {
            this.topRanks[_loc1_].resetValues();
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.oneWeekRanks.length)
         {
            this.topRanks[_loc1_].setValues(GalaxyModel.honorLeaderboardData.honorPlayerLeaderboardData.oneWeekRanks[_loc1_]);
            _loc1_++;
         }
      }
      
      public function get layer() : HonorPlayerOneWeekLeaderboardSublayer
      {
         return disp as HonorPlayerOneWeekLeaderboardSublayer;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

