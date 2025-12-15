package com.goodgamestudios.galaxy.view.panels.ranking.honor.alliance
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.ui.scrolllist.ItemList;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllianceRankingList extends ItemList
   {
      
      public var naviSignal:IntSignal;
      
      public function GalaxyHonorAllianceRankingList(param1:MovieClip)
      {
         super(param1);
         _componentDisp.icon_rank.toolTipText = Constants_XML_Ids.TERMS_HONOR_RANKING;
         _componentDisp.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         _componentDisp.icon_faction.toolTipText = Constants_XML_Ids.TERMS_FACTION;
         this.textfieldManager.saveAndSetText(_componentDisp.txt_playernameHeader,GenericTextIds.COMMON_NAME);
         this.textfieldManager.saveAndSetText(_componentDisp.txt_allianceNameHeader,Constants_XML_Ids.RANKING_COPY_ALLIANCE_NAME);
         this.textfieldManager.saveAndSetText(_componentDisp.txt_rewardsHeader,Constants_XML_Ids.TERMS_REWARD);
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
         this.naviSignal.signal(GalaxyModel.honorAllianceRankingData.startRank + GalaxyModel.honorAllianceRankingData.LIST_STEP * 1.5);
      }
      
      override protected function naviUp() : void
      {
         super.naviUp();
         _componentDisp.btn_up.enableButton = false;
         _componentDisp.btn_down.enableButton = false;
         var _loc1_:int = GalaxyModel.honorAllianceRankingData.startRank - GalaxyModel.honorAllianceRankingData.LIST_STEP * 0.5;
         if(GalaxyModel.honorAllianceRankingData.startRank - GalaxyModel.honorAllianceRankingData.LIST_STEP <= 4)
         {
            _loc1_ = 4;
         }
         this.naviSignal.signal(_loc1_);
      }
      
      override public function updateNavi() : void
      {
         super.updateNavi();
         _componentDisp.btn_up.enableButton = GalaxyModel.honorAllianceRankingData.startRank > 4;
         _componentDisp.btn_down.enableButton = !GalaxyModel.honorAllianceRankingData.isEndOfList;
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

