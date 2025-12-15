package com.goodgamestudios.galaxy.view.panels.ranking
{
   import com.adobe.utils.StringUtil;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.C2SRankingAllianceVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.C2SRankingPlayerCommandVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.GalaxyRankingModel;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySublayerPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.GalaxyHonorRankingSublayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.normal.normalAlliance.GalaxyAllianceRankingSublayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.normal.normalPlayer.GalaxyPlayerRankingSublayer;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   import flash.utils.Dictionary;
   
   public class GalaxyRankingPanel extends GalaxyCategorySublayerPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxyRankingPanel";
      
      public static const RANKING_PLAYER:String = "player";
      
      public static const RANKING_ALLIANCE:String = "alliance";
      
      public static const RANKING_HONOR:String = "honor";
      
      private var _sublayerSelected:String;
      
      public function GalaxyRankingPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_RANKING;
      }
      
      override protected function init() : void
      {
         super.init();
         _subLayer = new Dictionary();
         _subLayer[RANKING_PLAYER] = new GalaxyPlayerRankingSublayer(this.panel.comp_player_ranking);
         _subLayer[RANKING_ALLIANCE] = new GalaxyAllianceRankingSublayer(this.panel.comp_alliance_ranking);
         _subLayer[RANKING_HONOR] = new GalaxyHonorRankingSublayer(this.panel.comp_honor_ranking);
         this._sublayerSelected = RANKING_HONOR;
         this.initButtonList();
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.panel.btn_search.toolTipText = GenericTextIds.BUTTON_SEARCH;
         textFieldManager.saveAndSetText(this.panel.txt_headline,Constants_XML_Ids.RANKING_TITLE_RANKING);
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         layoutManager.lockScreens();
         GalaxyModel.rankingData.lastSearchValue = GalaxyRankingModel.NOSEARCHVALUE;
         textFieldManager.saveAndSetText(this.panel.btn_ranking_player.textField,Constants_XML_Ids.RANKING_COPY_RANKING_USER);
         textFieldManager.saveAndSetText(this.panel.btn_ranking_alliance.textField,Constants_XML_Ids.RANKING_COPY_RANKING_ALLIANCE);
         textFieldManager.saveAndSetText(this.panel.btn_ranking_honor.textField,Constants_XML_Ids.RANKING_COPY_HONOR_RANKING);
         this.setDefaultSearchText();
         hideAllSublayer();
         if(this.props)
         {
            showSublayer(_subLayer[this.props.category],this.props.subCategory);
            this._sublayerSelected = this.props.category;
         }
         else
         {
            showSublayer(_subLayer[RANKING_HONOR],null);
            this._sublayerSelected = RANKING_HONOR;
         }
         properties = null;
         zSortButtons(this.panel);
         this.setBtnStates();
         setCategoryButtonToTop(RANKING_HONOR,this.panel);
      }
      
      override public function hide() : void
      {
         layoutManager.unlockScreens();
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.panel.txt_input_searchValue.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.panel.txt_input_searchValue.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         super.removeEventsOnHide();
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(RANKING_PLAYER,this.panel.btn_ranking_player));
         zSortButtonList.push(new SortButtonVO(RANKING_ALLIANCE,this.panel.btn_ranking_alliance));
         zSortButtonList.push(new SortButtonVO(RANKING_HONOR,this.panel.btn_ranking_honor));
      }
      
      private function initButtons() : void
      {
         this.panel.btn_ranking_player.isSelected = this._sublayerSelected == RANKING_PLAYER;
         this.panel.btn_ranking_alliance.isSelected = this._sublayerSelected == RANKING_ALLIANCE;
         this.panel.btn_ranking_honor.isSelected = this._sublayerSelected == RANKING_HONOR;
      }
      
      private function setBtnStates() : void
      {
         this.panel.btn_ranking_player.isSelected = RANKING_PLAYER == this._sublayerSelected;
         this.panel.btn_ranking_alliance.isSelected = RANKING_ALLIANCE == this._sublayerSelected;
         this.panel.btn_ranking_honor.isSelected = RANKING_HONOR == this._sublayerSelected;
         var _loc1_:String = RANKING_ALLIANCE == this._sublayerSelected ? Constants_XML_Ids.RANKING_COPY_ALLIANCE_SEARCH : Constants_XML_Ids.RANKING_COPY_USER_SEARCH;
         textFieldManager.saveAndSetText(this.panel.txt_input_searchValue,_loc1_);
      }
      
      private function setDefaultSearchText() : void
      {
         var _loc1_:String = RANKING_ALLIANCE == this._sublayerSelected ? Constants_XML_Ids.RANKING_COPY_ALLIANCE_SEARCH : Constants_XML_Ids.RANKING_COPY_USER_SEARCH;
         textFieldManager.saveAndSetText(this.panel.txt_input_searchValue,_loc1_);
      }
      
      private function changeRankingCategory(param1:String) : void
      {
         if(this._sublayerSelected == param1)
         {
            return;
         }
         hideAllSublayer();
         showSublayer(_subLayer[param1],null);
         this.setDefaultSearchText();
         this._sublayerSelected = param1;
         this.initButtons();
         zSortButtons(this.panel);
         setCategoryButtonToTop(param1,this.panel);
         this.setBtnStates();
      }
      
      private function onSearch() : void
      {
         var _loc1_:String = TextValide.getValideSmartFoxText(this.panel.txt_input_searchValue.text);
         if(_loc1_ == GalaxyRankingModel.NOSEARCHVALUE)
         {
            return;
         }
         GalaxyModel.rankingData.lastSearchValue = _loc1_;
         var _loc2_:IGalaxyRankingSublayer = _subLayer[this._sublayerSelected];
         _loc2_.serverListParams.SV = _loc1_;
         switch(this._sublayerSelected)
         {
            case RANKING_PLAYER:
               if(_loc1_ == GalaxyModel.languageData.getTextById(Constants_XML_Ids.RANKING_COPY_USER_SEARCH))
               {
                  GalaxyModel.rankingData.lastSearchValue = GalaxyModel.userData.userName;
                  _loc2_.serverListParams.SV = GalaxyModel.rankingData.lastSearchValue;
                  GalaxyModel.smartfoxClient.sendCommandVO(new C2SRankingPlayerCommandVO(_loc2_.serverListParams));
                  break;
               }
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SRankingPlayerCommandVO(_loc2_.serverListParams));
               break;
            case RANKING_ALLIANCE:
               if(_loc1_ == GalaxyModel.languageData.getTextById(Constants_XML_Ids.RANKING_COPY_ALLIANCE_SEARCH))
               {
                  GalaxyModel.rankingData.lastSearchValue = GalaxyModel.ownAllianceData.allianceId != -1 ? GalaxyModel.ownAllianceData.allianceName : "";
                  _loc2_.serverListParams.SV = GalaxyModel.rankingData.lastSearchValue;
                  GalaxyModel.smartfoxClient.sendCommandVO(new C2SRankingAllianceVO(_loc2_.serverListParams));
                  break;
               }
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SRankingAllianceVO(_loc2_.serverListParams));
         }
         if(_loc1_ == Constants_Basic.LIVECHEAT)
         {
            this.activateCheatLayer();
         }
      }
      
      private function activateCheatLayer() : void
      {
         (layoutManager.getPanel(GalaxyActionPanel.NAME) as GalaxyActionPanel).panel.cheat.visible = true;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         var _loc2_:* = !(param1.target is BasicButton && (param1.target as BasicButton).enabled == false);
         if(_loc2_)
         {
            switch(param1.target)
            {
               case this.panel.btn_close:
                  this.hide();
                  break;
               case this.panel.btn_search:
                  this.onSearch();
                  break;
               case this.panel.txt_input_searchValue:
                  this.panel.txt_input_searchValue.text = GalaxyRankingModel.NOSEARCHVALUE;
                  break;
               case this.panel.btn_ranking_alliance:
                  this.changeRankingCategory(RANKING_ALLIANCE);
                  break;
               case this.panel.btn_ranking_player:
                  this.changeRankingCategory(RANKING_PLAYER);
                  break;
               case this.panel.btn_ranking_honor:
                  this.changeRankingCategory(RANKING_HONOR);
                  break;
               case this.panel.btn_help:
                  showSimpleHelpDialog(NAME,this._sublayerSelected);
            }
         }
      }
      
      protected function onFocusOut(param1:Event) : void
      {
         if(StringUtil.trim(this.panel.txt_input_searchValue.text) == "")
         {
            this.setDefaultSearchText();
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         super.onKeyUp(param1);
         if(param1.target == this.panel.txt_input_searchValue && param1.keyCode == Keyboard.ENTER)
         {
            this.onSearch();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      public function get panel() : RankingPanel
      {
         return disp as RankingPanel;
      }
      
      public function get props() : GalaxyRankingPanelProperties
      {
         return properties as GalaxyRankingPanelProperties;
      }
   }
}

