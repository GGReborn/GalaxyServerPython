package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   
   public class PveHqBuildingStringComponent extends BuildingStringComponent
   {
      
      public function PveHqBuildingStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      override public function get getTexturePackerObjectClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "PVE_Level_" + component.level + "_Building";
      }
      
      override public function get getTexturePackerPreviewObjectClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "PVE_Preview_Level_" + component.level + "_Building";
      }
      
      override public function get texturePackerAssetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getTexturePackerObjectClipClassName);
      }
      
      override public function get texturePackerPreviewAssetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getTexturePackerPreviewObjectClipClassName);
      }
   }
}

