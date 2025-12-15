package com.goodgamestudios.galaxy.view.components.quest
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.easing.Quadratic;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.geom.Point;
   
   public class GalaxyQuestStarterHistoryManager extends GalaxyFlashUIComponent
   {
      
      private const CLOSE_Y:int = 400;
      
      private const OPEN_Y:int = -1;
      
      private const SLIDING_TIME:Number = 0.3;
      
      private const DIALOG_ORIGIN_Y:Number = 27.5;
      
      private const DIALOG_OFFSET_X_LEFT:Number = 0;
      
      private const DIALOG_OFFSET_X_RIGHT:Number = 30;
      
      private const DIALOG_STEP_Y:Number = 90;
      
      private const DRAG_OFFSET:Point = new Point(17.45,27.55);
      
      private const DRAG_HEIGHT:Number = 380;
      
      private const dropShadow:DropShadowFilter = new DropShadowFilter(5,45,0,0.5,10,10);
      
      private var _tween:GTween;
      
      private var _dragTween:GTween;
      
      private var _dialogEntries:Vector.<GalaxyQuestDialogItem>;
      
      private var _dragOffset:Point;
      
      private var _isDragging:Boolean = false;
      
      public function GalaxyQuestStarterHistoryManager(param1:DisplayObject)
      {
         super(param1);
         this._dialogEntries = new Vector.<GalaxyQuestDialogItem>();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.component.container.addEventListener(MouseEvent.MOUSE_DOWN,this.startHolderDrag,false,0,true);
         this.component.container.addEventListener(MouseEvent.MOUSE_UP,this.stopHolderDrag,false,0,true);
         this.component.addEventListener(MouseEvent.MOUSE_OUT,this.stopHolderDrag,false,0,true);
         this.component.container.addEventListener(MouseEvent.MOUSE_MOVE,this.processHolderDrag,false,0,true);
         this.component.container.holder_dialogs.filters = [this.dropShadow];
      }
      
      protected function processHolderDrag(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         if(this._isDragging)
         {
            _loc2_ = param1.stageY - this._dragOffset.y;
            this._dragOffset = new Point(param1.stageX,param1.stageY);
            this.component.container.holder_dialogs.y += _loc2_;
         }
      }
      
      protected function stopHolderDrag(param1:MouseEvent) : void
      {
         this._isDragging = false;
         if(this.component.container.holder_dialogs.y > this.DRAG_OFFSET.y)
         {
            if(this._dragTween)
            {
               this._dragTween.end();
            }
            this._dragTween = new GTween(this.component.container.holder_dialogs,0.3,{
               "y":this.DRAG_OFFSET.y,
               "ease":Quadratic.easeOut
            });
         }
         if(this.component.container.holder_dialogs.y < this.DRAG_OFFSET.y && this.component.container.holder_dialogs.height < this.DRAG_HEIGHT)
         {
            if(this._dragTween)
            {
               this._dragTween.end();
            }
            this._dragTween = new GTween(this.component.container.holder_dialogs,0.3,{
               "y":this.DRAG_OFFSET.y,
               "ease":Quadratic.easeOut
            });
         }
      }
      
      protected function startHolderDrag(param1:MouseEvent) : void
      {
         this._isDragging = true;
         this._dragOffset = new Point(param1.stageX,param1.stageY);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         this.component.container.mouseHit.removeEventListener(MouseEvent.MOUSE_DOWN,this.startHolderDrag);
         this.component.container.mouseHit.removeEventListener(MouseEvent.MOUSE_UP,this.stopHolderDrag);
         this.component.container.mouseHit.removeEventListener(MouseEvent.MOUSE_OUT,this.stopHolderDrag);
         this.component.container.mouseHit.removeEventListener(MouseEvent.MOUSE_MOVE,this.processHolderDrag);
         this.component.container.holder_dialogs.filters = [];
      }
      
      override public function show() : void
      {
         super.show();
         this.component.container.btn_open.toolTipText = Constants_XML_Ids.QUESTMENU_TT_STARTER_SHOW;
         this.component.container.btn_close.toolTipText = Constants_XML_Ids.QUESTMENU_TT_STARTER_HIDE;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.component.container.btn_open:
               this.slideOpen();
               break;
            case this.component.container.btn_close:
               this.slideClose();
         }
      }
      
      public function slideOpen() : void
      {
         if(this._tween)
         {
            this._tween.end();
         }
         this._tween = new GTween(this.component.container,this.SLIDING_TIME,{"y":this.OPEN_Y});
      }
      
      public function slideClose() : void
      {
         if(this._tween)
         {
            this._tween.end();
         }
         this._tween = new GTween(this.component.container,this.SLIDING_TIME,{"y":this.CLOSE_Y});
      }
      
      public function set slideButtonVisible(param1:Boolean) : void
      {
         this.component.container.btn_close.enableButton = this.component.container.btn_open.enableButton = param1;
         this.component.container.btn_close.visible = this.component.container.btn_open.visible = param1;
      }
      
      public function resetEntries() : void
      {
         while(this.component.container.holder_dialogs.numChildren > 0)
         {
            this.component.container.holder_dialogs.removeChildAt(0);
         }
         this._dialogEntries = new Vector.<GalaxyQuestDialogItem>();
         this.component.container.holder_dialogs.y = this.DIALOG_ORIGIN_Y;
         this.component.container.y = this.CLOSE_Y;
      }
      
      public function addEntrys(param1:Vector.<StarterItemVO>) : void
      {
         var _loc3_:StarterItemVO = null;
         var _loc4_:GalaxyQuestDialogItem = null;
         var _loc2_:* = false;
         if(param1.length <= 0)
         {
            return;
         }
         for each(_loc3_ in param1)
         {
            _loc4_ = new GalaxyQuestDialogItem(new QuestDialogItem(),_loc3_,_loc2_);
            _loc4_.item.x = _loc2_ ? this.DIALOG_OFFSET_X_RIGHT : this.DIALOG_OFFSET_X_LEFT;
            _loc4_.item.y = this.component.container.holder_dialogs.numChildren * this.DIALOG_STEP_Y;
            this.component.container.holder_dialogs.addChild(_loc4_.item);
            this._dialogEntries.push(_loc4_);
            _loc2_ = !_loc2_;
         }
      }
      
      private function get component() : QuestCommunicationComponent
      {
         return disp as QuestCommunicationComponent;
      }
   }
}

