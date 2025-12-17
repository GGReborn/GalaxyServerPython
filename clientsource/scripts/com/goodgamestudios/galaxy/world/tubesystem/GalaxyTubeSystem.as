package com.goodgamestudios.galaxy.world.tubesystem
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.decoration.DecorationBuilding;
   import com.goodgamestudios.galaxy.world.objects.tube.BuildingTube;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ConnectionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HqComponent;
   import com.goodgamestudios.galaxy.world.vo.component.InteractiveAnimationComponent;
   import com.goodgamestudios.galaxy.world.vo.tube.BasicTubeVO;
   import com.goodgamestudios.galaxy.world.vo.tube.BuildingTubeVO;
   import com.goodgamestudios.galaxy.world.vo.tube.MainTubeVO;
   import com.goodgamestudios.galaxy.world.vo.tube.SecondaryTubeVO;
   import com.goodgamestudios.isocore.VisualElement;
   import com.goodgamestudios.isocore.vo.ground.BasicGroundVO;
   import com.goodgamestudios.math.MathBase;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class GalaxyTubeSystem
   {
      
      public static const HQ_WIDTH_OFFSET:int = 2;
      
      private static const VERTICAL_LEFT_TUBE_ONE_X:int = 186;
      
      private static const VERTICAL_LEFT_TUBE_TWO_X:int = 195;
      
      public static const VERTICAL_HQ_TUBE_X:int = 204;
      
      private static const VERTICAL_RIGHT_TUBE_ONE_X:int = 213;
      
      private static const VERTICAL_RIGHT_TUBE_TWO_X:int = 222;
      
      public static const VERTICAL_TUBE_LIST:Array = [VERTICAL_LEFT_TUBE_ONE_X,VERTICAL_LEFT_TUBE_TWO_X,VERTICAL_HQ_TUBE_X,VERTICAL_RIGHT_TUBE_ONE_X,VERTICAL_RIGHT_TUBE_TWO_X];
      
      public static const HORIZONTALLY_TUBE_Y:int = 212;
      
      public static const END_TO_LEFT_SIZE_1:String = "Tube_Main_End_To_Left_Size_1_Tube";
      
      public static const END_TO_RIGHT_SIZE_1:String = "Tube_Main_End_To_Right_Size_1_Tube";
      
      public static const TUBE_STOP_TO_LEFT_SIZE_1_TUBE:String = "Tube_Stop_To_Left";
      
      public static const TUBE_STOP_TO_RIGHT_SIZE_1_TUBE:String = "Tube_Stop_To_Right_Size_1_Tube";
      
      private var world:GalaxyIsoWorld;
      
      private const BASE_GRID_POS_LEFT:int = 200;
      
      private const BASE_GRID_POS_RIGHT:int = 209;
      
      private const MIN_GRID_POS_LEFT:int = 182;
      
      private const MAX_GRID_POS_RIGHT:int = 226;
      
      private const MIN_GRID_POS_TOP:int = 190;
      
      private const MAX_GRID_POS_BOTTOM:int = 235;
      
      private const WITHOUT_CONNECTION_SIZE_1:String = "Tube_Main_Without_Connection_Size_1_Tube";
      
      private const WITHOUT_CONNECTION_SIZE_2:String = "Tube_Main_Without_Connection_Size_2_Tube";
      
      private const WITHOUT_CONNECTION_SIZE_3:String = "Tube_Main_Without_Connection_Size_3_Tube";
      
      private const WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1:String = "Tube_Main_With_Connection_To_Both_Sides_Size_1_Tube";
      
      private const TUBE_SECONDARY:String = "Tube_Secondary_";
      
      private const TO_RIGHT:String = "_To_Right";
      
      private const TO_LEFT:String = "_To_Left";
      
      private const EXPANSION_ID_0:int = 0;
      
      private const EXPANSION_ID_1:int = 1;
      
      private const EXPANSION_ID_2:int = 2;
      
      private const EXPANSION_ID_3:int = 3;
      
      private const EXPANSION_ID_4:int = 4;
      
      private const EXPANSION_ID_5:int = 5;
      
      private const EXPANSION_ID_6:int = 6;
      
      private const EXPANSION_ID_7:int = 7;
      
      private const EXPANSION_ID_8:int = 8;
      
      private const EXPANSION_ID_9:int = 9;
      
      private const EXPANSION_ID_10:int = 10;
      
      private const EXPANSION_ID_11:int = 11;
      
      private const EXPANSION_ID_12:int = 12;
      
      private const EXPANSION_ID_13:int = 13;
      
      public function GalaxyTubeSystem(param1:GalaxyIsoWorld)
      {
         super();
         this.world = param1;
      }
      
      public function createTubes() : void
      {
         this.world.removeAllObjectsByGroup(GalaxyWorldObjectCreator.GROUP_TUBE);
         this.createBuildingTubes();
         this.createMainTubes();
         this.createSecondaryTubes();
      }
      
      public function createBuildingTubes() : void
      {
         var _loc2_:BasicBuilding = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:BuildingTubeVO = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:ConnectionComponent = null;
         var _loc11_:* = false;
         var _loc12_:Rectangle = null;
         var _loc13_:Boolean = false;
         var _loc14_:int = 0;
         var _loc1_:Array = this.world.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_BUILDING);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = _loc2_.buildingVO;
            if(!(Boolean(_loc3_.getComponent(HqComponent.TYPE)) || _loc2_ is DecorationBuilding))
            {
               _loc4_ = new BuildingTubeVO();
               this.addInteractiveAnimationComponent(_loc4_);
               _loc7_ = int.MAX_VALUE;
               _loc9_ = 0;
               while(_loc9_ < VERTICAL_TUBE_LIST.length)
               {
                  _loc8_ = int(VERTICAL_TUBE_LIST[_loc9_]);
                  _loc14_ = _loc2_.x + Math.round(_loc3_.width / 2);
                  if(_loc8_ < _loc14_)
                  {
                     _loc6_ = _loc14_ - _loc8_;
                  }
                  else
                  {
                     _loc6_ = _loc8_ - _loc14_;
                  }
                  if(_loc6_ < _loc7_)
                  {
                     _loc7_ = _loc6_;
                     _loc5_ = _loc8_;
                  }
                  _loc9_++;
               }
               _loc10_ = _loc3_.getComponent(ConnectionComponent.TYPE) as ConnectionComponent;
               _loc11_ = _loc5_ < _loc2_.x;
               _loc4_.height = 1;
               _loc4_.betweenTiles = !MathBase.isOdd(_loc3_.height);
               _loc4_.directionLeft = _loc10_.directionLeft = _loc11_;
               if(_loc11_)
               {
                  _loc10_.isConnected = !(this.world.objectCollection.getIsoObjectsByPointOverlapping(new Point(_loc3_.isoPos.x - 1,_loc3_.isoPos.y))[0] is BasicBuilding);
                  _loc4_.width = _loc2_.x - 1 - _loc5_;
                  _loc4_.x = _loc5_ + 1;
                  _loc4_.y = _loc2_.y - 1 + Math.floor(_loc3_.height / 2);
               }
               else
               {
                  _loc10_.isConnected = !(this.world.objectCollection.getIsoObjectsByPointOverlapping(new Point(_loc3_.isoPos.x + _loc3_.width,_loc3_.isoPos.y))[0] is BasicBuilding);
                  _loc4_.width = _loc5_ - (_loc2_.x + _loc3_.width);
                  _loc4_.x = _loc3_.width + _loc2_.x;
                  _loc4_.y = _loc2_.y - 1 + Math.floor(_loc3_.height / 2);
               }
               _loc10_.connectedDirectly = _loc4_.directly = _loc4_.width == 0;
               _loc12_ = new Rectangle(_loc4_.x,_loc4_.y,_loc4_.getRotatedWidth(),_loc4_.getRotatedHeight());
               _loc13_ = this.world.map.collisionMap.isAreaFree(_loc12_);
               _loc10_.isConnected = _loc13_;
               _loc3_.dispatchValueObjectChangeSignal(null);
               if(this.world.worldState != GalaxyIsoWorld.WORLDSTATE_DECOMODE)
               {
                  if(_loc4_.width > 0 && _loc13_)
                  {
                     this.world.addLevelElement(_loc4_);
                  }
               }
            }
         }
      }
      
      private function createSecondaryTubes() : void
      {
         var _loc3_:Point = null;
         var _loc4_:SecondaryTubeVO = null;
         var _loc5_:Point = null;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc1_:Vector.<Point> = new Vector.<Point>();
         _loc1_.push(new Point(VERTICAL_LEFT_TUBE_TWO_X,HORIZONTALLY_TUBE_Y));
         _loc1_.push(new Point(VERTICAL_RIGHT_TUBE_ONE_X,HORIZONTALLY_TUBE_Y));
         _loc1_.push(new Point(VERTICAL_LEFT_TUBE_ONE_X,HORIZONTALLY_TUBE_Y));
         _loc1_.push(new Point(VERTICAL_RIGHT_TUBE_TWO_X,HORIZONTALLY_TUBE_Y));
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_];
            if(this.world.map.grid.isPointOnBuildingGround(_loc3_))
            {
               _loc5_ = new Point(_loc3_.x,_loc3_.y - 1);
               _loc10_ = 0;
               while(this.world.map.grid.isPointOnBuildingGround(_loc5_))
               {
                  --_loc5_.y;
                  _loc10_ += 1;
               }
               _loc11_ = _loc5_.y + 1;
               _loc12_ = 0;
               while(_loc12_ < _loc10_)
               {
                  _loc4_ = new SecondaryTubeVO();
                  _loc4_.fromTop = true;
                  this.addInteractiveAnimationComponent(_loc4_);
                  _loc4_.width = 1;
                  _loc4_.x = _loc3_.x;
                  _loc4_.y = _loc11_;
                  if(_loc12_ == 0)
                  {
                     _loc6_ = this.expansionStep > 2 && this.expansionStep < 7 && _loc4_.y > this.MIN_GRID_POS_TOP;
                     _loc8_ = this.expansionStep > 10 && _loc4_.y > this.MIN_GRID_POS_TOP;
                     _loc4_.hasExpandButton = _loc2_ <= 1 && _loc6_ || _loc2_ > 1 && _loc8_;
                     _loc4_.expandGroundPreviewId = BasicTubeVO.PREVIEW_ID_BIG;
                     _loc4_.buttonPosition = BasicTubeVO.POSITION_TOP;
                     if(_loc2_ == 0)
                     {
                        _loc4_.id = this.EXPANSION_ID_2;
                     }
                     if(_loc2_ == 1)
                     {
                        _loc4_.id = this.EXPANSION_ID_3;
                     }
                     if(_loc2_ == 2)
                     {
                        _loc4_.id = this.EXPANSION_ID_10;
                     }
                     if(_loc2_ == 3)
                     {
                        _loc4_.id = this.EXPANSION_ID_11;
                     }
                  }
                  _loc12_ = this.createSecondaryTubeClassNameAndHeight(_loc12_,_loc10_,_loc4_);
                  _loc11_ += _loc4_.height;
                  this.world.addLevelElement(_loc4_);
                  _loc12_ += 0;
               }
               _loc5_ = new Point(_loc3_.x,_loc3_.y + 1);
               _loc10_ = 0;
               while(this.world.map.grid.isPointOnBuildingGround(_loc5_))
               {
                  _loc5_.y += 1;
                  _loc10_ += 1;
               }
               _loc11_ = _loc3_.y + 1;
               _loc12_ = 0;
               while(_loc12_ < _loc10_)
               {
                  _loc4_ = new SecondaryTubeVO();
                  this.addInteractiveAnimationComponent(_loc4_);
                  _loc4_.directly = true;
                  _loc4_.width = 1;
                  _loc4_.x = _loc3_.x;
                  _loc4_.y = _loc11_;
                  if(_loc12_ == _loc10_ - 1)
                  {
                     _loc7_ = this.expansionStep > 2 && this.expansionStep < 7 && _loc4_.y + _loc10_ + 1 < this.MAX_GRID_POS_BOTTOM;
                     _loc9_ = this.expansionStep > 10 && _loc4_.y + _loc10_ + 1 < this.MAX_GRID_POS_BOTTOM;
                     _loc4_.hasExpandButton = _loc2_ <= 1 && _loc7_ || _loc2_ > 1 && _loc9_;
                     _loc4_.expandGroundPreviewId = BasicTubeVO.PREVIEW_ID_BIG;
                     _loc4_.buttonPosition = BasicTubeVO.POSITION_BOTTOM;
                     if(_loc2_ == 0)
                     {
                        _loc4_.id = this.EXPANSION_ID_5;
                     }
                     if(_loc2_ == 1)
                     {
                        _loc4_.id = this.EXPANSION_ID_4;
                     }
                     if(_loc2_ == 2)
                     {
                        _loc4_.id = this.EXPANSION_ID_13;
                     }
                     if(_loc2_ == 3)
                     {
                        _loc4_.id = this.EXPANSION_ID_12;
                     }
                  }
                  _loc12_ = this.createSecondaryTubeClassNameAndHeight(_loc12_,_loc10_,_loc4_);
                  _loc11_ += _loc4_.height;
                  this.world.addLevelElement(_loc4_);
                  _loc12_ += 0;
               }
            }
            _loc2_++;
         }
      }
      
      private function createMainTubes() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:BasicGroundVO = null;
         var _loc6_:BasicTubeVO = null;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Dictionary = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         for each(_loc5_ in this.world.levelData.buildingGround)
         {
            if(this.expansionStep <= 2 && this.world.map.grid.gridRect.left == this.BASE_GRID_POS_LEFT || this.expansionStep > 8 && this.world.map.grid.gridRect.left > this.MIN_GRID_POS_LEFT)
            {
               _loc1_ = true;
            }
            if(this.expansionStep <= 2 && this.world.map.grid.gridRect.right == this.BASE_GRID_POS_RIGHT || this.expansionStep > 8 && this.world.map.grid.gridRect.right < this.MAX_GRID_POS_RIGHT)
            {
               _loc2_ = true;
            }
            if(this.expansionStep == 8)
            {
               _loc3_ = true;
            }
            if(this.expansionStep == 7)
            {
               _loc4_ = true;
            }
         }
         _loc11_ = new Dictionary();
         _loc11_["200_2"] = [END_TO_LEFT_SIZE_1,TUBE_STOP_TO_RIGHT_SIZE_1_TUBE];
         _loc11_["191_11"] = [END_TO_LEFT_SIZE_1,this.WITHOUT_CONNECTION_SIZE_3,this.WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1,TUBE_STOP_TO_RIGHT_SIZE_1_TUBE,this.WITHOUT_CONNECTION_SIZE_2,this.WITHOUT_CONNECTION_SIZE_3];
         _loc11_["182_20"] = [END_TO_LEFT_SIZE_1,this.WITHOUT_CONNECTION_SIZE_3,this.WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1,this.WITHOUT_CONNECTION_SIZE_2,this.WITHOUT_CONNECTION_SIZE_3,this.WITHOUT_CONNECTION_SIZE_3,this.WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1,this.WITHOUT_CONNECTION_SIZE_1,TUBE_STOP_TO_RIGHT_SIZE_1_TUBE,this.WITHOUT_CONNECTION_SIZE_3,this.WITHOUT_CONNECTION_SIZE_1];
         _loc11_["207_2"] = [TUBE_STOP_TO_RIGHT_SIZE_1_TUBE,END_TO_RIGHT_SIZE_1];
         _loc11_["207_11"] = [TUBE_STOP_TO_RIGHT_SIZE_1_TUBE,this.WITHOUT_CONNECTION_SIZE_2,this.WITHOUT_CONNECTION_SIZE_3,this.WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1,this.WITHOUT_CONNECTION_SIZE_3,END_TO_RIGHT_SIZE_1];
         _loc11_["207_20"] = [this.WITHOUT_CONNECTION_SIZE_3,this.WITHOUT_CONNECTION_SIZE_3,this.WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1,this.WITHOUT_CONNECTION_SIZE_1,TUBE_STOP_TO_RIGHT_SIZE_1_TUBE,this.WITHOUT_CONNECTION_SIZE_3,this.WITHOUT_CONNECTION_SIZE_3,this.WITH_CONNECTION_TO_BOTH_SIDES_SIZE_1,this.WITHOUT_CONNECTION_SIZE_2,this.WITHOUT_CONNECTION_SIZE_1,END_TO_RIGHT_SIZE_1];
         _loc8_ = this.world.map.grid.gridRect.left;
         _loc9_ = VERTICAL_HQ_TUBE_X - HQ_WIDTH_OFFSET - this.world.map.grid.gridRect.left;
         _loc12_ = _loc11_[_loc8_ + "_" + _loc9_] as Array;
         _loc7_ = 0;
         while(_loc7_ < _loc12_.length)
         {
            _loc6_ = new MainTubeVO();
            this.addInteractiveAnimationComponent(_loc6_);
            _loc10_ = _loc12_[_loc7_];
            _loc6_.tubeClipClassName = _loc10_;
            _loc6_.width = int(_loc10_.charAt(_loc10_.indexOf("_Tube") - 1));
            _loc6_.height = 1;
            _loc6_.x = _loc8_;
            _loc6_.y = HORIZONTALLY_TUBE_Y;
            _loc8_ += _loc6_.width;
            if(_loc7_ == 0)
            {
               _loc6_.hasExpandButton = _loc1_;
               _loc6_.expandGroundPreviewId = BasicTubeVO.PREVIEW_ID_MIDDLE;
               _loc6_.buttonPosition = BasicTubeVO.POSITION_LEFT;
            }
            if(this.expansionStep <= 2)
            {
               _loc6_.id = this.EXPANSION_ID_0;
            }
            else
            {
               _loc6_.id = this.EXPANSION_ID_8;
            }
            if(_loc10_ == TUBE_STOP_TO_RIGHT_SIZE_1_TUBE)
            {
               _loc6_.isBusStation = true;
            }
            this.world.addLevelElement(_loc6_);
            _loc7_++;
         }
         _loc8_ = VERTICAL_HQ_TUBE_X + HQ_WIDTH_OFFSET + 1;
         _loc9_ = this.world.map.grid.gridRect.right - (VERTICAL_HQ_TUBE_X + HQ_WIDTH_OFFSET + 1);
         _loc12_ = _loc11_[_loc8_ + "_" + _loc9_] as Array;
         _loc7_ = 0;
         while(_loc7_ < _loc12_.length)
         {
            _loc6_ = new MainTubeVO();
            this.addInteractiveAnimationComponent(_loc6_);
            _loc10_ = _loc12_[_loc7_];
            _loc6_.tubeClipClassName = _loc10_;
            _loc6_.width = int(_loc10_.charAt(_loc10_.indexOf("_Tube") - 1));
            _loc6_.height = 1;
            _loc6_.x = _loc8_;
            _loc6_.y = HORIZONTALLY_TUBE_Y;
            _loc8_ += _loc6_.width;
            if(_loc7_ == _loc12_.length - 1)
            {
               _loc6_.hasExpandButton = _loc2_;
               _loc6_.expandGroundPreviewId = BasicTubeVO.PREVIEW_ID_MIDDLE;
               _loc6_.buttonPosition = BasicTubeVO.POSITION_RIGHT;
            }
            if(this.expansionStep <= 2)
            {
               _loc6_.id = this.EXPANSION_ID_1;
            }
            else
            {
               _loc6_.id = this.EXPANSION_ID_9;
            }
            if(_loc10_ == TUBE_STOP_TO_RIGHT_SIZE_1_TUBE)
            {
               _loc6_.isBusStation = true;
            }
            this.world.addLevelElement(_loc6_);
            _loc7_++;
         }
         if(this.expansionStep >= 9)
         {
            _loc13_ = HORIZONTALLY_TUBE_Y - HQ_WIDTH_OFFSET - this.world.map.grid.gridRect.top;
            _loc14_ = this.world.map.grid.gridRect.top;
         }
         else
         {
            _loc14_ = 200;
            _loc13_ = HORIZONTALLY_TUBE_Y - HQ_WIDTH_OFFSET - _loc14_;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc13_)
         {
            _loc6_ = new SecondaryTubeVO();
            this.addInteractiveAnimationComponent(_loc6_);
            _loc6_.width = 1;
            (_loc6_ as SecondaryTubeVO).fromTop = true;
            if(_loc7_ == 0)
            {
               _loc6_.hasExpandButton = _loc3_;
               _loc6_.expandGroundPreviewId = BasicTubeVO.PREVIEW_ID_SMALL;
               _loc6_.buttonPosition = BasicTubeVO.POSITION_TOP;
               _loc6_.id = this.EXPANSION_ID_6;
            }
            _loc7_ = this.createSecondaryTubeClassNameAndHeight(_loc7_,_loc13_,_loc6_ as SecondaryTubeVO);
            _loc6_.x = VERTICAL_HQ_TUBE_X;
            _loc6_.y = _loc14_;
            _loc14_ += _loc6_.height;
            this.world.addLevelElement(_loc6_);
            _loc7_ += 0;
         }
         _loc14_ = HORIZONTALLY_TUBE_Y + HQ_WIDTH_OFFSET + 1;
         if(this.expansionStep >= 8)
         {
            _loc13_ = this.world.map.grid.gridRect.bottom - _loc14_;
         }
         else
         {
            _loc13_ = 225 - _loc14_;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc13_)
         {
            _loc6_ = new SecondaryTubeVO();
            this.addInteractiveAnimationComponent(_loc6_);
            _loc6_.width = 1;
            if(_loc7_ == _loc13_ - 1)
            {
               _loc6_.hasExpandButton = _loc4_;
               _loc6_.expandGroundPreviewId = BasicTubeVO.PREVIEW_ID_SMALL;
               _loc6_.buttonPosition = BasicTubeVO.POSITION_BOTTOM;
               _loc6_.id = this.EXPANSION_ID_7;
            }
            _loc7_ = this.createSecondaryTubeClassNameAndHeight(_loc7_,_loc13_,_loc6_ as SecondaryTubeVO);
            _loc6_.x = VERTICAL_HQ_TUBE_X;
            _loc6_.y = _loc14_;
            _loc14_ += _loc6_.height;
            this.world.addLevelElement(_loc6_);
            _loc7_ += 0;
         }
      }
      
      private function createSecondaryTubeClassNameAndHeight(param1:int, param2:int, param3:SecondaryTubeVO) : int
      {
         var _loc4_:int = 1;
         var _loc5_:String = this.TUBE_SECONDARY;
         if(param1 == 0 && param3.fromTop)
         {
            _loc5_ += BasicTubeVO.END + this.TO_RIGHT;
         }
         else if(param1 == param2 - 1 && !param3.fromTop)
         {
            _loc5_ += BasicTubeVO.END + this.TO_LEFT;
         }
         else if(param2 - param1 <= 2)
         {
            _loc5_ += BasicTubeVO.WITHOUT_CONNECTION;
         }
         else if(param2 - param1 == 3)
         {
            _loc5_ += BasicTubeVO.WITHOUT_CONNECTION;
            _loc4_ = 2;
         }
         else
         {
            _loc5_ += BasicTubeVO.WITHOUT_CONNECTION;
            _loc4_ = MathBase.random(1,Math.min(3,param2 - param1));
            if(_loc4_ == 1 && GalaxyModel.movingData.createNewStopForSecondary)
            {
               _loc5_ = TUBE_STOP_TO_LEFT_SIZE_1_TUBE;
               param3.isBusStation = true;
               ++GalaxyModel.movingData.countBusStations;
            }
         }
         _loc5_ += "_Size_" + _loc4_ + "_Tube";
         param3.height = _loc4_;
         param3.tubeClipClassName = _loc5_;
         return int(param1 + _loc4_);
      }
      
      public function addBuildingTubes() : void
      {
         this.removeBuildingTubes();
         this.createBuildingTubes();
      }
      
      public function removeBuildingTubes() : void
      {
         var _loc3_:BasicTube = null;
         var _loc4_:VisualElement = null;
         var _loc1_:Array = this.world.objectCollection.getObjectsByGroup(GalaxyWorldObjectCreator.GROUP_TUBE);
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ is BuildingTube)
            {
               _loc2_.push(_loc3_);
            }
         }
         for each(_loc4_ in _loc2_)
         {
            this.world.removeVisualElement(_loc4_);
         }
      }
      
      public function dispose() : void
      {
         this.removeBuildingTubes();
      }
      
      private function addInteractiveAnimationComponent(param1:BasicTubeVO) : void
      {
         var _loc2_:InteractiveAnimationComponent = new InteractiveAnimationComponent();
         _loc2_.frameRate = 1;
         _loc2_.isInteractive = false;
         _loc2_.scriptAnimationDelayInMS = 0;
         param1.addComponent(_loc2_,true);
      }
      
      private function get expansionStep() : int
      {
         return this.world.levelData.buildingGround.length;
      }
   }
}

