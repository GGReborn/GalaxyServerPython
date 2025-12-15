package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.InfoTooltipBuilding;
   
   public class BuildingStringComponent extends StringComponentDecorator
   {
      
      public function BuildingStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      public function get getTexturePackerTubeFrontClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "_Level_" + component.level + "_TubeFront";
      }
      
      public function get getTexturePackerTubeBackClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "_Level_" + component.level + "_TubeBack";
      }
      
      public function get getInfoToolTipName() : String
      {
         return InfoTooltipBuilding.NAME;
      }
      
      override public function get getPreviewClipClassName() : String
      {
         return component.objectGroup + "UI_" + component.objectType + "_" + component.objectName + "_" + component.level;
      }
   }
}

