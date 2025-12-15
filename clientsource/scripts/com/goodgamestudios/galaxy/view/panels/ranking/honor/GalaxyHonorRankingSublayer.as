package com.goodgamestudios.galaxy.view.panels.ranking.honor
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyRadioGroupComponent;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.alliance.GalaxyHonorAllianceRankingSublayer;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.player.GalaxyHonorPlayerRankingSublayer;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyHonorRankingSublayer extends GalaxyCategorySubLayer
   {
      
      public static const RANKING_HONOR_PLAYER:String = "player";
      
      public static const RANKING_HONOR_ALLIANCE:String = "alliance";
      
      private var _sublayerSelected:String;
      
      protected var _subLayer:Dictionary;
      
      protected var _currentCategory:String;
      
      protected var _currentSublayer:GalaxyCategorySubLayer;
      
      private var subLayerRadioGroup:GalaxyRadioGroupComponent = new GalaxyRadioGroupComponent();
      
      public function GalaxyHonorRankingSublayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this._subLayer = new Dictionary();
         this._subLayer[RANKING_HONOR_PLAYER] = new GalaxyHonorPlayerRankingSublayer(this.layer.honorPlayerRankingListLayer);
         this._subLayer[RANKING_HONOR_ALLIANCE] = new GalaxyHonorAllianceRankingSublayer(this.layer.honorAllianceRankingListLayer);
         this._sublayerSelected = RANKING_HONOR_PLAYER;
         this.subLayerRadioGroup.addRadio(this.layer.radiobtn_player);
         this.subLayerRadioGroup.addRadio(this.layer.radiobtn_alliance);
         this.layer.icon_rank.toolTipText = Constants_XML_Ids.TERMS_HONOR_RANKING;
         this.layer.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.layer.countdown_bg.toolTipText = Constants_XML_Ids.TERMS_HONOR_RANKING_COUNTDOWN;
         this.layer.txt_HonorCycleTimeLeft.mouseEnabled = false;
         WodPicHelper.addWodPicWithClassName("Npc_7_Preview",this.layer.header.charHolderBurt,0,0,1.5,true);
         WodPicHelper.addWodPicWithClassName("Npc_8_Preview",this.layer.header.charHolderDolph,0,0,1,true);
         this.layer.header.charHolderDolph.scaleX *= -1;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         this.subLayerRadioGroup.selectionChangedSignal.add(this.onSubLayerChanged);
         GalaxyModel.honorTimeData.honorRestTimeSignal.add(this.onCycleHonorTimeChanged);
      }
      
      private function onCycleHonorTimeChanged(param1:Number) : void
      {
         this.textFieldManager.setText(this.layer.txt_HonorCycleTimeLeft,TimeStringHelper.getHoureMinuteSecondTimeString(param1 * Constants_Time.MILLISEC2SEC));
      }
      
      private function onSubLayerChanged(param1:int) : void
      {
         this.hideAllSubLayers();
         if(param1 == 0)
         {
            this.showSubLayer(RANKING_HONOR_PLAYER);
         }
         else
         {
            this.showSubLayer(RANKING_HONOR_ALLIANCE);
         }
      }
      
      override public function show() : void
      {
         super.show();
         this.hideAllSubLayers();
         if(this.subCategory)
         {
            this.showSubLayer(this.subCategory);
            if(this.subCategory == RANKING_HONOR_PLAYER)
            {
               this.subLayerRadioGroup.selectedIndex = 0;
            }
            else
            {
               this.subLayerRadioGroup.selectedIndex = 1;
            }
         }
         else
         {
            this.showSubLayer(RANKING_HONOR_PLAYER);
            this.subLayerRadioGroup.selectedIndex = 0;
         }
         textfieldManager.saveAndSetText(this.layer.radiobtn_player.txt_label,Constants_XML_Ids.RANKING_TITLE_HONOR_USER);
         textfieldManager.saveAndSetText(this.layer.radiobtn_alliance.textField,Constants_XML_Ids.RANKING_TITLE_HONOR_ALLIANCE);
      }
      
      private function showSubLayer(param1:String, param2:Object = null) : void
      {
         this._currentCategory = param1;
         this._currentSublayer = this._subLayer[this._currentCategory];
         this._currentSublayer.setParams(param2);
         this._currentSublayer.show();
      }
      
      private function hideAllSubLayers() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._subLayer)
         {
            this._subLayer[_loc1_].hide();
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
      }
      
      private function get subCategory() : String
      {
         return _params as String;
      }
      
      public function get layer() : HonorRankingListLayer
      {
         return disp as HonorRankingListLayer;
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         this.subLayerRadioGroup.selectionChangedSignal.remove(this.onSubLayerChanged);
         GalaxyModel.honorTimeData.honorRestTimeSignal.remove(this.onCycleHonorTimeChanged);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.subLayerRadioGroup.selectionChangedSignal.remove(this.onSubLayerChanged);
      }
      
      public function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

