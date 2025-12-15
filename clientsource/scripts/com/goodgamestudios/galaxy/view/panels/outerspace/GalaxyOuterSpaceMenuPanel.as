package com.goodgamestudios.galaxy.view.panels.outerspace
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySublayerPanel;
   import com.goodgamestudios.galaxy.view.panels.outerspace.layers.AbstractGalaxyOuterSpaceLayer;
   import com.goodgamestudios.galaxy.view.panels.outerspace.layers.GalaxyOuterSpaceEnemyListLayer;
   import com.goodgamestudios.galaxy.view.panels.outerspace.layers.GalaxyOuterSpaceGalaxyMapLayer;
   import com.goodgamestudios.galaxy.view.panels.outerspace.layers.GalaxyOuterSpaceStationSelectLayer;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Quintic;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyOuterSpaceMenuPanel extends GalaxyCategorySublayerPanel
   {
      
      public static const NAME:String = "GalaxyOuterSpaceMenuPanel";
      
      private static const SLIDE_BUTTON_WIDTH:Number = 20;
      
      public static const OUTERSPACE_SECTOR_BASE_SELECT_LAYER:String = "SelectSearch";
      
      public static const OUTERSPACE_FILTER_ENEMY_LAYER:String = "EnemyList";
      
      public static const OUTERSPACE_GALAXY_MAP_LAYER:String = "GalaxyMap";
      
      private var isFolded:Boolean = true;
      
      private var sublayerSelected:String = "";
      
      private const ENEMY_LAYER_FILTER_RIVALS_WIDTH:int = 501;
      
      private const ENEMY_LAYER_DEFAULT_WIDTH:int = 422;
      
      private const ENEMY_LAYER_SELECTED_ID:int = 3;
      
      public function GalaxyOuterSpaceMenuPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_OUTERSPACEMAP;
      }
      
      override protected function init() : void
      {
         super.init();
         _subLayer = new Dictionary();
         _subLayer[OUTERSPACE_SECTOR_BASE_SELECT_LAYER] = new GalaxyOuterSpaceStationSelectLayer(this.panel.layer_stationselect);
         _subLayer[OUTERSPACE_FILTER_ENEMY_LAYER] = new GalaxyOuterSpaceEnemyListLayer(this.panel.layer_filter_enemy);
         _subLayer[OUTERSPACE_GALAXY_MAP_LAYER] = new GalaxyOuterSpaceGalaxyMapLayer(this.panel.layer_map);
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(OUTERSPACE_FILTER_ENEMY_LAYER,this.panel.btn_filter));
         zSortButtonList.push(new SortButtonVO(OUTERSPACE_GALAXY_MAP_LAYER,this.panel.btn_galaxymap));
         zSortButtonList.push(new SortButtonVO(OUTERSPACE_SECTOR_BASE_SELECT_LAYER,this.panel.btn_stationselect));
      }
      
      override public function show() : void
      {
         super.show();
         hideAllSublayer();
         this.sublayerSelected = OUTERSPACE_FILTER_ENEMY_LAYER;
         this.showSublayer(_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER],null);
         this.panel.x = -this.getPanelWidthFor(this.sublayerSelected) + SLIDE_BUTTON_WIDTH;
         this.setTooltips();
         this.foldOut();
      }
      
      private function setTooltips() : void
      {
         this.panel.btn_filter.toolTipText = Constants_XML_Ids.SECTORMAP_TT_SECTORMAP_LIST;
         this.panel.btn_galaxymap.toolTipText = Constants_XML_Ids.SECTORMAP_TT_GALAXYMAP;
         this.panel.btn_stationselect.toolTipText = Constants_XML_Ids.SECTORMAP_TT_SECTORMAP_SEARCH;
         this.setSlideToolTips(Constants_XML_Ids.SECTORMAP_TT_LIST_EXPAND);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         (_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER] as AbstractGalaxyOuterSpaceLayer).closeSignal.add(this.closeSignalListener);
         (_subLayer[OUTERSPACE_SECTOR_BASE_SELECT_LAYER] as AbstractGalaxyOuterSpaceLayer).closeSignal.add(this.closeSignalListener);
         (_subLayer[OUTERSPACE_GALAXY_MAP_LAYER] as AbstractGalaxyOuterSpaceLayer).closeSignal.add(this.closeSignalListener);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         (_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER] as AbstractGalaxyOuterSpaceLayer).closeSignal.remove(this.closeSignalListener);
         (_subLayer[OUTERSPACE_SECTOR_BASE_SELECT_LAYER] as AbstractGalaxyOuterSpaceLayer).closeSignal.remove(this.closeSignalListener);
         (_subLayer[OUTERSPACE_GALAXY_MAP_LAYER] as AbstractGalaxyOuterSpaceLayer).closeSignal.remove(this.closeSignalListener);
      }
      
      private function getPanelWidthFor(param1:String) : Number
      {
         var _loc2_:int = (_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER] as GalaxyOuterSpaceEnemyListLayer).selectedID;
         var _loc3_:int = -1;
         switch(param1)
         {
            case OUTERSPACE_FILTER_ENEMY_LAYER:
               if(_loc2_ == this.ENEMY_LAYER_SELECTED_ID)
               {
                  _loc3_ = this.ENEMY_LAYER_FILTER_RIVALS_WIDTH;
                  break;
               }
               _loc3_ = this.ENEMY_LAYER_DEFAULT_WIDTH;
               break;
            case OUTERSPACE_GALAXY_MAP_LAYER:
               _loc3_ = this.panel.layer_map.width;
               break;
            case OUTERSPACE_SECTOR_BASE_SELECT_LAYER:
               _loc3_ = this.panel.layer_stationselect.width;
         }
         return _loc3_;
      }
      
      private function resetPanel(param1:GTween) : void
      {
         hideAllSublayer();
         this.sublayerSelected = OUTERSPACE_FILTER_ENEMY_LAYER;
         this.showSublayer(_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER],null);
         this.panel.x = -this.getPanelWidthFor(this.sublayerSelected) + SLIDE_BUTTON_WIDTH;
         this.setSlideToolTips(Constants_XML_Ids.SECTORMAP_TT_LIST_EXPAND);
         this.isFolded = false;
      }
      
      private function closeSignalListener(param1:String) : void
      {
         if(!this.isFolded)
         {
            this.foldOut();
         }
         else
         {
            this.foldIn();
         }
      }
      
      private function foldOut() : void
      {
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         GTweener.removeTweens(this.panel);
         GTweener.to(this.panel,0.5,{"x":0},{"ease":Quintic.easeInOut});
         this.isFolded = true;
         this.setSlideToolTips(Constants_XML_Ids.SECTORMAP_TT_LIST_COLLAPSE);
      }
      
      private function foldIn() : void
      {
         GTweener.removeTweens(this.panel);
         GTweener.to(this.panel,0.5,{"x":-this.getPanelWidthFor(this.sublayerSelected) + SLIDE_BUTTON_WIDTH},{
            "ease":Quintic.easeInOut,
            "onComplete":this.resetPanel
         });
         this.isFolded = false;
         this.setSlideToolTips(Constants_XML_Ids.SECTORMAP_TT_LIST_EXPAND);
      }
      
      private function setSlideToolTips(param1:String) : void
      {
         (_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER] as AbstractGalaxyOuterSpaceLayer).slideToolTip = param1;
         (_subLayer[OUTERSPACE_SECTOR_BASE_SELECT_LAYER] as AbstractGalaxyOuterSpaceLayer).slideToolTip = param1;
         (_subLayer[OUTERSPACE_GALAXY_MAP_LAYER] as AbstractGalaxyOuterSpaceLayer).slideToolTip = param1;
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
            case this.panel.btn_stationselect:
               hideAllSublayer();
               this.sublayerSelected = OUTERSPACE_SECTOR_BASE_SELECT_LAYER;
               this.showSublayer(_subLayer[OUTERSPACE_SECTOR_BASE_SELECT_LAYER],null);
               break;
            case this.panel.btn_filter:
               hideAllSublayer();
               this.sublayerSelected = OUTERSPACE_FILTER_ENEMY_LAYER;
               this.showSublayer(_subLayer[OUTERSPACE_FILTER_ENEMY_LAYER],null);
               break;
            case this.panel.btn_galaxymap:
               hideAllSublayer();
               this.sublayerSelected = OUTERSPACE_GALAXY_MAP_LAYER;
               this.showSublayer(_subLayer[OUTERSPACE_GALAXY_MAP_LAYER],null);
               break;
            case this.panel.layer_map.btn_help:
            case this.panel.layer_filter_enemy.list_pve.btn_help:
            case this.panel.layer_filter_enemy.list_random.btn_help:
            case this.panel.layer_filter_enemy.list_rivals.btn_help:
            case this.panel.layer_stationselect.btn_help:
               showSimpleHelpDialog(NAME,this.sublayerSelected);
         }
      }
      
      override protected function showSublayer(param1:GalaxyCategorySubLayer, param2:Object) : void
      {
         setCategoryButtonToTop(this.sublayerSelected,this.panel);
         this.setButtons();
         super.showSublayer(param1,param2);
      }
      
      private function setButtons() : void
      {
         this.panel.btn_filter.isSelected = this.sublayerSelected == OUTERSPACE_FILTER_ENEMY_LAYER;
         this.panel.btn_galaxymap.isSelected = this.sublayerSelected == OUTERSPACE_GALAXY_MAP_LAYER;
         this.panel.btn_stationselect.isSelected = this.sublayerSelected == OUTERSPACE_SECTOR_BASE_SELECT_LAYER;
      }
      
      override public function updatePosition() : void
      {
         var _loc1_:Number = NaN;
         if(Boolean(disp) && Boolean(disp.stage))
         {
            _loc1_ = Math.min(disp.stage.stageHeight / 2,disp.stage.stageHeight - this.panel.height - 80);
            disp.y = _loc1_;
         }
      }
      
      protected function get panel() : OuterSpaceMenuPanel
      {
         return disp as OuterSpaceMenuPanel;
      }
   }
}

