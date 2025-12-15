package com.goodgamestudios.galaxy.outerspace.collection
{
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   import com.goodgamestudios.galaxy.outerspace.objects.sector.BasicSector;
   import flash.display.Sprite;
   
   public class OuterSpaceSectorLayerCollection implements IOuterSpaceLayerCollection
   {
      
      protected var _backgroundLayer:Sprite;
      
      protected var _infoLayer:Sprite;
      
      protected var _toolTipLayer:Sprite;
      
      protected var _sectorLayer:Sprite;
      
      private var _lineLayer:Sprite;
      
      public function OuterSpaceSectorLayerCollection()
      {
         super();
      }
      
      public function init(param1:Sprite) : void
      {
         this._backgroundLayer = new Sprite();
         this._infoLayer = new Sprite();
         this._toolTipLayer = new Sprite();
         this._sectorLayer = new Sprite();
         this._lineLayer = new Sprite();
         this._lineLayer.alpha = 0.8;
         param1.addChild(this._backgroundLayer);
         param1.addChild(this._sectorLayer);
         param1.addChild(this._lineLayer);
         param1.addChild(this._infoLayer);
         param1.addChild(this._toolTipLayer);
      }
      
      public function getLayerForObject(param1:VisualOuterSpaceElement) : Sprite
      {
         if(param1 is BasicSector)
         {
            return this._sectorLayer;
         }
         return this._infoLayer;
      }
      
      public function get sectorLayer() : Sprite
      {
         return this._sectorLayer;
      }
      
      public function get lineLayer() : Sprite
      {
         return this._lineLayer;
      }
      
      public function get backgroundLayer() : Sprite
      {
         return this._backgroundLayer;
      }
   }
}

