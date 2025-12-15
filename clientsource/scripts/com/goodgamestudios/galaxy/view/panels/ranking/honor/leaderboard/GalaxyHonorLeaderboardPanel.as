package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyRadioGroupComponent;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySublayerPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyHonorLeaderboardPanel extends GalaxyCategorySublayerPanel implements IGalaxyConflictingPanel
   {
      
      protected static const LEADERBOARDSUBLAYER:String = "GALAXYRANKINGPANEL_HONOR_LEADERBOARD";
      
      protected static const SUBLAYER_INDEX_ALLTIME:int = 0;
      
      protected static const SUBLAYER_INDEX_WEEK1:int = 1;
      
      protected static const SUBLAYER_INDEX_WEEK2:int = 2;
      
      protected static const SUBLAYER_INDEX_WEEK3:int = 3;
      
      protected static const SUBLAYER_INDEX_WEEK4:int = 4;
      
      public var sublayerSelected:String;
      
      private var subLayerRadioGroup:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      public function GalaxyHonorLeaderboardPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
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
      
      override protected function init() : void
      {
         super.init();
         _subLayer = new Dictionary();
         this.sublayerSelected = LEADERBOARDSUBLAYER + SUBLAYER_INDEX_ALLTIME.toString();
         this.subLayerRadioGroup.addRadio(this.panel.radiobtn_AllTime);
         this.subLayerRadioGroup.addRadio(this.panel.radiobtn_week1);
         this.subLayerRadioGroup.addRadio(this.panel.radiobtn_week2);
         this.subLayerRadioGroup.addRadio(this.panel.radiobtn_week3);
         this.subLayerRadioGroup.addRadio(this.panel.radiobtn_week4);
         this.subLayerRadioGroup.selectedIndex = 0;
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         this.subLayerRadioGroup.selectionChangedSignal.add(this.onSubLayerChanged);
         GalaxyModel.honorLeaderboardData.passedCycleAmountChanged.add(this.cycleAmountChanged);
      }
      
      private function cycleAmountChanged() : void
      {
         this.updateRadioButtonState();
         _currentSublayer.updateContent();
      }
      
      private function onSubLayerChanged(param1:int) : void
      {
         this.hideAllSubLayers();
         this.showSubLayer(LEADERBOARDSUBLAYER + param1.toString());
      }
      
      override public function show() : void
      {
         super.show();
         this.hideAllSubLayers();
         this.showSubLayer(LEADERBOARDSUBLAYER + SUBLAYER_INDEX_ALLTIME.toString());
         this.subLayerRadioGroup.selectedIndex = 0;
         textFieldManager.saveAndSetText(this.panel.radiobtn_AllTime.txt_label,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_ALLTIME);
         textFieldManager.saveAndSetText(this.panel.radiobtn_week1.textField,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_LASTWEEK);
         textFieldManager.saveAndSetText(this.panel.radiobtn_week2.textField,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_WEEKAGO,["2"]);
         textFieldManager.saveAndSetText(this.panel.radiobtn_week3.textField,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_WEEKAGO,["3"]);
         textFieldManager.saveAndSetText(this.panel.radiobtn_week4.textField,Constants_XML_Ids.RANKING_COPY_HONOR_LEADERBOARD_WEEKAGO,["4"]);
         this.updateRadioButtonState();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.subLayerRadioGroup.selectionChangedSignal.remove(this.onSubLayerChanged);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         this.subLayerRadioGroup.selectionChangedSignal.remove(this.onSubLayerChanged);
         GalaxyModel.honorLeaderboardData.passedCycleAmountChanged.remove(this.updateRadioButtonState);
      }
      
      private function updateRadioButtonState() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.subLayerRadioGroup.buttons.length)
         {
            if(_loc1_ > GalaxyModel.honorLeaderboardData.passedCycleAmount)
            {
               this.subLayerRadioGroup.buttons[_loc1_].mouseEnabled = false;
               this.subLayerRadioGroup.buttons[_loc1_].mouseChildren = false;
               this.subLayerRadioGroup.buttons[_loc1_].alpha = 0.6;
            }
            else
            {
               this.subLayerRadioGroup.buttons[_loc1_].mouseEnabled = true;
               this.subLayerRadioGroup.buttons[_loc1_].alpha = 1;
            }
            _loc1_++;
         }
      }
      
      private function showSubLayer(param1:String, param2:Object = null) : void
      {
         _currentCategory = param1;
         _currentSublayer = _subLayer[_currentCategory];
         _currentSublayer.setParams(param2);
         _currentSublayer.show();
      }
      
      private function hideAllSubLayers() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in _subLayer)
         {
            _subLayer[_loc1_].hide();
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.btn_help:
               showSimpleHelpDialog(LEADERBOARDSUBLAYER);
         }
      }
      
      private function get panel() : MovieClip
      {
         return disp as MovieClip;
      }
   }
}

