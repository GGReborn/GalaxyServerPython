package com.goodgamestudios.rendering.clipsource.concreteSources
{
   import com.goodgamestudios.rendering.clipsource.FlattenedImage;
   import com.goodgamestudios.rendering.clipsource.FrameStrip;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.display.BitmapData;
   import flash.utils.getQualifiedClassName;
   
   public class ContinueLoadingTexturePackerClipSource extends ExternalTexturePackerClipSource
   {
      
      protected var sourceBmp:BitmapData;
      
      public function ContinueLoadingTexturePackerClipSource()
      {
         super();
      }
      
      public function loadFrame(param1:int) : void
      {
         var _loc2_:FlattenedImage = _framesStrip.getFrame(param1 - 1);
         if(_loc2_ == null)
         {
            _framesStrip.setFrame(param1 - 1,renderSingleTile(this.sourceBmp,animData[param1 - 1]));
         }
      }
      
      override public function convertClass(param1:Class, param2:Vector.<ClipColor> = null, param3:uint = 0, param4:Boolean = false) : void
      {
         _colorData = param2;
         this.debugColor = param3;
         this.hasSubLayer = param4;
         _cacheId = getQualifiedClassName(sourceClass);
         this.sourceBmp = new sourceClass();
         this.convertTexturePackerContainer(this.sourceBmp);
      }
      
      override protected function convertTexturePackerContainer(param1:BitmapData) : FrameStrip
      {
         var _loc2_:int = 0;
         while(_loc2_ < animData.length)
         {
            _framesStrip.addFrame(null);
            _loc2_++;
         }
         return null;
      }
      
      public function cleanUpLoadingData() : void
      {
         if(this.sourceBmp)
         {
            this.sourceBmp.dispose();
            this.sourceBmp = null;
         }
         animData = null;
      }
   }
}

