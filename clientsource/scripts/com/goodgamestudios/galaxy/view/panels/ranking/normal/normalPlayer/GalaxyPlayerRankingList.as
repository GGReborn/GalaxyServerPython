package com.goodgamestudios.galaxy.view.panels.ranking.normal.normalPlayer
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.ui.scrolllist.ItemList;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyPlayerRankingList extends ItemList
   {
      
      public var naviSignal:IntSignal;
      
      public function GalaxyPlayerRankingList(param1:MovieClip)
      {
         super(param1);
         _componentDisp.btn_down.toolTipText = Constants_XML_Ids.RANKING_TT_DOWN;
         _componentDisp.btn_up.toolTipText = Constants_XML_Ids.RANKING_TT_UP;
         this.naviSignal = new IntSignal();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:* = !(param1.target is BasicButton && (param1.target as BasicButton).enabled == false);
         if(_loc2_)
         {
            super.onClick(param1);
         }
      }
      
      override protected function naviDown() : void
      {
         super.naviDown();
         _componentDisp.btn_up.enableButton = false;
         _componentDisp.btn_down.enableButton = false;
         this.naviSignal.signal(GalaxyModel.rankingData.playerStartRank + GalaxyModel.rankingData.PLAYER_LIST_STEP_DOWN);
      }
      
      override protected function naviUp() : void
      {
         super.naviUp();
         _componentDisp.btn_up.enableButton = false;
         _componentDisp.btn_down.enableButton = false;
         var _loc1_:int = GalaxyModel.rankingData.playerStartRank - GalaxyModel.rankingData.PLAYER_LIST_STEP_UP;
         if(GalaxyModel.rankingData.playerStartRank - GalaxyModel.rankingData.PLAYER_LIST_STEP_UP < 1)
         {
            _loc1_ = 1;
         }
         this.naviSignal.signal(_loc1_);
      }
      
      override public function updateNavi() : void
      {
         super.updateNavi();
         _componentDisp.btn_up.enableButton = GalaxyModel.rankingData.playerStartRank > 1;
         _componentDisp.btn_down.enableButton = !GalaxyModel.rankingData.playerRankingIsEndOfList;
      }
   }
}

