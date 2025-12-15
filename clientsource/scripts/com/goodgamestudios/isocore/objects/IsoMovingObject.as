package com.goodgamestudios.isocore.objects
{
   import com.goodgamestudios.isocore.IsoWorld;
   import com.goodgamestudios.isocore.map.MotionDetectorController;
   import com.goodgamestudios.pathfinding.IPathfindingGoalCondition;
   import com.goodgamestudios.pathfinding.IPathfindingHeuristic;
   import com.goodgamestudios.pathfinding.IntPoint;
   import com.goodgamestudios.pathfinding.IntRectangle;
   import com.goodgamestudios.pathfinding.Pathfinder;
   import com.goodgamestudios.pathfinding.PathfindingGoalConditionTargetPoint;
   import com.goodgamestudios.pathfinding.PathfindingGoalConditionTargetRectAdjacent;
   import com.goodgamestudios.pathfinding.PathfindingGraph;
   import com.goodgamestudios.pathfinding.PathfindingHeuristicManhattan;
   import flash.geom.Point;
   
   public class IsoMovingObject extends IsoObject
   {
      
      public static const ANIM_STATUS_STAND:int = 0;
      
      public static const ANIM_STATUS_WALK:int = 1;
      
      public static const ANIM_STATUS_SETDIR:int = 2;
      
      public static const LOGIC_ACTION_STARTNEWSTEP:int = 100;
      
      public static const LOGIC_ACTION_ENDSTEP:int = 101;
      
      public static const LOGIC_ACTION_STARTPATH:int = 102;
      
      public static const LOGIC_ACTION_ENDPATH:int = 103;
      
      protected var _isMoving:Boolean = false;
      
      protected var _isWalkingPath:Boolean = false;
      
      protected var _isWalkingToObject:Boolean = false;
      
      private var _defaultSpeed:int = 40;
      
      protected var _speed:int = this._defaultSpeed;
      
      protected var _path:Vector.<IntPoint>;
      
      protected var _newIsoPos:Point;
      
      private var _isoDir:Point = new Point(1,1);
      
      private var _walkToPixelPos:Point;
      
      protected var _objRect:IntRectangle;
      
      protected var _currentEndPos:Point;
      
      public function IsoMovingObject()
      {
         super();
      }
      
      override public function update(param1:Number) : void
      {
         this.updateVisualRep(param1);
      }
      
      override protected function updateVisualRep(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(this._isMoving)
         {
            _loc2_ = param1 - lastVisualUpdate;
            this.move(_loc2_);
            this.checkStepEnd();
         }
      }
      
      private function move(param1:int) : void
      {
         var _loc2_:Number = this._speed * param1 / 1000;
         visualX += 2 * _loc2_ * this._isoDir.x;
         visualY += _loc2_ * this._isoDir.y;
      }
      
      public function clearPath() : void
      {
         this.setAniState(ANIM_STATUS_STAND);
         this._path = null;
         this._isWalkingPath = false;
         this._isWalkingToObject = false;
         this._isMoving = false;
      }
      
      protected function preparePath(param1:Vector.<IntPoint>, param2:Point = null) : Vector.<IntPoint>
      {
         var _loc3_:IntPoint = null;
         param1.pop();
         if(param2)
         {
            for each(_loc3_ in param1)
            {
               _loc3_.x += param2.x;
               _loc3_.y += param2.y;
            }
         }
         return param1;
      }
      
      public function startWalkPathAction() : void
      {
         this.startWalkPath();
      }
      
      public function startWalkPath() : void
      {
         var _loc1_:IntPoint = null;
         if(this._path)
         {
            _loc1_ = this._path[0];
            this._currentEndPos = new Point(_loc1_.x,_loc1_.y);
         }
         this.walkNextPathStep();
         this.setLogicState(LOGIC_ACTION_STARTPATH);
         this.setAniState(ANIM_STATUS_WALK);
      }
      
      protected function updateDir(param1:Point) : void
      {
         this._isoDir = this.dirToIsoDir(param1);
      }
      
      public function findPathToPos(param1:int, param2:int, param3:Point = null) : Pathfinder
      {
         if(!param3)
         {
            param3 = new Point(0,0);
         }
         var _loc4_:PathfindingGraph = PathfindingGraph.generateFromMap(world.map.walkMap);
         var _loc5_:uint = uint(_loc4_.getNodeIndexByPosition(isoGridPos.x - param3.x,isoGridPos.y - param3.y));
         var _loc6_:IPathfindingGoalCondition = new PathfindingGoalConditionTargetPoint(param1 - param3.x,param2 - param3.y);
         var _loc7_:IPathfindingHeuristic = new PathfindingHeuristicManhattan(param1 - param3.x,param2 - param3.y);
         var _loc8_:Pathfinder = new Pathfinder(_loc4_,_loc5_,_loc6_,_loc7_);
         _loc8_.solve();
         return _loc8_;
      }
      
      public function findPathToRect(param1:IntRectangle, param2:Point = null) : Pathfinder
      {
         if(!param2)
         {
            param2 = new Point(0,0);
         }
         var _loc3_:IntRectangle = new IntRectangle(param1.x - param2.x,param1.y - param2.y,param1.width,param1.height);
         var _loc4_:PathfindingGraph = PathfindingGraph.generateFromMap(world.map.walkMap);
         var _loc5_:uint = uint(_loc4_.getNodeIndexByPosition(isoGridPos.x - param2.x,isoGridPos.y - param2.y));
         var _loc6_:IPathfindingGoalCondition = new PathfindingGoalConditionTargetRectAdjacent(_loc3_);
         var _loc7_:IntPoint = _loc3_.center;
         var _loc8_:IPathfindingHeuristic = new PathfindingHeuristicManhattan(_loc7_.x,_loc7_.y);
         var _loc9_:Pathfinder = new Pathfinder(_loc4_,_loc5_,_loc6_,_loc8_);
         _loc9_.solve();
         return _loc9_;
      }
      
      public function findPathToObject(param1:IsoObject, param2:Point = null) : Pathfinder
      {
         if(!param2)
         {
            param2 = new Point(0,0);
         }
         var _loc3_:IntRectangle = IntRectangle.fromRectangle(param1.getRect());
         _loc3_.x -= param2.x;
         _loc3_.y -= param2.y;
         var _loc4_:PathfindingGraph = PathfindingGraph.generateFromMap(world.map.walkMap);
         var _loc5_:uint = uint(_loc4_.getNodeIndexByPosition(isoGridPos.x - param2.x,isoGridPos.y - param2.y));
         var _loc6_:IPathfindingGoalCondition = new PathfindingGoalConditionTargetRectAdjacent(_loc3_,false);
         var _loc7_:IntPoint = _loc3_.center;
         var _loc8_:IPathfindingHeuristic = new PathfindingHeuristicManhattan(_loc7_.x,_loc7_.y);
         var _loc9_:Pathfinder = new Pathfinder(_loc4_,_loc5_,_loc6_,_loc8_);
         _loc9_.solve();
         return _loc9_;
      }
      
      public function findPathToWalkableObject(param1:IsoObject, param2:Point = null) : Pathfinder
      {
         return this.findPathToRect(IntRectangle.fromRectangle(param1.getRect()),param2);
      }
      
      public function findPathToWalkableObjectCenter(param1:IsoObject, param2:Point = null) : Pathfinder
      {
         var _loc3_:IntPoint = IntRectangle.fromRectangle(param1.getRect()).center;
         return this.findPathToPos(_loc3_.x,_loc3_.y,param2);
      }
      
      public function walkToObject(param1:IsoObject) : void
      {
         var _loc2_:Pathfinder = null;
         if(!this._isWalkingPath)
         {
            _loc2_ = this.findPathToObject(param1);
            if(_loc2_.solved)
            {
               this.walkToObjectAlongPath(this.preparePath(_loc2_.getPath()),param1);
            }
         }
      }
      
      public function walkToObjectAlongPath(param1:Vector.<IntPoint>, param2:IsoObject = null) : void
      {
         if(param2 != null)
         {
            this._objRect = IntRectangle.fromRectangle(param2.getRect());
         }
         if(param1.length > 0)
         {
            this._path = param1;
            this._isWalkingPath = true;
            this._isWalkingToObject = true;
            this.startWalkPathAction();
         }
         else
         {
            this._path = null;
            this.turnToObject();
            this.setAniState(ANIM_STATUS_STAND);
            this.reachedObjectAction();
         }
      }
      
      private function turnToObject() : void
      {
         var _loc1_:Point = null;
         if(this._objRect)
         {
            _loc1_ = new Point();
            if(isoGridPos.x < this._objRect.left)
            {
               _loc1_.x = 1;
            }
            else if(isoGridPos.x >= this._objRect.right)
            {
               _loc1_.x = -1;
            }
            if(isoGridPos.y < this._objRect.top)
            {
               _loc1_.y = 1;
            }
            else if(isoGridPos.y >= this._objRect.bottom)
            {
               _loc1_.y = -1;
            }
            this.updateDir(_loc1_);
         }
      }
      
      public function walkToFreePos(param1:Point) : Boolean
      {
         var _loc3_:Pathfinder = null;
         var _loc2_:Boolean = false;
         if(!this._isWalkingPath && !param1.equals(isoGridPos))
         {
            this._objRect = null;
            _loc3_ = this.findPathToPos(param1.x,param1.y,this.worldoffset);
            if(_loc3_.solved)
            {
               this.walkToFreePosAlongPath(this.preparePath(_loc3_.getPath(),this.worldoffset));
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function walkToFreePosAlongPath(param1:Vector.<IntPoint>) : void
      {
         this._path = param1;
         this._isWalkingPath = true;
         this.startWalkPathAction();
      }
      
      public function walkToRect(param1:IntRectangle) : void
      {
         var _loc2_:Pathfinder = null;
         if(!this._isWalkingPath)
         {
            this._objRect = null;
            _loc2_ = this.findPathToRect(param1,this.worldoffset);
            if(_loc2_.solved)
            {
               this._objRect = param1;
               this.walkToObjectAlongPath(this.preparePath(_loc2_.getPath(),this.worldoffset));
            }
         }
      }
      
      private function walkNextPathStep() : void
      {
         var _loc2_:Point = null;
         if(this._path.length == 1)
         {
            this.lastStepAction();
         }
         var _loc1_:IntPoint = this._path.pop();
         if(_loc1_)
         {
            _loc2_ = new Point(_loc1_.x - isoGridPos.x,_loc1_.y - isoGridPos.y);
            this.startStep(_loc2_);
            this._isMoving = true;
         }
         else
         {
            this._isWalkingPath = false;
            this.setAniState(ANIM_STATUS_STAND);
            if(this._isWalkingToObject)
            {
               this._isWalkingToObject = false;
               this.turnToObject();
               this.setAniState(ANIM_STATUS_STAND);
               this._objRect = null;
               this.reachedObjectAction();
            }
            else
            {
               this.reachedPosAction();
            }
            this.setLogicState(LOGIC_ACTION_ENDPATH);
         }
         this.zSort();
      }
      
      protected function startStep(param1:Point) : void
      {
         if(this._isMoving)
         {
            return;
         }
         this.setLogicState(LOGIC_ACTION_STARTNEWSTEP);
         this._isMoving = true;
         this.updateDir(param1);
         this._newIsoPos = isoGridPos.add(param1);
         MotionDetectorController.checkAlarm(isoGridPos,this._newIsoPos);
         this._walkToPixelPos = world.map.grid.gridPosToPixelPos(this._newIsoPos);
         this.zSort();
      }
      
      private function checkStepEnd() : void
      {
         var _loc2_:Point = null;
         var _loc1_:Number = (this._walkToPixelPos.x - visualX) * this._isoDir.x;
         if(_loc1_ < 0)
         {
            this._isMoving = false;
            isoGridPos = this._newIsoPos.clone();
            _loc2_ = world.map.grid.gridPosToPixelPos(isoGridPos);
            visualX = _loc2_.x;
            visualY = _loc2_.y;
            this.zSort();
            this.setLogicState(LOGIC_ACTION_ENDSTEP);
            if(this._isWalkingPath)
            {
               this.walkNextPathStep();
            }
         }
      }
      
      private function zSort() : void
      {
         (world as IsoWorld).isoZSortObjectSignal.signal(this);
      }
      
      private function dirToIsoDir(param1:Point) : Point
      {
         return new Point(param1.x - param1.y,param1.x + param1.y);
      }
      
      public function setAniState(param1:int) : void
      {
      }
      
      protected function setLogicState(param1:int) : void
      {
      }
      
      public function reachedObjectAction() : void
      {
      }
      
      public function reachedPosAction() : void
      {
      }
      
      public function lastStepAction() : void
      {
      }
      
      protected function get worldoffset() : Point
      {
         return world.map.grid.getTopLeftGridPoint();
      }
      
      public function get isoDir() : Point
      {
         return this._isoDir;
      }
      
      public function set isoDir(param1:Point) : void
      {
         this._isoDir = param1;
      }
      
      public function get isMoving() : Boolean
      {
         return this._isMoving;
      }
   }
}

