package com.goodgamestudios.rendering.container
{
   import com.goodgamestudios.rendering.clip.IGoodgameBitmapClip;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import org.osflash.signals.Signal;
   
   public class BitmapClipContainer extends Sprite implements IClipContainer
   {
      
      private var itemDict:Dictionary;
      
      private var isMouseOver:Boolean = false;
      
      private var _isInteractive:Boolean = false;
      
      public var clipSizeChangedSignal:Signal = new Signal(IClipContainer);
      
      private var _mainClipClassName:String;
      
      private var _clipSizeComponent:ClipSizeComponent;
      
      private var _minSize:Point;
      
      private var _maxSize:Point;
      
      public function BitmapClipContainer()
      {
         super();
         mouseEnabled = false;
         addEventListener(Event.ADDED_TO_STAGE,this.addedToStage,false,0,true);
      }
      
      public function addItem(param1:IGoodgameClip, param2:int = 2147483647) : void
      {
         if(!this.itemDict)
         {
            this.itemDict = new Dictionary();
         }
         if(this._isInteractive)
         {
            param1.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            param1.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         }
         this.itemDict[param1] = param1;
         addChild(param1.asDisplayObject());
         this.addClipSizeComponentToItem(param1);
      }
      
      private function addedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
         this.clipSizeChangedSignal.dispatch(this);
      }
      
      private function onChildClipSizeChanged(param1:IGoodgameClip) : void
      {
         this.clipSizeChangedSignal.dispatch(this);
      }
      
      public function set isInteractive(param1:Boolean) : void
      {
         if(param1 == this._isInteractive)
         {
            return;
         }
         if(param1)
         {
            this.addMouseListener();
         }
         else
         {
            this.removeMouseListener();
         }
         this._isInteractive = param1;
      }
      
      private function addMouseListener() : void
      {
         var _loc1_:IGoodgameClip = null;
         for each(_loc1_ in this.itemDict)
         {
            _loc1_.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            _loc1_.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         }
      }
      
      private function removeMouseListener() : void
      {
         var _loc1_:IGoodgameClip = null;
         for each(_loc1_ in this.itemDict)
         {
            _loc1_.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            _loc1_.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         }
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
      }
      
      public function removeItem(param1:IGoodgameClip) : void
      {
         if(param1)
         {
            param1.dispose();
            param1.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            param1.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            if(param1.asDisplayObject().parent == this)
            {
               removeChild(param1.asDisplayObject());
            }
            if(this.itemDict)
            {
               delete this.itemDict[param1];
            }
         }
      }
      
      public function removeAllItems() : void
      {
         var _loc1_:IGoodgameClip = null;
         for each(_loc1_ in this.itemDict)
         {
            this.removeItem(_loc1_);
         }
      }
      
      public function isHit(param1:int, param2:int) : Boolean
      {
         var _loc3_:IGoodgameBitmapClip = null;
         for each(_loc3_ in this.itemDict)
         {
            if(_loc3_.isHit(param1,param2))
            {
               return true;
            }
         }
         return false;
      }
      
      public function dispose() : void
      {
         if(this._clipSizeComponent)
         {
            this._clipSizeComponent.destroy();
         }
         this.removeAllItems();
         if(this.clipSizeChangedSignal)
         {
            this.clipSizeChangedSignal.removeAll();
         }
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
         this.itemDict = null;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this.itemDict[param1.relatedObject] == null && this.isMouseOver)
         {
            dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OUT));
            this.isMouseOver = false;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this.itemDict[param1.relatedObject] == null && !this.isMouseOver)
         {
            dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OVER));
            this.isMouseOver = true;
         }
      }
      
      public function addGlow() : void
      {
         if(filters.length == 0)
         {
            filters = [new GlowFilter(255)];
         }
      }
      
      public function removeGlow() : void
      {
         if(filters.length > 0)
         {
            filters = [];
         }
      }
      
      public function asDisplayObject() : DisplayObject
      {
         return this;
      }
      
      private function addClipSizeComponentToItem(param1:IGoodgameClip) : void
      {
         if(this._clipSizeComponent)
         {
            param1.clipSizeComponent = this._clipSizeComponent;
            param1.clipSizeComponent.clipSizeChanged.add(this.onChildClipSizeChanged);
         }
      }
      
      public function set clipSizeComponent(param1:ClipSizeComponent) : void
      {
         var _loc2_:IGoodgameClip = null;
         this._clipSizeComponent = param1;
         if(this._clipSizeComponent)
         {
            for each(_loc2_ in this.itemDict)
            {
               this.addClipSizeComponentToItem(_loc2_);
            }
         }
      }
      
      public function get clipSizeComponent() : ClipSizeComponent
      {
         return this._clipSizeComponent;
      }
      
      public function get mainClipClassName() : String
      {
         return this._mainClipClassName;
      }
      
      public function set mainClipClassName(param1:String) : void
      {
         this._mainClipClassName = param1;
      }
      
      public function get minSize() : Point
      {
         return this._minSize;
      }
      
      public function set minSize(param1:Point) : void
      {
         this._minSize = param1;
      }
      
      public function get maxSize() : Point
      {
         return this._maxSize;
      }
      
      public function set maxSize(param1:Point) : void
      {
         this._maxSize = param1;
      }
   }
}

