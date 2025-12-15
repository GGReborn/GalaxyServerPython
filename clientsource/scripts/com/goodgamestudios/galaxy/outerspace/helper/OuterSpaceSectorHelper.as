package com.goodgamestudios.galaxy.outerspace.helper
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.math.MathBase;
   import flash.geom.Point;
   
   public class OuterSpaceSectorHelper
   {
      
      public function OuterSpaceSectorHelper()
      {
         super();
      }
      
      public static function getDistanceByMapobjects(param1:IOuterSpaceObjectVO, param2:IOuterSpaceObjectVO) : Number
      {
         return MathBase.round(OuterSpaceSectorHelper.getShortestDistance(new Point(param1.x,param1.y),new Point(param2.x,param2.y)),1);
      }
      
      public static function getShortestDistance(param1:Point, param2:Point) : Number
      {
         var _loc3_:int = param1.y - param2.y;
         var _loc4_:Number = Math.abs(param1.x - param2.x);
         var _loc5_:Number = Constants_Outerspace.SECTORMAP_WIDTH_IN_PIXEL - _loc4_;
         var _loc6_:int = Math.min(_loc4_,_loc5_);
         var _loc7_:Number = Math.sqrt(_loc6_ * _loc6_ + _loc3_ * _loc3_);
         return Math.round(_loc7_ * 10) / 10;
      }
      
      public static function objectToPixelTopLeft(param1:Point) : Point
      {
         var _loc2_:Point = new Point();
         _loc2_.x = param1.x * Constants_Outerspace.POSITION_TILE_SIZE_X;
         _loc2_.y = param1.y * Constants_Outerspace.POSITION_TILE_SIZE_Y;
         return _loc2_;
      }
      
      public static function objectToPixelCenter(param1:Point) : Point
      {
         var _loc2_:Point = new Point();
         _loc2_.x = param1.x * Constants_Outerspace.POSITION_TILE_SIZE_X;
         _loc2_.y = param1.y * Constants_Outerspace.POSITION_TILE_SIZE_Y;
         _loc2_.x += Constants_Outerspace.POSITION_TILE_SIZE_X / 2;
         _loc2_.y += Constants_Outerspace.POSITION_TILE_SIZE_Y / 2;
         return _loc2_;
      }
      
      public static function serverPosToPixelPos(param1:Point) : Point
      {
         return new Point(int(param1.x * Constants_Outerspace.POSITION_TILE_SIZE_X),int(param1.y * Constants_Outerspace.POSITION_TILE_SIZE_X));
      }
   }
}

