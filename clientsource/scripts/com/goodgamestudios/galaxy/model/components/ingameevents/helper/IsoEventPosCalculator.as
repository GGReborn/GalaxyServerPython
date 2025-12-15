package com.goodgamestudios.galaxy.model.components.ingameevents.helper
{
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.world.tubesystem.GalaxyTubeSystem;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.isocore.helper.IsoMathHelper;
   import flash.geom.Point;
   
   public class IsoEventPosCalculator
   {
      
      private var isoPoints:Vector.<Point>;
      
      private const NO_EXPANSION:int = 1;
      
      private const LEFT_EXPANSION:int = 2;
      
      private const RIGHT_EXPANSION:int = 3;
      
      private const FULL_EXPANSION:int = 4;
      
      private var leftExpansion_X:Number;
      
      private var rightExpansionX:Number;
      
      private var leftExpansion:Point;
      
      private var rightExpansion:Point;
      
      private var tubePositionsX:Array = GalaxyTubeSystem.VERTICAL_TUBE_LIST;
      
      private const LEFT_OUTSIDE_X:Number = this.tubePositionsX[0];
      
      private const LEFT_INSIDE_X:Number = this.tubePositionsX[1];
      
      private const MIDDLE_X:Number = this.tubePositionsX[2];
      
      private const RIGHT_INSIDE_X:Number = this.tubePositionsX[3];
      
      private const RIGHT_OUTSIDE_X:Number = this.tubePositionsX[4];
      
      private const MIDDLE_Y:Number = 212;
      
      private const NEXT_POSITION_OFFSET:Number = 1;
      
      public function IsoEventPosCalculator()
      {
         super();
      }
      
      public function init() : void
      {
         var _loc1_:int = 0;
         this.isoPoints = new Vector.<Point>();
         this.leftExpansion = this.getFirstTileNotOnBuildingGround(this.MIDDLE_X,this.MIDDLE_Y,-1,0);
         this.rightExpansion = this.getFirstTileNotOnBuildingGround(this.MIDDLE_X,this.MIDDLE_Y,1,0);
         _loc1_ = this.defineExpansionState();
         this.addIsoPoints(_loc1_);
      }
      
      private function defineExpansionState() : int
      {
         var _loc1_:Array = null;
         _loc1_ = GalaxyTubeSystem.VERTICAL_TUBE_LIST;
         var _loc2_:Number = Number(_loc1_[0]);
         var _loc3_:Number = Number(_loc1_[1]);
         var _loc4_:Number = Number(_loc1_[2]);
         var _loc5_:Number = Number(_loc1_[3]);
         var _loc6_:Number = Number(_loc1_[4]);
         if(this.leftExpansion.x > _loc3_ && this.rightExpansion.x < _loc5_)
         {
            return this.NO_EXPANSION;
         }
         if(this.leftExpansion.x < _loc3_ && this.leftExpansion.x > _loc2_)
         {
            return this.LEFT_EXPANSION;
         }
         if(this.rightExpansion.x > _loc5_ && this.rightExpansion.x < _loc6_)
         {
            return this.RIGHT_EXPANSION;
         }
         if(this.leftExpansion.x < _loc2_ || this.leftExpansion.x > _loc6_)
         {
            return this.FULL_EXPANSION;
         }
         return -1;
      }
      
      private function addIsoPoints(param1:int) : void
      {
         switch(param1)
         {
            case this.NO_EXPANSION:
               this.setNoExpansionPositions();
               break;
            case this.LEFT_EXPANSION:
               this.setExpansionPositionsLeft();
               break;
            case this.RIGHT_EXPANSION:
               this.setExpansionPositionsRight();
               break;
            case this.FULL_EXPANSION:
               this.setFullExpansionPositions();
         }
      }
      
      private function setFullExpansionPositions() : void
      {
         var _loc7_:Number = NaN;
         var _loc8_:EventIsoPoint = null;
         var _loc1_:Vector.<EventIsoPoint> = new Vector.<EventIsoPoint>();
         var _loc2_:EventIsoPoint = new EventIsoPoint();
         _loc2_.isoPos = this.leftExpansion;
         _loc2_.isHorizontal = true;
         _loc1_.push(_loc2_);
         var _loc3_:EventIsoPoint = new EventIsoPoint();
         _loc3_.isoPos = this.rightExpansion;
         _loc3_.isHorizontal = true;
         _loc1_.push(_loc3_);
         var _loc4_:EventIsoPoint = new EventIsoPoint();
         _loc4_.isoPos = this.getFirstTileNotOnBuildingGround(this.MIDDLE_X,this.MIDDLE_Y,0,1);
         _loc4_.isHorizontal = false;
         _loc1_.push(_loc4_);
         var _loc5_:EventIsoPoint = new EventIsoPoint();
         _loc5_.isoPos = this.getFirstTileNotOnBuildingGround(this.MIDDLE_X,this.MIDDLE_Y,0,-1);
         _loc5_.isHorizontal = false;
         _loc1_.push(_loc5_);
         var _loc6_:int = 0;
         while(_loc6_ < this.tubePositionsX.length)
         {
            if(_loc6_ != 2)
            {
               _loc7_ = Number(this.tubePositionsX[_loc6_]);
               if(_loc7_ > this.leftExpansion.x && _loc7_ < this.rightExpansion.x)
               {
                  _loc8_ = new EventIsoPoint();
                  _loc8_.isoPos = this.getFirstTileNotOnBuildingGround(_loc7_,this.MIDDLE_Y,0,1);
                  _loc8_.isHorizontal = true;
                  _loc1_.push(_loc8_);
                  _loc8_ = new EventIsoPoint();
                  _loc8_.isoPos = this.getFirstTileNotOnBuildingGround(_loc7_,this.MIDDLE_Y,0,-1);
                  _loc8_.isHorizontal = true;
                  _loc1_.push(_loc8_);
               }
            }
            _loc6_++;
         }
         this.isoPoints = this.getClosestIsoPoints(_loc1_);
      }
      
      private function getClosestIsoPoints(param1:Vector.<EventIsoPoint>) : Vector.<Point>
      {
         var _loc3_:EventIsoPoint = null;
         var _loc5_:EventIsoPoint = null;
         var _loc6_:Point = null;
         var _loc7_:Number = NaN;
         var _loc2_:Point = IsoMathHelper.gridPosToPixelPos(new Point(this.MIDDLE_X,this.MIDDLE_Y),this.layoutManager.isoScreen.isoWorld.map.grid.tileW);
         var _loc4_:Number = Number.MAX_VALUE;
         for each(_loc5_ in param1)
         {
            _loc6_ = IsoMathHelper.gridPosToPixelPos(_loc5_.isoPos,this.layoutManager.isoScreen.isoWorld.map.grid.tileW);
            _loc7_ = Point.distance(_loc6_,_loc2_);
            if(_loc7_ < _loc4_)
            {
               _loc3_ = _loc5_;
            }
         }
         return _loc3_.points;
      }
      
      private function setExpansionPositionsLeft() : void
      {
         var _loc1_:Point = new Point(this.leftExpansion.x,this.leftExpansion.y - this.NEXT_POSITION_OFFSET);
         var _loc2_:Point = new Point(this.leftExpansion.x,this.leftExpansion.y + this.NEXT_POSITION_OFFSET);
         this.isoPoints.push(this.leftExpansion,_loc1_,_loc2_);
      }
      
      private function setExpansionPositionsRight() : void
      {
         var _loc1_:Point = new Point(this.rightExpansion.x,this.rightExpansion.y - this.NEXT_POSITION_OFFSET);
         var _loc2_:Point = new Point(this.rightExpansion.x,this.rightExpansion.y + this.NEXT_POSITION_OFFSET);
         this.isoPoints.push(this.rightExpansion,_loc1_,_loc2_);
      }
      
      private function setNoExpansionPositions() : void
      {
         var _loc1_:Point = this.getFirstTileNotOnBuildingGround(this.MIDDLE_X,this.MIDDLE_Y,0,1);
         var _loc2_:Point = new Point(_loc1_.x - this.NEXT_POSITION_OFFSET,_loc1_.y);
         var _loc3_:Point = new Point(_loc1_.x + this.NEXT_POSITION_OFFSET,_loc1_.y);
         this.isoPoints.push(_loc1_,_loc2_,_loc3_);
      }
      
      public function calculate(param1:GalaxyWorldObjectVO) : void
      {
         var _loc3_:Point = null;
         GalaxyLayoutManager.getInstance().isoScreen.isoWorld.map.collisionMap.traceMap();
         var _loc2_:MovementComponent = param1.getComponent(MovementComponent.TYPE) as MovementComponent;
         if(this.isoPoints.length > 0)
         {
            _loc3_ = this.isoPoints.splice(0,1)[0];
            param1.x = _loc2_.x = _loc3_.x;
            param1.y = _loc2_.y = _loc3_.y;
         }
      }
      
      private function getFirstTileNotOnBuildingGround(param1:Number, param2:Number, param3:Number, param4:Number) : Point
      {
         while(this.layoutManager.isoScreen.isoWorld.map.collisionMap.isPointOnBuildingGround(new Point(param1,param2)))
         {
            param1 += param3;
            param2 += param4;
         }
         return new Point(param1,param2);
      }
      
      public function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
   }
}

