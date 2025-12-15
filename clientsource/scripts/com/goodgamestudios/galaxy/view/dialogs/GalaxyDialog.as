package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.basic.view.dialogs.BasicDialog;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.components.IGalaxyViewComponent;
   import com.goodgamestudios.galaxy.view.dialogs.help.GalaxySimpleHelpDialog;
   import com.goodgamestudios.galaxy.view.dialogs.help.properties.GalaxySimpleHelpDialogProperties;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.container.DisplayObjectClipContainer;
   import com.goodgamestudios.rendering.container.IClipContainer;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyDialog extends BasicDialog implements IGalaxyViewComponent
   {
      
      public static const BACKGROUND_CLASS_NAME:String = "BG";
      
      private var _isLocked:Boolean = false;
      
      protected var isWaitingForServerMessage:Boolean = false;
      
      private var _backGroundWidth:Number = 0;
      
      private var _backGroundHeight:Number = 0;
      
      protected var backGroundContainer:IClipContainer;
      
      public function GalaxyDialog(param1:Sprite)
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
      
      public function addEventsOnInit() : void
      {
         this.layoutManager.layoutSignal.add(this.anChangeLayoutState);
      }
      
      public function addEventsOnShow() : void
      {
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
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
      
      protected function onBackgroundLoaded(param1:IGoodgameClip) : void
      {
         if(this._backGroundWidth > 0)
         {
            this.backGroundContainer.asDisplayObject().width = this._backGroundWidth;
         }
         if(this._backGroundHeight > 0)
         {
            this.backGroundContainer.asDisplayObject().height = this._backGroundHeight;
         }
         onResize(null);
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
      
      protected function setDialogPosition(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = 1;
         if(disp.stage.stageWidth < param1)
         {
            _loc3_ = disp.stage.stageWidth / param1;
         }
         if(disp.stage.stageHeight < param2 * _loc3_)
         {
            _loc3_ = disp.stage.stageHeight / param2;
         }
         disp.x = disp.stage.stageWidth * 0.5;
         disp.y = disp.stage.stageHeight * 0.5;
         disp.scaleX = disp.scaleY = _loc3_;
         disp.x = int(disp.x);
         disp.y = int(disp.y);
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         super.onMouseOver(param1);
         this.signalOnDialog();
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
            return;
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
      
      protected function signalOnDialog() : void
      {
         this.layoutManager.mouseOnDialogSignal.signal();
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
            return;
         }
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
      
      public function removeEventsOnDestroy() : void
      {
         this.layoutManager.layoutSignal.remove(this.anChangeLayoutState);
      }
      
      public function removeEventsOnHide() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function anChangeLayoutState(param1:int) : void
      {
      }
      
      public function lockDialog() : void
      {
         this._isLocked = true;
      }
      
      public function unLockDialog() : void
      {
         this._isLocked = false;
      }
      
      protected function get isLocked() : Boolean
      {
         return this._isLocked;
      }
      
      override protected function get basicDialogHandler() : BasicDialogHandler
      {
         return GalaxyDialogHandler.getInstance();
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      public function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

