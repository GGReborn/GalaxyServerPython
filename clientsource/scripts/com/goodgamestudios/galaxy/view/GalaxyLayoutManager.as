package com.goodgamestudios.galaxy.view
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.view.BasicBackgroundComponent;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.basic.view.FlashUIComponent;
   import com.goodgamestudios.basic.view.panels.BasicPanel;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.observer.GalaxyViewComponentObserverManager;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyActionPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.galaxy.view.panels.deco.GalaxyDecoShopPanel;
   import com.goodgamestudios.galaxy.view.screens.GalaxyIsoScreen;
   import com.goodgamestudios.galaxy.view.screens.GalaxyOuterSpaceSectorScreen;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialLayoutElementsManager;
   import com.goodgamestudios.galaxy.world.GalaxyIsoMouse;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.StageDisplayState;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class GalaxyLayoutManager extends BasicLayoutManager
   {
      
      public static var stateDict:Dictionary = new Dictionary();
      
      public static const ZOOM_IN:String = "zoomin";
      
      public static const ZOOM_OUT:String = "zoomout";
      
      public var dragLayer:Sprite;
      
      public var tooltipManager:GalaxyToolTipManager;
      
      private var ingameUIComponentLayer:Sprite;
      
      public var ingameUIComponentManager:GalaxyIngameUIComponentManager;
      
      private var notificationLayer:Sprite;
      
      public var notificationManager:GalaxyNotificationManager;
      
      public var layoutSignal:IntSignal = new IntSignal();
      
      public var toggleFullScreenSignal:StringSignal = new StringSignal();
      
      public var mouseOnDialogSignal:NoneValueSignal = new NoneValueSignal();
      
      public var mouseOnPanelSignal:NoneValueSignal = new NoneValueSignal();
      
      public var showBuildingInfo:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public var viewComponentObserverManager:GalaxyViewComponentObserverManager;
      
      public var tutorialLayoutElementsManager:GalaxyTutorialLayoutElementsManager;
      
      public var zoomSignal:StringSignal = new StringSignal();
      
      private var _oldState:int;
      
      private var _screensLocked:Boolean;
      
      public var uiComponentCreator:GalaxyUIComponentCreator;
      
      private var panelmanager:GalaxyPanelManager;
      
      public function GalaxyLayoutManager()
      {
         super();
         this.checkSingletonViolation();
         this.uiComponentCreator = new GalaxyUIComponentCreator();
      }
      
      public static function getInstance() : GalaxyLayoutManager
      {
         if(!layoutManager)
         {
            layoutManager = new GalaxyLayoutManager();
         }
         return layoutManager as GalaxyLayoutManager;
      }
      
      private function checkSingletonViolation() : void
      {
         if(layoutManager)
         {
            throw new Error("Calling constructor not allowed! Use getInstance instead.");
         }
      }
      
      public function get screensLocked() : Boolean
      {
         return this._screensLocked;
      }
      
      override public function initialize(param1:BasicBackgroundComponent) : void
      {
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_INIT_LAYOUT_STATES);
         super.initialize(param1);
         (param1 as GalaxyBackgroundComponent).createDisp();
         this.dragLayer = new Sprite();
         this.dragLayer.mouseEnabled = false;
         this.dragLayer.mouseChildren = false;
         this.tooltipManager = new GalaxyToolTipManager(tooltipLayer);
         this.ingameUIComponentLayer = new Sprite();
         this.ingameUIComponentManager = new GalaxyIngameUIComponentManager(this.ingameUIComponentLayer);
         this.notificationLayer = new Sprite();
         this.notificationManager = new GalaxyNotificationManager(this.notificationLayer);
         layoutManager.addChild(backgroundLayer);
         layoutManager.addChild(screenLayer);
         layoutManager.addChild(panelLayer);
         this.panelmanager = new GalaxyPanelManager(panelLayer);
         layoutManager.addChild(this.ingameUIComponentLayer);
         layoutManager.addChild(dialogLayer);
         layoutManager.addChild(tutorialLayer);
         layoutManager.addChild(tooltipLayer);
         layoutManager.addChild(this.dragLayer);
         layoutManager.addChild(adminLayer);
         layoutManager.addChild(this.notificationLayer);
         layoutManager.addChild(mouseLayer);
         this.viewComponentObserverManager = new GalaxyViewComponentObserverManager();
      }
      
      public function initTutorialLayer() : void
      {
         if(this.tutorialLayoutElementsManager)
         {
            this.tutorialLayoutElementsManager.destroy();
         }
         this.tutorialLayoutElementsManager = new GalaxyTutorialLayoutElementsManager(tutorialLayer);
      }
      
      override public function checkWaitingAnimState(param1:String) : void
      {
         var _loc2_:GalaxyDialog = null;
         var _loc3_:GalaxyPanel = null;
         for each(_loc2_ in dialogs)
         {
            _loc2_.checkWaitingAnimState(param1);
         }
         for each(_loc3_ in panels)
         {
            _loc3_.checkWaitingAnimState(param1);
         }
      }
      
      override public function set state(param1:int) : void
      {
         _currentState = param1;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_EXECUTE_LAYOUT_STATES,[param1]);
         this._oldState = _currentState;
         this.layoutSignal.signal(param1);
      }
      
      override protected function createFlashComponent(param1:String) : FlashUIComponent
      {
         return this.uiComponentCreator.createFlashComponent(param1);
      }
      
      override public function toggleFullscreen() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         if(this.isFullscreen)
         {
            stage.displayState = StageDisplayState.NORMAL;
         }
         else
         {
            try
            {
               stage.displayState = StageDisplayState.FULL_SCREEN;
            }
            catch(error:Error)
            {
               showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WATCHOUT,GenericTextIds.ERROR_FULLSCREEN_ERROR_COPY));
            }
         }
         this.toggleFullScreenSignal.signal(stage.displayState);
      }
      
      public function get isFullscreen() : Boolean
      {
         return stage.displayState == StageDisplayState.FULL_SCREEN;
      }
      
      override public function revertFullscreen() : void
      {
         super.revertFullscreen();
         this.toggleFullScreenSignal.signal(stage.displayState);
      }
      
      public function switchBuildModeInUserStation(param1:Boolean) : void
      {
         if(param1)
         {
            this.state = Constants_LayoutStates.STATE_USER_STATION_BUILD_MODE;
         }
         else
         {
            this.state = Constants_LayoutStates.STATE_USER_STATION;
         }
      }
      
      public function get isMyStationViewMode() : Boolean
      {
         return currentState == Constants_LayoutStates.STATE_USER_STATION;
      }
      
      public function get isMyStationBuildMode() : Boolean
      {
         return currentState == Constants_LayoutStates.STATE_USER_STATION_BUILD_MODE;
      }
      
      override public function clearAllLayoutContent() : void
      {
         GoodgameTextFieldManager.getInstance().unregisterAllTextFields();
         GalaxyDialogHandler.getInstance().destroy();
         this.ingameUIComponentManager.removeAllIngameUIComponents();
         this.viewComponentObserverManager.notify(GalaxyViewComponentObserverManager.NOTIFY_DESTROY);
         this.viewComponentObserverManager = new GalaxyViewComponentObserverManager();
         clearAllDialogs();
         clearAllPanels();
         clearAllScreens();
         this.clearToolTipLayer();
         if(this.tutorialLayoutElementsManager)
         {
            this.tutorialLayoutElementsManager.destroy();
         }
         this.notificationManager.dispose();
         this.panelmanager.init();
      }
      
      private function clearToolTipLayer() : void
      {
         this.tooltipManager.destroy();
         MovieClipHelper.clearMovieClip(tooltipLayer);
         this.tooltipManager = new GalaxyToolTipManager(tooltipLayer);
      }
      
      override public function showPanel(param1:String, param2:BasicProperties = null) : void
      {
         this.tooltipManager.hide();
         super.showPanel(param1,param2);
         var _loc3_:BasicPanel = getPanel(param1);
         if(_loc3_ is IGalaxyConflictingPanel)
         {
            this.hideConflictingPanels(_loc3_);
         }
         if(Boolean(this.isoScreen) && Boolean(this.isoScreen.isoWorld))
         {
            (this.isoScreen.isoWorld.mouse as GalaxyIsoMouse).resetMouseInteractions();
         }
         this.panelmanager.addPanelWithDynamicPositionInTopHud(_loc3_);
         if(panelLayer.numChildren > 2)
         {
            this.panelmanager.sortPanels(panels);
         }
      }
      
      override public function hidePanel(param1:String) : void
      {
         this.panelmanager.removePanelWithDynamicPositionInTopHud(getPanel(param1));
         super.hidePanel(param1);
      }
      
      public function hideAllConflictedPanels() : void
      {
         var _loc1_:BasicPanel = null;
         for each(_loc1_ in panels)
         {
            if(_loc1_ is IGalaxyConflictingPanel)
            {
               if(_loc1_.isVisible())
               {
                  _loc1_.hide();
               }
            }
         }
      }
      
      public function initPanel(param1:String, param2:BasicProperties = null) : void
      {
         var _loc3_:BasicPanel = null;
         if(!panels[param1])
         {
            _loc3_ = this.createFlashComponent(param1) as BasicPanel;
            _loc3_.disp.visible = false;
            panels[param1] = _loc3_;
            _loc3_.setProperties(param2);
            panelLayer.addChild(_loc3_.disp);
         }
      }
      
      public function initPanelAtLayer(param1:String, param2:Sprite, param3:BasicProperties = null) : void
      {
         var _loc4_:BasicPanel = null;
         if(!panels[param1])
         {
            _loc4_ = this.createFlashComponent(param1) as BasicPanel;
            _loc4_.disp.visible = false;
            panels[param1] = _loc4_;
            _loc4_.setProperties(param3);
            param2.addChild(_loc4_.disp);
         }
      }
      
      private function hideConflictingPanels(param1:BasicPanel) : void
      {
         var _loc2_:BasicPanel = null;
         for each(_loc2_ in panels)
         {
            if(_loc2_ is IGalaxyConflictingPanel && param1 != _loc2_ && _loc2_.isVisible())
            {
               _loc2_.hide();
            }
         }
      }
      
      public function get isConflictedPanelVisibleAndBlocksRingMenu() : Boolean
      {
         var _loc2_:BasicPanel = null;
         var _loc1_:Boolean = false;
         for each(_loc2_ in panels)
         {
            if(_loc2_ is IGalaxyConflictingPanel && _loc2_.isVisible() && (_loc2_ as IGalaxyConflictingPanel).blockRingMenu)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      override public function showDialog(param1:String, param2:BasicProperties = null, param3:Sprite = null) : void
      {
         this.tooltipManager.hide();
         if(Boolean(this.isoScreen) && Boolean(this.isoScreen.isoWorld))
         {
            (this.isoScreen.isoWorld.mouse as GalaxyIsoMouse).resetMouseInteractions();
         }
         super.showDialog(param1,param2,param3);
      }
      
      public function lockScreens() : void
      {
         var _loc1_:DisplayObjectContainer = null;
         this._screensLocked = true;
         this.ingameUIComponentManager.hideAllIngameUIComponents();
         var _loc2_:int = 0;
         while(_loc2_ < screenLayer.numChildren)
         {
            _loc1_ = screenLayer.getChildAt(_loc2_) as DisplayObjectContainer;
            _loc1_.mouseEnabled = _loc1_.mouseChildren = false;
            _loc2_++;
         }
         if(this.userStation)
         {
            if(Boolean(this.isoScreen) && Boolean(this.isoScreen.isoWorld))
            {
               if(this.isoScreen.isoWorld.worldState == GalaxyIsoWorld.WORLDSTATE_DECOMODE)
               {
                  this.isoScreen.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_RUN);
                  this.showPanel(GalaxyActionPanel.NAME);
                  this.hidePanel(GalaxyDecoShopPanel.NAME);
               }
            }
         }
      }
      
      public function unlockScreens() : void
      {
         var _loc1_:DisplayObjectContainer = null;
         this._screensLocked = false;
         var _loc2_:int = 0;
         while(_loc2_ < screenLayer.numChildren)
         {
            _loc1_ = screenLayer.getChildAt(_loc2_) as DisplayObjectContainer;
            _loc1_.mouseEnabled = _loc1_.mouseChildren = true;
            _loc2_++;
         }
      }
      
      override public function get scaleFactor() : Number
      {
         if(!backgroundLayer || !backgroundLayer.stage)
         {
            return 1;
         }
         var _loc1_:Sprite = backgroundLayer.getChildAt(0) as Sprite;
         var _loc2_:Rectangle = _loc1_.getBounds(null);
         var _loc3_:Number = backgroundLayer.stage.stageWidth / _loc2_.width;
         if(_loc2_.height * _loc3_ > backgroundLayer.stage.stageHeight)
         {
            _loc3_ = backgroundLayer.stage.stageHeight / _loc2_.height;
         }
         return _loc3_;
      }
      
      public function showMiner() : void
      {
      }
      
      public function get isIngame() : Boolean
      {
         return currentState >= Constants_LayoutStates.STATE_TUTORIAL_START;
      }
      
      public function get userStation() : Boolean
      {
         return currentState == Constants_LayoutStates.STATE_USER_STATION || currentState == Constants_LayoutStates.STATE_USER_STATION_BUILD_MODE;
      }
      
      public function toogleIsoAndOuterSpace() : void
      {
         if(this.isoScreen.isVisible())
         {
            this.state = Constants_LayoutStates.STATE_OUTERSPACESECTOR;
            GalaxyWorldObjectVOSweeper.getInstance().destroyStoredObjects();
         }
         else
         {
            CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[GalaxyModel.userData.stationList.lastViewedOwnStationId]);
         }
      }
      
      public function get isoScreen() : GalaxyIsoScreen
      {
         return screens[GalaxyIsoScreen.NAME] as GalaxyIsoScreen;
      }
      
      public function get outerSpaceSectorScreen() : GalaxyOuterSpaceSectorScreen
      {
         return screens[GalaxyOuterSpaceSectorScreen.NAME] as GalaxyOuterSpaceSectorScreen;
      }
      
      public function get backgroundComponent() : GalaxyBackgroundComponent
      {
         return _backgroundComponent as GalaxyBackgroundComponent;
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      public function get oldState() : int
      {
         return this._oldState;
      }
   }
}

