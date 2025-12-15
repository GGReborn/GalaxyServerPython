package com.goodgamestudios.isocore.helper
{
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class IsoGraphicHelper
   {
      
      public function IsoGraphicHelper()
      {
         super();
      }
      
      public static function getIsoRectangle(param1:int, param2:int, param3:int, param4:uint = 0, param5:Number = 1) : Sprite
      {
         var _loc6_:Sprite = new Sprite();
         _loc6_.graphics.beginFill(param4,param5);
         var _loc7_:Point = IsoMathHelper.gridPosToPixelPos(new Point(0,0),param3);
         _loc6_.graphics.moveTo(_loc7_.x,_loc7_.y);
         _loc7_ = IsoMathHelper.gridPosToPixelPos(new Point(param1,0),param3);
         _loc6_.graphics.lineTo(_loc7_.x,_loc7_.y);
         _loc7_ = IsoMathHelper.gridPosToPixelPos(new Point(param1,param2),param3);
         _loc6_.graphics.lineTo(_loc7_.x,_loc7_.y);
         _loc7_ = IsoMathHelper.gridPosToPixelPos(new Point(0,param2),param3);
         _loc6_.graphics.lineTo(_loc7_.x,_loc7_.y);
         _loc7_ = IsoMathHelper.gridPosToPixelPos(new Point(0,0),param3);
         _loc6_.graphics.moveTo(_loc7_.x,_loc7_.y);
         _loc6_.graphics.endFill();
         return _loc6_;
      }
      
      public static function addIsoRectangle(param1:Sprite, param2:int, param3:int, param4:int, param5:uint = 0, param6:Number = 1, param7:Number = 0, param8:Number = 0) : void
      {
         param1.graphics.beginFill(param5,param6);
         var _loc9_:Point = IsoMathHelper.gridPosToPixelPos(new Point(param7,param8),param4);
         param1.graphics.moveTo(_loc9_.x,_loc9_.y);
         _loc9_ = IsoMathHelper.gridPosToPixelPos(new Point(param7 + param2,param8),param4);
         param1.graphics.lineTo(_loc9_.x,_loc9_.y);
         _loc9_ = IsoMathHelper.gridPosToPixelPos(new Point(param7 + param2,param8 + param3),param4);
         param1.graphics.lineTo(_loc9_.x,_loc9_.y);
         _loc9_ = IsoMathHelper.gridPosToPixelPos(new Point(param7,param8 + param3),param4);
         param1.graphics.lineTo(_loc9_.x,_loc9_.y);
         _loc9_ = IsoMathHelper.gridPosToPixelPos(new Point(param7,param8),param4);
         param1.graphics.moveTo(_loc9_.x,_loc9_.y);
         param1.graphics.endFill();
      }
      
      public static function addIsoLines(param1:Sprite, param2:int, param3:Vector.<Number>, param4:uint = 16777215, param5:Number = 1, param6:Number = 1) : void
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc7_:Point = IsoMathHelper.gridPosToPixelPos(new Point(param3[0],param3[1]),param2);
         param1.graphics.moveTo(_loc7_.x,_loc7_.y);
         param1.graphics.lineStyle(param5,param4);
         var _loc8_:int = 2;
         while(_loc8_ < param3.length)
         {
            _loc9_ = param3[_loc8_];
            _loc10_ = param3[_loc8_ + 1];
            _loc7_ = IsoMathHelper.gridPosToPixelPos(new Point(_loc9_,_loc10_),param2);
            param1.graphics.lineTo(_loc7_.x,_loc7_.y);
            _loc8_ += 2;
         }
      }
      
      public static function getIsoGrid(param1:Number, param2:int, param3:int, param4:int, param5:uint = 0, param6:Number = 1) : Sprite
      {
         var _loc7_:Sprite = new Sprite();
         _loc7_.graphics.beginFill(16711680,0);
         _loc7_.graphics.lineStyle(param1,param5,param6);
         var _loc8_:Point = IsoMathHelper.gridPosToPixelPos(new Point(0,0),param4);
         _loc7_.graphics.moveTo(_loc8_.x,_loc8_.y);
         _loc8_ = IsoMathHelper.gridPosToPixelPos(new Point(param2,0),param4);
         _loc7_.graphics.lineTo(_loc8_.x,_loc8_.y);
         _loc8_ = IsoMathHelper.gridPosToPixelPos(new Point(param2,param3),param4);
         _loc7_.graphics.lineTo(_loc8_.x,_loc8_.y);
         _loc8_ = IsoMathHelper.gridPosToPixelPos(new Point(0,param3),param4);
         _loc7_.graphics.lineTo(_loc8_.x,_loc8_.y);
         _loc8_ = IsoMathHelper.gridPosToPixelPos(new Point(0,0),param4);
         _loc7_.graphics.moveTo(_loc8_.x,_loc8_.y);
         _loc7_.graphics.endFill();
         return _loc7_;
      }
   }
}

