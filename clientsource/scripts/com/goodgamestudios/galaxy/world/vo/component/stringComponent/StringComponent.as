package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class StringComponent extends AComponent
   {
      
      public static const TYPE:String = "STRING";
      
      private var _objectName:String;
      
      private var _objectGroup:String;
      
      private var _objectType:String;
      
      private var _textId:String;
      
      private var _assetId:String;
      
      private var _level:int;
      
      public function StringComponent()
      {
         super();
         type = TYPE;
      }
      
      public function getNameString() : String
      {
         return GalaxyModel.languageData.getTextById(this.objectName.toLowerCase() + "_name");
      }
      
      public function getShortInfoString() : String
      {
         return GalaxyModel.languageData.getTextById(this.objectName.toLowerCase() + "_short_info");
      }
      
      public function getUgradeInfoString() : String
      {
         return GalaxyModel.languageData.getTextById(this.objectName.toLowerCase() + "_upgrade_info");
      }
      
      public function get visClassName() : String
      {
         if(this.objectName == "-")
         {
            return this.objectName + "_" + this.objectGroup;
         }
         return this.objectName + "_" + this.objectType + "_" + this.objectGroup;
      }
      
      public function get objectClipClassName() : String
      {
         return this.visClassName + "_Level_" + this.level;
      }
      
      public function get getTexturePackerObjectClipClassName() : String
      {
         return this.objectGroup + "_" + this.objectType + "_" + this.objectName + "_Level_" + this.level + "_" + this.objectGroup;
      }
      
      public function get getTexturePackerPreviewObjectClipClassName() : String
      {
         return this.objectGroup + "_" + this.objectType + "_" + this.objectName + "_Preview_Level_" + this.level + "_" + this.objectGroup;
      }
      
      public function get texturePackerAssetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getTexturePackerObjectClipClassName);
      }
      
      public function get texturePackerPreviewAssetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.getTexturePackerPreviewObjectClipClassName);
      }
      
      public function get getPreviewClipClassName() : String
      {
         return null;
      }
      
      public function get assetFileURL() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.objectClipClassName);
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set objectType(param1:String) : void
      {
         this._objectType = param1;
      }
      
      public function set objectGroup(param1:String) : void
      {
         this._objectGroup = param1;
      }
      
      public function set objectName(param1:String) : void
      {
         this._objectName = param1;
      }
      
      public function get objectName() : String
      {
         return this._objectName;
      }
      
      public function get objectGroup() : String
      {
         return this._objectGroup;
      }
      
      public function get objectType() : String
      {
         return this._objectType;
      }
      
      public function get textId() : String
      {
         return this._textId;
      }
      
      public function set textId(param1:String) : void
      {
         this._textId = param1;
      }
      
      public function get assetId() : String
      {
         return this._assetId;
      }
      
      public function set assetId(param1:String) : void
      {
         this._assetId = param1;
      }
   }
}

