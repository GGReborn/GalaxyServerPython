package com.goodgamestudios.isocore
{
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.signal.GoodgameSignal;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.filters.DropShadowFilter;
   import flash.utils.getTimer;
   
   public class VisualElement
   {
      
      public var world:IIsoWorld;
      
      public var disp:Sprite;
      
      protected var vo:VisualVO;
      
      protected var currentFilters:Array;
      
      private var _initializing:Boolean = false;
      
      private var _dispLayer:Sprite;
      
      private var _visClassName:String;
      
      private var _visRepCreated:Boolean = false;
      
      private var _isMutable:Boolean = false;
      
      protected var _hidden:Boolean = false;
      
      public var deathTime:Number;
      
      public var isDying:Boolean;
      
      public function VisualElement()
      {
         super();
      }
      
      public function initialize(param1:VisualVO, param2:IIsoWorld) : void
      {
         if(this._initializing)
         {
            return;
         }
         this._initializing = true;
         this.vo = param1;
         this._visClassName = this.name + "_" + this.group + "_" + this.type;
         this.deathTime = Number.MAX_VALUE;
         this.isDying = false;
         this.world = param2;
         this.currentFilters = [];
         this.initVisualRep();
         this.visualX = this.initialX;
         this.visualY = this.initialY;
         this._initializing = false;
      }
      
      protected function createVisualRep() : Boolean
      {
         return true;
      }
      
      protected function initVisualRep() : void
      {
         if(this.disp == null)
         {
            this.disp = new Sprite();
         }
         this.disp.mouseChildren = false;
      }
      
      public function show() : void
      {
         this._hidden = false;
         this.disp.visible = true;
         if(!this._visRepCreated && !this._initializing)
         {
            this._visRepCreated = this.createVisualRep();
         }
      }
      
      public function hide() : void
      {
         this._hidden = true;
         if(this.disp)
         {
            this.disp.visible = false;
         }
      }
      
      public function update(param1:Number) : void
      {
         this.executeUpdate(param1);
      }
      
      public function executeUpdate(param1:Number) : void
      {
         if(this._initializing)
         {
            return;
         }
         var _loc2_:Number = getTimer();
         if(this._visRepCreated)
         {
            if(Boolean(this.world) && this.world.isRunning)
            {
               this.updateVisualRep(param1);
            }
         }
         else if(!this._hidden)
         {
            this.show();
         }
      }
      
      protected function updateVisualRep(param1:Number) : void
      {
      }
      
      public function get hidden() : Boolean
      {
         return this._hidden;
      }
      
      public function get initialX() : Number
      {
         return this.vo.x;
      }
      
      public function get initialY() : Number
      {
         return this.vo.y;
      }
      
      public function get initializing() : Boolean
      {
         return this._initializing;
      }
      
      public function set initializing(param1:Boolean) : void
      {
         this._initializing = param1;
      }
      
      public function get visualX() : Number
      {
         return this.disp.x;
      }
      
      public function set visualX(param1:Number) : void
      {
         this.disp.x = param1;
      }
      
      public function get visualY() : Number
      {
         return this.disp.y;
      }
      
      public function set visualY(param1:Number) : void
      {
         this.disp.y = param1;
      }
      
      public function die(param1:Number = -1) : void
      {
         if(this.isDying)
         {
            return;
         }
         this.isDying = true;
         var _loc2_:int = getTimer();
         this.deathTime = param1 < 0 ? _loc2_ : param1;
         if(this.deathTime <= _loc2_)
         {
            this.hide();
         }
      }
      
      public function isDead(param1:Number) : Boolean
      {
         return param1 > this.deathTime;
      }
      
      public function remove() : void
      {
         this.disp = null;
         GoodgameSignal.checkSignals(this);
         this.world = null;
         this.vo = null;
      }
      
      public function get x() : int
      {
         return this.vo.x;
      }
      
      public function get y() : int
      {
         return this.vo.y;
      }
      
      public function addDispToLayer(param1:Sprite) : void
      {
         if(this.disp)
         {
            this._dispLayer = param1;
            this._dispLayer.mouseEnabled = false;
            this._dispLayer.addChild(this.disp);
         }
      }
      
      public function removeDispFromWorld() : void
      {
         if(this.disp)
         {
            this._dispLayer.removeChild(this.disp);
         }
      }
      
      protected function addDispChild(param1:DisplayObject) : void
      {
         if(this.disp && param1 && param1.parent != this.disp)
         {
            this.disp.addChild(param1);
         }
      }
      
      protected function addDispChildAt(param1:DisplayObject, param2:int) : void
      {
         if(this.disp && param1 && param1.parent != this.disp && param2 <= this.disp.numChildren)
         {
            this.disp.addChildAt(param1,param2);
         }
      }
      
      protected function removeDispChild(param1:DisplayObject) : void
      {
         if(this.disp && param1 && param1.parent == this.disp)
         {
            this.disp.removeChild(param1);
         }
      }
      
      protected function getDispChildAt(param1:int) : DisplayObject
      {
         if(Boolean(this.disp) && this.disp.numChildren > param1)
         {
            return this.disp.getChildAt(param1);
         }
         return null;
      }
      
      protected function removeDispChildAt(param1:int) : void
      {
         if(Boolean(this.disp) && this.disp.numChildren > param1)
         {
            this.disp.removeChildAt(param1);
         }
      }
      
      public function addDropShadow() : void
      {
         this.disp.filters = [new DropShadowFilter(10,45,0,0.5,16,16)];
      }
      
      public function toString() : String
      {
         return this.name + "_" + this.group + "_" + this.type;
      }
      
      public function get isHidden() : Boolean
      {
         return this.disp.visible == false;
      }
      
      public function set isVisible(param1:Boolean) : void
      {
         this.disp.visible = param1;
      }
      
      public function get useBitmapCache() : Boolean
      {
         return false;
      }
      
      public function get isMutable() : Boolean
      {
         return this._isMutable;
      }
      
      public function set isMutable(param1:Boolean) : void
      {
         this._isMutable = param1;
      }
      
      public function get name() : String
      {
         return this.vo.name;
      }
      
      public function get group() : String
      {
         return this.vo.group;
      }
      
      public function get type() : String
      {
         return this.vo.type;
      }
      
      public function get scale() : Number
      {
         return this.disp ? this.disp.scaleX : 0;
      }
      
      public function get alpha() : Number
      {
         return this.disp ? this.disp.alpha : 1;
      }
      
      public function set alpha(param1:Number) : void
      {
         if(this.disp)
         {
            this.disp.alpha = param1;
         }
      }
      
      protected function set cacheAsBitmap(param1:Boolean) : void
      {
         if(this.disp)
         {
            this.disp.cacheAsBitmap = param1;
         }
      }
      
      public function get filters() : Array
      {
         return this.disp ? this.disp.filters : null;
      }
      
      public function get currentVisWidth() : Number
      {
         return this.disp ? this.disp.width : 0;
      }
      
      public function get currentVisHeight() : Number
      {
         return this.disp ? this.disp.height : 0;
      }
      
      public function set filters(param1:Array) : void
      {
         if(this.disp)
         {
            this.disp.filters = param1;
         }
      }
      
      protected function get rotation() : Number
      {
         return this.disp ? this.disp.rotation : 0;
      }
      
      protected function set rotation(param1:Number) : void
      {
         if(this.disp)
         {
            this.disp.rotation = param1;
         }
      }
      
      protected function get graphics() : Graphics
      {
         return this.disp ? this.disp.graphics : null;
      }
      
      public function get lastVisualUpdate() : Number
      {
         return this.world.lastUpdateTimestamp;
      }
      
      public function getVisualVO() : VisualVO
      {
         return this.vo;
      }
      
      public function get visClassName() : String
      {
         return this.vo.getVisClassName();
      }
      
      public function get objectID() : int
      {
         return this.vo.objectID;
      }
      
      public function set objectID(param1:int) : void
      {
         this.vo.objectID = param1;
      }
      
      public function get wodId() : int
      {
         return this.vo.wodId;
      }
      
      public function get visRepCreated() : Boolean
      {
         return this._visRepCreated;
      }
   }
}

