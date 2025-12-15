package com.goodgamestudios.isocore
{
   import flash.display.Sprite;
   
   public class IsoWorldLayerCollection
   {
      
      protected var _backgroundLayer:Sprite;
      
      protected var _floorLayer:Sprite;
      
      private var _buildingGroundBGLayer:Sprite;
      
      protected var _gridLayer:Sprite;
      
      protected var _floorTileLayer:Sprite;
      
      protected var _floorBuyTilesLayer:Sprite;
      
      protected var _floorCursorLayer:Sprite;
      
      protected var _objectLayer:Sprite;
      
      protected var _toolTipLayer:Sprite;
      
      public function IsoWorldLayerCollection(param1:Sprite)
      {
         super();
         this.init(param1);
      }
      
      protected function init(param1:Sprite) : void
      {
         this._backgroundLayer = new Sprite();
         this._backgroundLayer.cacheAsBitmap = true;
         param1.addChild(this._backgroundLayer);
         this._floorLayer = new Sprite();
         param1.addChild(this._floorLayer);
         this._buildingGroundBGLayer = new Sprite();
         this._buildingGroundBGLayer.mouseChildren = false;
         this._buildingGroundBGLayer.mouseEnabled = false;
         this._buildingGroundBGLayer.cacheAsBitmap = true;
         this._gridLayer = new Sprite();
         this._gridLayer.mouseChildren = false;
         this._gridLayer.mouseEnabled = false;
         this._gridLayer.cacheAsBitmap = true;
         this._floorLayer.addChild(this._buildingGroundBGLayer);
         this._floorLayer.addChild(this._gridLayer);
         this._floorTileLayer = new Sprite();
         this._floorLayer.addChild(this._floorTileLayer);
         this._floorBuyTilesLayer = new Sprite();
         this._floorLayer.addChild(this._floorBuyTilesLayer);
         this._floorCursorLayer = new Sprite();
         this._floorLayer.addChild(this._floorCursorLayer);
         this._objectLayer = new Sprite();
         param1.addChild(this._objectLayer);
         this._toolTipLayer = new Sprite();
         this._toolTipLayer.mouseChildren = false;
         this._toolTipLayer.mouseEnabled = false;
         param1.addChild(this._toolTipLayer);
      }
      
      public function getLayerForObject(param1:String) : Sprite
      {
         switch(param1)
         {
            case "Background":
               return this._backgroundLayer;
            case "Tile":
               return this._floorTileLayer;
            case "Cursor":
               return this._floorCursorLayer;
            default:
               return this._objectLayer;
         }
      }
      
      public function get backgroundLayer() : Sprite
      {
         return this._backgroundLayer;
      }
      
      public function get floorLayer() : Sprite
      {
         return this._floorLayer;
      }
      
      public function set floorLayer(param1:Sprite) : void
      {
         this._floorLayer = param1;
      }
      
      public function get floorTileLayer() : Sprite
      {
         return this._floorTileLayer;
      }
      
      public function get floorBuyTilesLayer() : Sprite
      {
         return this._floorBuyTilesLayer;
      }
      
      public function get floorCursorLayer() : Sprite
      {
         return this._floorCursorLayer;
      }
      
      public function get objectLayer() : Sprite
      {
         return this._objectLayer;
      }
      
      public function get toolTipLayer() : Sprite
      {
         return this._toolTipLayer;
      }
      
      public function get gridLayer() : Sprite
      {
         return this._gridLayer;
      }
      
      public function get buildingGroundBGLayer() : Sprite
      {
         return this._buildingGroundBGLayer;
      }
   }
}

