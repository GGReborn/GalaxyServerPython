package com.goodgamestudios.galaxy.world.objects.building.defense
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import flash.geom.Point;
   
   public class DefenseBuilding extends BasicBuilding
   {
      
      public function DefenseBuilding()
      {
         super();
         rotationSteps = 16;
      }
      
      override protected function objectMainBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         super.objectMainBitmapClipIsLoaded(param1);
         this.rotateDefence();
      }
      
      override protected function onValueObjectChange(param1:VisualVO) : void
      {
         super.onValueObjectChange(param1);
         this.rotateDefence();
      }
      
      private function rotateDefence() : void
      {
         var _loc1_:Point = new Point(204.5,212.5);
         var _loc2_:Point = new Point(x + buildingVO.width / 2,y + buildingVO.height / 2);
         var _loc3_:Number = objectRadian(_loc2_.x,_loc1_.x,_loc2_.y,_loc1_.y);
         rotate(_loc3_);
      }
      
      override public function startAllAnimations() : void
      {
      }
      
      override public function stopAllAnimations() : void
      {
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.TYPE_DEFENSE;
      }
   }
}

