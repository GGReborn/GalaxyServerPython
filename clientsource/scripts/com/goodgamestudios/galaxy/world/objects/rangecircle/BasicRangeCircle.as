package com.goodgamestudios.galaxy.world.objects.rangecircle
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.world.vo.rangeCircle.BasicRangeCircleVO;
   import com.goodgamestudios.isocore.VisualElement;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.PixelSnapping;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class BasicRangeCircle extends VisualElement
   {
      
      public function BasicRangeCircle()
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
         var _loc1_:Number = this.rangeCircleVO.range / Constants_Basic.TILE_TO_COMBAT_SIZE * Constants_Basic.ISOTILESIZE_X * Math.SQRT2;
         var _loc2_:Number = this.rangeCircleVO.range / Constants_Basic.TILE_TO_COMBAT_SIZE * Constants_Basic.ISOTILESIZE_Y * Math.SQRT2;
         var _loc3_:Sprite = new Sprite();
         var _loc4_:Sprite = new Sprite();
         _loc4_.graphics.clear();
         _loc4_.graphics.lineStyle(1,65535,1);
         _loc4_.graphics.drawEllipse(0,0,_loc1_,_loc2_);
         _loc4_.graphics.endFill();
         var _loc5_:BitmapData = new BitmapData(_loc4_.width,_loc4_.height,true,16777215);
         _loc5_.draw(_loc4_);
         var _loc6_:Bitmap = new Bitmap(_loc5_,PixelSnapping.AUTO,true);
         _loc6_.x = -_loc1_ / 2;
         _loc6_.y = 0;
         _loc3_.addChild(_loc6_);
         var _loc7_:Sprite = new Sprite();
         _loc7_.graphics.clear();
         _loc7_.graphics.beginFill(4172277,0.1);
         _loc7_.graphics.drawEllipse(0,0,_loc1_,_loc2_ * 2);
         _loc7_.graphics.endFill();
         var _loc8_:BitmapData = new BitmapData(_loc7_.width,_loc7_.height,true,16777215);
         _loc8_.draw(_loc7_);
         var _loc9_:Bitmap = new Bitmap(_loc8_,PixelSnapping.AUTO,true);
         _loc9_.x = -_loc1_ / 2;
         _loc9_.y = -_loc2_ / 2;
         _loc3_.addChild(_loc9_);
         _loc3_.x = world.map.grid.tileW - _loc7_.width / 2 + _loc1_ / 2;
         _loc3_.y = world.map.grid.tileH - _loc7_.height / 2 + _loc2_ / 2;
         disp.addChild(_loc3_);
      }
      
      override public function get initialX() : Number
      {
         return this.circlePosition.x;
      }
      
      override public function get initialY() : Number
      {
         return this.circlePosition.y;
      }
      
      private function get circlePosition() : Point
      {
         return world.map.grid.gridPosToPixelPos(new Point(vo.x,vo.y));
      }
      
      private function get rangeCircleVO() : BasicRangeCircleVO
      {
         return vo as BasicRangeCircleVO;
      }
   }
}

