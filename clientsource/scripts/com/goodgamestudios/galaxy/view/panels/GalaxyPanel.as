package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.basic.view.panels.BasicPanel;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.components.IGalaxyViewComponent;
   import com.goodgamestudios.galaxy.view.dialogs.help.GalaxySimpleHelpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.help.properties.GalaxySimpleHelpDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.container.DisplayObjectClipContainer;
   import com.goodgamestudios.rendering.container.IClipContainer;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyPanel extends BasicPanel implements IGalaxyViewComponent
   {
      
      protected static const PANEL_INDEX_BLEND:int = 9;
      
      protected static const PANEL_INDEX_ACTION:int = 10;
      
      protected static const PANEL_INDEX_BUILDLIST:int = 11;
      
      protected static const PANEL_INDEX_QUEST:int = 11;
      
      protected static const PANEL_INDEX_RESOURCE:int = 15;
      
      protected static const PANEL_INDEX_PANELWITHDYNAMICPOSITIONINTOPHUD:int = 16;
      
      protected static const PANEL_INDEX_ONLINETIMEREWARDBUTTON:int = 16;
      
      protected static const PANEL_INDEX_USERSTATE:int = 17;
      
      protected static const PANEL_INDEX_PREMIUM:int = 26;
      
      protected static const PANEL_INDEX_ENEMYSTATE:int = 18;
      
      protected static const PANEL_INDEX_UNIT_SHOP:int = 19;
      
      protected static const PANEL_INDEX_INBOX:int = 20;
      
      protected static const PANEL_INDEX_UNIT_STORAGE:int = 34;
      
      protected static const PANEL_INDEX_DECO:int = 20;
      
      protected static const PANEL_INDEX_SCOUT:int = 21;
      
      protected static const PANEL_INDEX_BATTLE:int = 22;
      
      protected static const PANEL_INDEX_PREMIUM_SHOP:int = 23;
      
      protected static const PANEL_INDEX_GLOBAL_INVENTORY:int = 24;
      
      protected static const PANEL_INDEX_DAILY_QUEST:int = 25;
      
      protected static const PANEL_INDEX_BATTLERESOURCEREWARD:int = 26;
      
      protected static const PANEL_INDEX_BOOSTER:int = 27;
      
      protected static const PANEL_INDEX_CHAT:int = 24;
      
      protected static const PANEL_INDEX_OPTION:int = 30;
      
      protected static const PANEL_INDEX_RESEARCH:int = 31;
      
      protected static const PANEL_INDEX_INGAMEHELP:int = 32;
      
      protected static const PANEL_INDEX_RANKING:int = 33;
      
      protected static const PANEL_INDEX_ALLIANCE_INFO:int = 34;
      
      protected static const PANEL_INDEX_EXTERNAL_ALLIANCE_INFO:int = 35;
      
      protected static const PANEL_INDEX_OUTERSPACEMAP:int = 36;
      
      protected static const PANEL_INDEX_MANAGEMENT:int = 52;
      
      protected static const PANEL_INDEX_SPACEPORT:int = 53;
      
      protected static const PANEL_INDEX_TUTORIAL_STEP_START:int = 62;
      
      protected static const PANEL_INDEX_TUTORIAL_AID:int = 64;
      
      protected static const PANEL_INDEX_TUTORIAL_SIMPLE_HELP:int = 64;
      
      protected static const PANEL_INDEX_LOGIN:int = 80;
      
      public static const BACKGROUND_CLASS_NAME:String = "BG";
      
      public var index:int;
      
      protected var isWaitingForServerMessage:Boolean = false;
      
      private var _backGroundWidth:Number = 0;
      
      private var _backGroundHeight:Number = 0;
      
      private var backGroundContainer:IClipContainer;
      
      protected var zSortButtonList:Vector.<SortButtonVO>;
      
      public function GalaxyPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.addEventsOnInit();
      }
      
      override public function show() : void
      {
         super.show();
         this.addEventsOnShow();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.removeEventsOnDestroy();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeEventsOnHide();
      }
      
      public function addEventsOnInit() : void
      {
         this.layoutManager.layoutSignal.add(this.onChangeLayoutState);
      }
      
      public function addEventsOnShow() : void
      {
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      public function removeEventsOnDestroy() : void
      {
         this.layoutManager.layoutSignal.remove(this.onChangeLayoutState);
      }
      
      public function removeEventsOnHide() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function loadBackGround(param1:String) : void
      {
         var _loc5_:GoodgameDisplayObjectClipExternal = null;
         var _loc2_:String = param1 + BACKGROUND_CLASS_NAME;
         var _loc3_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(_loc2_);
         this.backGroundContainer = new DisplayObjectClipContainer();
         var _loc4_:emptyMC = this.backGroundHolder;
         if(_loc4_)
         {
            _loc4_.clear();
            _loc4_.addChild(this.backGroundContainer.asDisplayObject());
            _loc5_ = new GoodgameDisplayObjectClipExternal(_loc2_,_loc3_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
            if(_loc5_.isLoaded)
            {
               this.onBackgroundLoaded(_loc5_);
            }
            else
            {
               _loc5_.clipLoaded.addOnce(this.onBackgroundLoaded);
            }
            this.backGroundContainer.addItem(_loc5_);
         }
      }
      
      private function onBackgroundLoaded(param1:IGoodgameClip) : void
      {
         if(this._backGroundWidth > 0)
         {
            this.backGroundContainer.asDisplayObject().width = this._backGroundWidth;
         }
         if(this._backGroundHeight > 0)
         {
            this.backGroundContainer.asDisplayObject().height = this._backGroundHeight;
         }
         updatePosition();
      }
      
      protected function get backGroundHolder() : emptyMC
      {
         return (disp as DisplayObjectContainer).getChildByName("bg") as emptyMC;
      }
      
      protected function set backGroundWidth(param1:Number) : void
      {
         this._backGroundWidth = param1;
      }
      
      protected function set backGroundHeight(param1:Number) : void
      {
         this._backGroundHeight = param1;
      }
      
      protected function getButtonFromReferenceList(param1:String) : BasicButton
      {
         var _loc2_:BasicButton = null;
         var _loc3_:SortButtonVO = null;
         for each(_loc3_ in this.zSortButtonList)
         {
            if(_loc3_.category == param1)
            {
               _loc2_ = _loc3_.button;
            }
         }
         return _loc2_;
      }
      
      protected function zSortButtons(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SortButtonVO = null;
         if(this.zSortButtonList.length > 0 && param1 && param1 is MovieClip)
         {
            _loc2_ = int(this.zSortButtonList.length - 1);
            while(_loc2_ > 0)
            {
               _loc3_ = this.zSortButtonList[_loc2_];
               param1.setChildIndex(_loc3_.button,param1.numChildren - 1);
               _loc2_--;
            }
         }
      }
      
      protected function setCategoryButtonToTop(param1:String, param2:MovieClip) : void
      {
         var _loc3_:BasicButton = null;
         if(Boolean(this.getButtonFromReferenceList(param1)) && Boolean(param2))
         {
            _loc3_ = this.getButtonFromReferenceList(param1);
            param2.setChildIndex(_loc3_,param2.numChildren - 1);
         }
      }
      
      protected function onChangeLayoutState(param1:int) : void
      {
      }
      
      protected function initTextFields() : void
      {
      }
      
      override public function updateAllTextFields(param1:DisplayObjectContainer = null) : void
      {
         var _loc3_:TextField = null;
         var _loc2_:DisplayObjectContainer = param1 ? param1 : disp as DisplayObjectContainer;
         for each(_loc3_ in findTextFields(_loc2_))
         {
            updateTextField(_loc3_);
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         super.onMouseOver(param1);
         this.signalOnPanel();
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
         }
      }
      
      protected function signalOnPanel() : void
      {
         if(!this.layoutManager.screensLocked)
         {
            this.layoutManager.mouseOnPanelSignal.signal();
         }
      }
      
      protected function showSimpleHelpDialog(param1:String, param2:String = null) : void
      {
         var _loc3_:String = param1;
         if(param2)
         {
            _loc3_ += "_" + param2;
         }
         this.layoutManager.showDialog(GalaxySimpleHelpDialog.NAME,new GalaxySimpleHelpDialogProperties(_loc3_));
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         super.onMouseOut(param1);
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.hide();
            }
         }
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

