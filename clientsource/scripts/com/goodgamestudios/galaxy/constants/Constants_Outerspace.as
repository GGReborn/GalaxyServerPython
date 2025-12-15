package com.goodgamestudios.galaxy.constants
{
   import com.goodgamestudios.galaxy.constants.shared.SharedOuterspace;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.geom.Point;
   
   public class Constants_Outerspace
   {
      
      public static const POSITION_TILE_SIZE_X:int = 3;
      
      public static const POSITION_TILE_SIZE_Y:int = 3;
      
      public static const MAP_TO_THRRE_DIGITS_DISTANCE:int = 40;
      
      public static const SECTOR_SIZE_X:int = 1800;
      
      public static const SECTOR_SIZE_Y:int = 1800;
      
      public static const SECTOR_MAP_BG_COUNT:int = 3;
      
      public static const SECTOR_MAP_BG_PIXELSIZE:int = 2100;
      
      public static const SECTOR_MAP_RANDOM_OBJECTS_COUNT:int = 7;
      
      public static const SECTOR_MAP_RANDOM_OBJECTS_IN_ONE_BG:int = 30;
      
      public static const DOUBLE_CLICK_LEVEL:int = 4;
      
      public static const SECTOR_CACHE_TIME:int = 900000;
      
      public static const MAX_STATIONS_NUM_PER_PLAYER:Number = 3;
      
      public static const COLOR_BG:uint = 4383;
      
      public static const COLOR_PVE:uint = 13182208;
      
      public static const COLOR_USER:uint = 65443;
      
      public static const COLOR_NEUTRAL:uint = 6587781;
      
      public static const COLOR_ENEMY:uint = 16711767;
      
      public static const COLOR_ALLIANCEMEMBER:uint = 65443;
      
      public static const COLOR_ALLIEDALLIANCE:uint = 16776960;
      
      public static const COLOR_PEACEPACT:uint = 16742400;
      
      public static const SECTOR_CONTAINER_IN_ROW:int = 26;
      
      public static const SECTOR_CONTAINER_IN_COLUMN:int = 26;
      
      public static const LABELS_X:Vector.<String> = new <String>["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"];
      
      public static const LABELS_Y:Vector.<String> = new <String>["1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26"];
      
      public function Constants_Outerspace()
      {
         super();
      }
      
      public static function get SECTORMAP_WIDTH_IN_PIXEL() : Number
      {
         return SharedOuterspace.GALAXY_SIZE_X * POSITION_TILE_SIZE_X;
      }
      
      public static function get SECTORMAP_HEIGHT_IN_PIXEL() : Number
      {
         return SharedOuterspace.GALAXY_SIZE_Y * POSITION_TILE_SIZE_Y;
      }
      
      public static function getSectorNameByStationPosition(param1:int, param2:int) : String
      {
         var _loc3_:int = Math.max(0,Math.floor((param1 - 1) / SECTOR_CONTAINER_SIZE_X));
         var _loc4_:int = Math.max(0,Math.floor((param2 - 1) / SECTOR_CONTAINER_SIZE_Y));
         return LABELS_X[_loc3_] + "" + int(_loc4_ + 1);
      }
      
      public static function getPositionBySectorName(param1:String) : Point
      {
         var _loc2_:Point = null;
         var _loc4_:int = 0;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc3_:String = param1.charAt(0);
         var _loc5_:int = 0;
         while(_loc5_ < LABELS_X.length)
         {
            _loc7_ = String(LABELS_X[_loc5_]).toUpperCase();
            if(_loc3_.toUpperCase() == _loc7_)
            {
               _loc4_ = (_loc5_ + 1) * SECTOR_CONTAINER_SIZE_X;
               break;
            }
            _loc5_++;
         }
         var _loc6_:Number = Number(param1.slice(1));
         if(!isNaN(_loc6_) && _loc6_ <= LABELS_X.length)
         {
            _loc8_ = _loc6_ * SECTOR_CONTAINER_SIZE_Y;
            _loc8_ = Math.min(_loc8_,LABELS_X.length * SECTOR_CONTAINER_SIZE_Y);
            _loc2_ = new Point(_loc4_,_loc8_);
         }
         else
         {
            _loc2_ = new Point(GalaxyModel.userData.stationList.getStationVOByID(GalaxyModel.userData.stationList.lastViewedStationId).x,GalaxyModel.userData.stationList.getStationVOByID(GalaxyModel.userData.stationList.lastViewedStationId).y);
         }
         return _loc2_;
      }
      
      public static function getSectorGridPositionByStationPosition(param1:int, param2:int) : Point
      {
         var _loc3_:int = Math.floor((param1 - 1) / SECTOR_CONTAINER_SIZE_X);
         var _loc4_:int = Math.floor((param2 - 1) / SECTOR_CONTAINER_SIZE_Y);
         return new Point(_loc3_,_loc4_);
      }
      
      public static function get SECTOR_CONTAINER_SIZE_X() : Number
      {
         return SharedOuterspace.GALAXY_SIZE_X / SECTOR_CONTAINER_IN_COLUMN;
      }
      
      public static function get SECTOR_CONTAINER_SIZE_Y() : Number
      {
         return SharedOuterspace.GALAXY_SIZE_Y / SECTOR_CONTAINER_IN_ROW;
      }
      
      public static function getMapPositionToThreeDigitsDistance(param1:Number) : Number
      {
         return param1 / Constants_Outerspace.MAP_TO_THRRE_DIGITS_DISTANCE;
      }
   }
}

