package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   
   public class DecorationBuildingStringComponent extends BuildingStringComponent
   {
      
      public function DecorationBuildingStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      override public function get getTexturePackerObjectClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "_" + component.assetId + "_" + component.objectGroup;
      }
      
      override public function get getTexturePackerPreviewObjectClipClassName() : String
      {
         return component.objectGroup + "_" + component.objectType + "_" + component.objectName + "_Preview_" + component.assetId + "_" + component.objectGroup;
      }
      
      override public function get texturePackerAssetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getTexturePackerObjectClipClassName);
      }
      
      override public function get texturePackerPreviewAssetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getTexturePackerPreviewObjectClipClassName);
      }
      
      override public function get getPreviewClipClassName() : String
      {
         return component.objectGroup + "UI_" + component.objectType + "_" + component.objectName + "_" + component.assetId + "_Building";
      }
   }
}

