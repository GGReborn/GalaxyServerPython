package com.goodgamestudios.isocore.vo
{
   import com.goodgamestudios.isocore.vo.ground.BasicGroundVO;
   
   public class LevelVO
   {
      
      public var zsortType:int;
      
      public var buildingGround:Vector.<BasicGroundVO>;
      
      public var background:VisualVO;
      
      public var backgroundPositionType:int;
      
      public var backgroundOffsetX:int = 0;
      
      public var backgroundOffsetY:int = 0;
      
      public var hasFloorTiles:Boolean;
      
      public var floorTileVOs:Array;
      
      public var mapObjects:Array;
      
      public function LevelVO()
      {
         super();
      }
      
      public function destroy() : void
      {
         var _loc1_:VisualVO = null;
         if(this.buildingGround)
         {
            while(this.buildingGround.length > 0)
            {
               _loc1_ = this.buildingGround.pop() as VisualVO;
               if(_loc1_)
               {
                  _loc1_.destroy();
               }
            }
         }
         if(this.background)
         {
            this.background.destroy();
         }
         if(this.mapObjects)
         {
            while(this.mapObjects.length > 0)
            {
               _loc1_ = this.mapObjects.pop() as VisualVO;
               if(_loc1_)
               {
                  _loc1_.destroy();
               }
            }
         }
      }
   }
}

