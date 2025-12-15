package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   public class AnimatedBuildingStringComponent extends BuildingStringComponent
   {
      
      public function AnimatedBuildingStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      override public function get getTexturePackerObjectClipClassName() : String
      {
         return objectGroup + "_" + objectType + "_" + objectName + "_Animated_Level_" + level + "_" + objectGroup;
      }
      
      override public function get getTexturePackerPreviewObjectClipClassName() : String
      {
         return objectGroup + "_" + objectType + "_" + objectName + "_Animated_Preview_Level_" + level + "_" + objectGroup;
      }
      
      override public function get getTexturePackerTubeFrontClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "_Animated_Level_" + component.level + "_TubeFront";
      }
      
      override public function get getTexturePackerTubeBackClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "_Animated_Level_" + component.level + "_TubeBack";
      }
   }
}

