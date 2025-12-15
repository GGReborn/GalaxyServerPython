package com.goodgamestudios.galaxy.world.objects.rangebooster
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.world.vo.rangedecobooster.BasicRangeBoosterVO;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.isocore.helper.IsoGraphicHelper;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   
   public class BasicRangeBooster extends VisualElement
   {
      
      private const DECO_BOOSTER_COLOR:uint = 5238121;
      
      private const DECO_BOOSTER_ALPHA:Number = 1;
      
      private var cornerElement:DecoBoosterAreaCornerElement = new DecoBoosterAreaCornerElement();
      
      private var rangeLayer:Sprite;
      
      public function BasicRangeBooster()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         disp.mouseChildren = true;
         this.createDisp();
         disp.cacheAsBitmap = false;
         isMutable = true;
      }
      
      protected function createDisp() : void
      {
         this.rangeLayer = new Sprite();
         var _loc1_:Number = -this.decoBoosterVO.boostRange - this.decoBoosterVO.buildingWidth / 2;
         var _loc2_:Number = this.decoBoosterVO.boostRange + this.decoBoosterVO.buildingWidth / 2;
         var _loc3_:Number = -this.decoBoosterVO.boostRange - this.decoBoosterVO.buildingWidth / 2;
         var _loc4_:Number = this.decoBoosterVO.boostRange + this.decoBoosterVO.buildingWidth / 2;
         var _loc5_:Vector.<Number> = new <Number>[_loc1_,_loc3_,_loc1_,_loc4_,_loc2_,_loc4_,_loc2_,_loc3_,_loc1_,_loc3_];
         IsoGraphicHelper.addIsoLines(this.rangeLayer,world.map.grid.tileW,_loc5_,this.DECO_BOOSTER_COLOR,1);
         this.rangeLayer.addChild(this.cornerElement);
         GoodgameTextFieldManager.getInstance().saveAndSetText(this.cornerElement.txt_boost,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[this.decoBoosterVO.boostValue]);
         this.cornerElement.y = world.map.grid.tileH * (this.decoBoosterVO.boostRange + 1);
         disp.addChild(this.rangeLayer);
         this.rangeLayer.x += world.map.grid.tileW;
         this.rangeLayer.y += world.map.grid.tileH;
         this.rangeLayer.filters = [new GlowFilter(65383,0.75,5,5)];
         vo.updateValuesFromServerSignal.add(this.onVoUpdate);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function onVoUpdate(param1:VisualVO) : void
      {
         visualX = this.boosterDecoPosition.x;
         visualY = this.boosterDecoPosition.y;
      }
      
      override public function get initialX() : Number
      {
         return this.boosterDecoPosition.x;
      }
      
      override public function get initialY() : Number
      {
         return this.boosterDecoPosition.y;
      }
      
      override public function remove() : void
      {
         vo.updateValuesFromServerSignal.remove(this.onVoUpdate);
         super.remove();
      }
      
      private function get boosterDecoPosition() : Point
      {
         return world.map.grid.gridPosToPixelPos(new Point(vo.x,vo.y));
      }
      
      private function get decoBoosterVO() : BasicRangeBoosterVO
      {
         return vo as BasicRangeBoosterVO;
      }
   }
}

