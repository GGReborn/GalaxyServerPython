package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   public class StringComponentDecorator extends StringComponent
   {
      
      public var component:StringComponent;
      
      public function StringComponentDecorator(param1:StringComponent)
      {
         this.component = param1;
         super();
      }
      
      override public function get assetFileURL() : String
      {
         return this.component.assetFileURL;
      }
      
      override public function get assetId() : String
      {
         return this.component.assetId;
      }
      
      override public function set assetId(param1:String) : void
      {
         this.component.assetId = param1;
      }
      
      override public function getNameString() : String
      {
         return this.component.getNameString();
      }
      
      override public function getShortInfoString() : String
      {
         return this.component.getShortInfoString();
      }
      
      override public function getUgradeInfoString() : String
      {
         return this.component.getUgradeInfoString();
      }
      
      override public function set level(param1:int) : void
      {
         this.component.level = param1;
      }
      
      override public function get level() : int
      {
         return this.component.level;
      }
      
      override public function get objectClipClassName() : String
      {
         return this.component.objectClipClassName;
      }
      
      override public function set objectGroup(param1:String) : void
      {
         this.component.objectGroup = param1;
      }
      
      override public function get objectGroup() : String
      {
         return this.component.objectGroup;
      }
      
      override public function set objectName(param1:String) : void
      {
         this.component.objectName = param1;
      }
      
      override public function get objectName() : String
      {
         return this.component.objectName;
      }
      
      override public function set objectType(param1:String) : void
      {
         this.component.objectType = param1;
      }
      
      override public function get objectType() : String
      {
         return this.component.objectType;
      }
      
      override public function get textId() : String
      {
         return this.component.textId;
      }
      
      override public function set textId(param1:String) : void
      {
         this.component.textId = param1;
      }
      
      override public function get visClassName() : String
      {
         return this.component.visClassName;
      }
      
      override public function get getPreviewClipClassName() : String
      {
         return this.component.getPreviewClipClassName;
      }
   }
}

