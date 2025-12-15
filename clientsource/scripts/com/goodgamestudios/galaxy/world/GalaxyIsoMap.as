package com.goodgamestudios.galaxy.world
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.building.basic.HqBasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.rangecircle.BasicRangeCircle;
   import com.goodgamestudios.galaxy.world.objects.tube.MainTube;
   import com.goodgamestudios.galaxy.world.objects.tube.SecondaryTube;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.galaxy.world.vo.rangeCircle.BasicRangeCircleVO;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.isocore.IIsoWorld;
   import com.goodgamestudios.isocore.helper.IsoGraphicHelper;
   import com.goodgamestudios.isocore.map.IsoMap;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.vo.ground.BasicGroundVO;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class GalaxyIsoMap extends IsoMap
   {
      
      public function GalaxyIsoMap(param1:IIsoWorld)
      {
         super(param1);
      }
      
      override public function drawBuildingGroundAreas() : void
      {
         buildingGroundAreasAlpha = 0;
         buildingGroundAreasColor = 16777215;
         super.drawBuildingGroundAreas();
      }
      
      public function drawBuildingGrid() : void
      {
         var _loc2_:BasicGroundVO = null;
         var _loc3_:Point = null;
         var _loc4_:Sprite = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:IsoObject = null;
         MovieClipHelper.clearMovieClip(world.layerCollection.gridLayer);
         var _loc1_:Sprite = new Sprite();
         for each(_loc2_ in world.levelData.buildingGround)
         {
            _loc3_ = _grid.gridPosToPixelPos(new Point(_loc2_.x,_loc2_.y));
            _loc7_ = 0;
            while(_loc7_ < _loc2_.height)
            {
               _loc5_ = _loc3_.x - _loc7_ * world.map.grid.tileW + world.map.grid.tileW;
               _loc6_ = _loc3_.y + _loc7_ * world.map.grid.tileH / 2;
               _loc8_ = 0;
               while(_loc8_ < _loc2_.width)
               {
                  _loc9_ = world.objectCollection.getIsoObjectsByPointOverlapping(new Point(_loc2_.x + _loc8_,_loc2_.y + _loc7_))[0];
                  if(!(_loc9_ is MainTube) && !(_loc9_ is SecondaryTube) && !(_loc9_ is HqBasicBuilding))
                  {
                     _loc4_ = IsoGraphicHelper.getIsoGrid(0.2,1,1,world.map.grid.tileW,2122402,1);
                     _loc4_.x = _loc5_ + _loc8_ * _loc4_.width / 2;
                     _loc4_.y = _loc6_ + _loc8_ * _loc4_.height / 2;
                     _loc1_.addChild(_loc4_);
                  }
                  _loc8_++;
               }
               _loc7_++;
            }
         }
         _loc1_.alpha = 1;
         world.layerCollection.gridLayer.addChild(_loc1_);
      }
      
      public function removeBuildingGrid() : void
      {
         MovieClipHelper.clearMovieClip(world.layerCollection.gridLayer);
      }
      
      public function drawCircle(param1:GalaxyWorldObjectVO) : void
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc6_:LevelComponent = null;
         var _loc7_:WeaponComponent = null;
         var _loc2_:int = GalaxyModel.ammoData.getSelectedAmmoBaseId(param1.objectID);
         if(_loc2_ > 0)
         {
            _loc6_ = param1.getComponent(LevelComponent.TYPE) as LevelComponent;
            _loc3_ = GalaxyModel.ammoData.getAmmoFittingAmmoByBaseIdAndLevel(_loc2_,_loc6_.level);
         }
         else
         {
            _loc7_ = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
            _loc3_ = GalaxyModel.ammoData.getAmmoByWodID(_loc7_.ammos[0]);
         }
         var _loc4_:AmmoComponent = _loc3_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         var _loc5_:BasicRangeCircleVO = new BasicRangeCircleVO();
         _loc5_.x = param1.x;
         _loc5_.y = param1.y;
         _loc5_.range = _loc4_.range;
         world.addLevelElement(_loc5_);
      }
      
      public function removeCircle() : void
      {
         var _loc1_:BasicRangeCircle = null;
         for each(_loc1_ in world.objectCollection.getObjectsByGroup(BasicRangeCircleVO.GROUP))
         {
            world.removeVisualElement(_loc1_);
         }
      }
   }
}

