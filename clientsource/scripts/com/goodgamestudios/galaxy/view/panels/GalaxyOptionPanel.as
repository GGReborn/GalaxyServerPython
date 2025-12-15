package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.GalaxyForumsGroupController;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyFeedbackDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyOptionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingamehelp.GalaxyIngameHelpDialog;
   import com.goodgamestudios.galaxy.world.GalaxyIsoCamera;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.misc.SupportUtil;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyOptionPanel extends GalaxySublayerPanel
   {
      
      public static const NAME:String = "GalaxyOptionPanel";
      
      private var toogleRefList:Dictionary;
      
      private const SUBLAYER_HELP_Y:int = -84;
      
      private const SUBLAYER_OPTIONS_Y:int = -136;
      
      public function GalaxyOptionPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_OPTION;
      }
      
      override protected function init() : void
      {
         super.init();
         this.optionPanel.sublayer_options.btn_music.toolTipText = GenericTextIds.COMMON_MUSIC;
         this.optionPanel.sublayer_options.btn_effects.toolTipText = Constants_XML_Ids.OPTIONS_TT_SOUNDFX;
         this.optionPanel.sublayer_options.btn_open.toolTipText = Constants_XML_Ids.TOPHUD_PANEL_TT_OPTIONS;
         this.optionPanel.sublayer_help.btn_forum.toolTipText = GenericTextIds.COMMON_FORUM;
         this.optionPanel.sublayer_help.btn_support.toolTipText = GenericTextIds.COMMON_SUPPORT;
         this.optionPanel.sublayer_help.btn_showHelp.toolTipText = Constants_XML_Ids.INGAMEHELP_TT_INGAMEHELP;
         this.optionPanel.sublayer_help.btn_open.toolTipText = GenericTextIds.COMMON_HELP;
         this.toogleRefList = new Dictionary(true);
         this.toogleRefList[this.optionPanel.sublayer_help] = [true,this.SUBLAYER_HELP_Y];
         this.toogleRefList[this.optionPanel.sublayer_options] = [true,this.SUBLAYER_OPTIONS_Y];
         this.onZoom(1);
      }
      
      override public function show() : void
      {
         super.show();
         this.onTutorialChange();
         this.setMusicButtons();
         this.setEffectsButtons();
         this.resetSublayers();
      }
      
      private function resetSublayers() : void
      {
         this.optionPanel.sublayer_help.y = this.SUBLAYER_HELP_Y;
         this.optionPanel.sublayer_help.btn_open.arrow.gotoAndStop(1);
         this.optionPanel.sublayer_options.y = this.SUBLAYER_OPTIONS_Y;
         this.optionPanel.sublayer_options.btn_open.arrow.gotoAndStop(1);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         this.optionPanel.addEventListener(MouseEvent.ROLL_OUT,onSublayerRollOut);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.optionPanel.removeEventListener(MouseEvent.ROLL_OUT,onSublayerRollOut);
         super.removeEventsOnDestroy();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         if(Boolean(layoutManager.isoScreen) && Boolean(layoutManager.isoScreen.isoWorld))
         {
            (layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).zoomChangedSignal.add(this.onZoom);
         }
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.tutorialFinishedSignal.add(this.onTutorialChange);
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         if(Boolean(layoutManager.isoScreen) && Boolean(layoutManager.isoScreen.isoWorld))
         {
            (layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).zoomChangedSignal.remove(this.onZoom);
         }
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.onTutorialChange);
         super.removeEventsOnHide();
      }
      
      private function onTutorialChange() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            this.optionPanel.btn_logout.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.optionPanel.btn_logout.enableButton = false;
            this.optionPanel.sublayer_options.btn_settings.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.optionPanel.sublayer_options.btn_settings.enableButton = false;
            this.optionPanel.btn_feedback.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.optionPanel.btn_feedback.enableButton = false;
            this.optionPanel.sublayer_options.btn_fullscreen.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.optionPanel.sublayer_options.btn_fullscreen.enableButton = false;
            this.optionPanel.sublayer_options.btn_zoom.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
            this.optionPanel.sublayer_options.btn_zoom.enableButton = false;
         }
         else
         {
            this.optionPanel.btn_logout.toolTipText = GenericTextIds.COMMON_LOGOUT;
            this.optionPanel.btn_logout.enableButton = !env.loginIsKeyBased;
            this.optionPanel.sublayer_options.btn_settings.toolTipText = GenericTextIds.COMMON_OPTIONS;
            this.optionPanel.sublayer_options.btn_settings.enableButton = true;
            this.optionPanel.btn_feedback.toolTipText = Constants_XML_Ids.FEEDBACK_TT_MAIN_FEEDBACK;
            this.optionPanel.btn_feedback.enableButton = true;
            this.optionPanel.sublayer_options.btn_fullscreen.enableButton = true;
            this.setFullScreenButton();
            this.optionPanel.sublayer_options.btn_zoom.enableButton = true;
            if(Boolean(layoutManager.isoScreen) && Boolean(layoutManager.isoScreen.isoWorld))
            {
               this.onZoom(layoutManager.isoScreen.isoWorld.camera.zoom);
            }
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(isLocked || param1.target is BasicButton && !param1.target.enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.optionPanel.btn_logout:
               CommandController.instance.executeCommand(BasicController.COMMAND_LOGOUT);
               break;
            case this.optionPanel.sublayer_help.btn_open:
               this.toggleFolding(this.optionPanel.sublayer_help);
               break;
            case this.optionPanel.sublayer_help.btn_forum:
               if(!GalaxyModel.tutorialData.active)
               {
                  GalaxyForumsGroupController.getInstance().goNews();
                  this.hideSublayer(this.optionPanel.sublayer_help);
               }
               break;
            case this.optionPanel.sublayer_help.btn_support:
               this.mailSupport();
               this.hideSublayer(this.optionPanel.sublayer_help);
               break;
            case this.optionPanel.sublayer_help.btn_showHelp:
               layoutManager.showDialog(GalaxyIngameHelpDialog.NAME);
               break;
            case this.optionPanel.sublayer_options.btn_open:
               this.toggleFolding(this.optionPanel.sublayer_options);
               break;
            case this.optionPanel.sublayer_options.btn_zoom:
               this.setZoomButton();
               this.hideSublayer(this.optionPanel.sublayer_options);
               break;
            case this.optionPanel.sublayer_options.btn_fullscreen:
               layoutManager.toggleFullscreen();
               this.setFullScreenButton();
               this.hideSublayer(this.optionPanel.sublayer_options);
               break;
            case this.optionPanel.sublayer_options.btn_settings:
               layoutManager.showDialog(GalaxyOptionDialog.NAME);
               this.hideSublayer(this.optionPanel.sublayer_options);
               break;
            case this.optionPanel.sublayer_options.btn_music:
               this.onToggleMusic();
               break;
            case this.optionPanel.sublayer_options.btn_effects:
               this.onToggleEffects();
               break;
            case this.optionPanel.btn_feedback:
               layoutManager.showDialog(GalaxyFeedbackDialog.NAME,null);
         }
      }
      
      override protected function onChangeLayoutState(param1:int) : void
      {
         switch(param1)
         {
            case Constants_LayoutStates.STATE_OUTERSPACESECTOR:
               BasicButton(this.optionPanel.sublayer_options.btn_zoom).enableButton = false;
               break;
            default:
               BasicButton(this.optionPanel.sublayer_options.btn_zoom).enableButton = !GalaxyModel.tutorialData.active;
               this.onZoom(layoutManager.isoScreen.isoWorld.camera.zoom);
         }
      }
      
      private function setZoomButton() : void
      {
         if(GalaxyModel.tutorialData.active || !layoutManager.isoScreen || !layoutManager.isoScreen.isoWorld || !layoutManager.isoScreen.isoWorld.camera)
         {
            return;
         }
         if((layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).isZoomFixed)
         {
            layoutManager.zoomSignal.signal(GalaxyLayoutManager.ZOOM_OUT);
         }
         else
         {
            layoutManager.zoomSignal.signal(GalaxyLayoutManager.ZOOM_IN);
         }
         this.onZoom(layoutManager.isoScreen.isoWorld.camera.zoom);
      }
      
      private function onZoom(param1:Number) : void
      {
         if((layoutManager.isoScreen.isoWorld.camera as GalaxyIsoCamera).isZoomFixed)
         {
            this.optionPanel.sublayer_options.btn_zoom.toolTipText = Constants_XML_Ids.TOPHUD_PANEL_TT_ZOOMOUT;
            this.optionPanel.sublayer_options.btn_zoom.icon_toggle.gotoAndStop(2);
         }
         else
         {
            this.optionPanel.sublayer_options.btn_zoom.toolTipText = Constants_XML_Ids.TOPHUD_PANEL_TT_ZOOMIN;
            this.optionPanel.sublayer_options.btn_zoom.icon_toggle.gotoAndStop(1);
         }
      }
      
      private function mailSupport() : void
      {
         SupportUtil.navigateToSupport(env.gameId,BasicModel.instanceProxy.selectedInstanceVO.instanceId,env.versionText,env.networkId,env.gameTitle,GalaxyModel.userData.userName,BasicModel.userData.playerID,BasicModel.userData.userID,GGSCountryController.instance.currentCountry.ggsLanguageCode,env.referrer);
      }
      
      private function toggleFolding(param1:MovieClip) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:MovieClip = null;
         for(_loc3_ in this.toogleRefList)
         {
            _loc4_ = _loc3_ as MovieClip;
            _loc2_ = this.toogleRefList[_loc4_];
            if(_loc4_ != param1)
            {
               this.hideSublayer(_loc4_);
               _loc2_[0] = !_loc2_[0];
            }
         }
         _loc2_ = this.toogleRefList[param1];
         if(param1.y < 0)
         {
            this.showSublayer(param1);
         }
         else
         {
            this.hideSublayer(param1);
         }
         _loc2_[0] = !_loc2_[0];
         layoutManager.tooltipManager.hide();
      }
      
      private function showSublayer(param1:MovieClip) : void
      {
         var _loc2_:Array = this.toogleRefList[param1];
         if(param1.y != 0)
         {
            param1.btn_open.arrow.gotoAndStop(2);
            param1.y = _loc2_[1];
            GTweener.removeTweens(param1);
            GTweener.to(param1,0.3,{"y":0});
         }
      }
      
      private function hideSublayer(param1:MovieClip) : void
      {
         var _loc2_:Array = this.toogleRefList[param1];
         if(param1.y != _loc2_[1])
         {
            param1.btn_open.arrow.gotoAndStop(1);
            param1.y = 0;
            GTweener.removeTweens(param1);
            GTweener.to(param1,0.3,{"y":_loc2_[1]});
         }
      }
      
      private function onToggleMusic() : void
      {
         controller.soundController.toggleMuteMusic();
         controller.saveSoundSettings();
         this.setMusicButtons();
      }
      
      private function onToggleEffects() : void
      {
         controller.soundController.toggleMuteEffects();
         controller.saveSoundSettings();
         this.setEffectsButtons();
      }
      
      private function setMusicButtons() : void
      {
         this.optionPanel.sublayer_options.btn_music.icon_toggle.gotoAndStop(controller.soundController.isMusicMuted ? 2 : 1);
      }
      
      private function setEffectsButtons() : void
      {
         this.optionPanel.sublayer_options.btn_effects.icon_toggle.gotoAndStop(controller.soundController.isEffectsMuted ? 2 : 1);
      }
      
      private function setFullScreenButton() : void
      {
         if(layoutManager.isFullscreen)
         {
            this.optionPanel.sublayer_options.btn_fullscreen.toolTipText = Constants_XML_Ids.TOPHUD_PANEL_TT_MINIMIZE;
            this.optionPanel.sublayer_options.btn_fullscreen.icon.gotoAndStop(2);
         }
         else
         {
            this.optionPanel.sublayer_options.btn_fullscreen.toolTipText = Constants_XML_Ids.TOPHUD_PANEL_TT_FULLSCREEN;
            this.optionPanel.sublayer_options.btn_fullscreen.icon.gotoAndStop(1);
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
            if(isVisible())
            {
               this.setFullScreenButton();
            }
         }
      }
      
      protected function get optionPanel() : OptionsPanel
      {
         return disp as OptionsPanel;
      }
   }
}

