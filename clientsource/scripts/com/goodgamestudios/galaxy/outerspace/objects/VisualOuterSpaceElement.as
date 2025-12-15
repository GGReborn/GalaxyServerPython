package com.goodgamestudios.galaxy.outerspace.objects
{
   import com.goodgamestudios.galaxy.outerspace.map.GalaxyOuterSpaceSectorMap;
   import com.goodgamestudios.galaxy.outerspace.signal.VisualOuterSpaceElementSignal;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class VisualOuterSpaceElement
   {
      
      public var outerSpaceMap:GalaxyOuterSpaceSectorMap;
      
      public var disp:Sprite;
      
      protected var vo:VisualVO;
      
      protected var currentFilters:Array;
      
      private var _initializing:Boolean = false;
      
      private var _dispLayer:Sprite;
      
      private var _visClassName:String;
      
      public var viewUpdatedSignal:VisualOuterSpaceElementSignal = new VisualOuterSpaceElementSignal();
      
      public function VisualOuterSpaceElement()
      {
         super();
      }
      
      public function get uiBounds() : Rectangle
      {
         if(this.disp)
         {
            return this.disp.getBounds(null);
         }
         return null;
      }
      
      public function get uiPos() : Point
      {
         if(this.disp)
         {
            return new Point(this.disp.x,this.disp.y);
         }
         return null;
      }
      
      public function get uiDisp() : DisplayObject
      {
         return this.disp;
      }
      
      public function initialize(param1:VisualVO, param2:GalaxyOuterSpaceSectorMap) : void
      {
         if(this._initializing)
         {
            return;
         }
         this._initializing = true;
         this.vo = param1;
         this._visClassName = this.name + "_" + this.group + "_" + this.type;
         this.outerSpaceMap = param2;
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
      }
      
      public function show() : void
      {
         this.disp.visible = true;
      }
      
      public function hide() : void
      {
         this.disp.visible = false;
      }
      
      public function destroy() : void
      {
      }
      
      public function remove() : void
      {
         this.destroy();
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
            this._dispLayer.addChild(this.disp);
         }
      }
      
      public function removeDispFromWorld() : void
      {
         if(this.disp)
         {
            this._dispLayer.removeChild(this.disp);
            this.disp = null;
         }
      }
      
      public function toString() : String
      {
         return this.name + "_" + this.group + "_" + this.type;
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
      
      public function get visClassName() : String
      {
         return this.vo.getVisClassName();
      }
      
      public function get objectID() : Number
      {
         return this.vo.objectID;
      }
      
      public function get wodId() : int
      {
         return this.vo.wodId;
      }
      
      public function set objectID(param1:Number) : void
      {
         this.vo.objectID = param1;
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
      
      public function get visualY() : Number
      {
         return this.disp.y;
      }
      
      public function set visualX(param1:Number) : void
      {
         this.disp.x = param1;
      }
      
      public function set visualY(param1:Number) : void
      {
         this.disp.y = param1;
      }
   }
}

