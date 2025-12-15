package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.DisplayObjectClipSource;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import com.goodgamestudios.rendering.container.IClipContainer;
   import flash.display.DisplayObjectContainer;
   
   public class BitmapClipLoaderHelper
   {
      
      private static var objectContainer:IClipContainer;
      
      private static var objectClip:IGoodgameClip;
      
      private static var clipLayerInfo:ClipLayerInfo;
      
      public function BitmapClipLoaderHelper()
      {
         super();
      }
      
      public static function loadBitmap(param1:DisplayObjectContainer, param2:String, param3:String, param4:Boolean = true, param5:int = 1) : IGoodgameClip
      {
         objectContainer = new BitmapClipContainer();
         if(param4 && param1.numChildren > 0)
         {
            MovieClipHelper.clearMovieClip(param1);
         }
         param1.addChild(objectContainer.asDisplayObject());
         var _loc6_:IExternalClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(param3,param2,null,null,null,false,param5);
         if(!_loc6_.isLoaded)
         {
            _loc6_.clipLoadedAndConverted.addOnce(objectBitmapClipIsLoaded);
         }
         else
         {
            objectBitmapClipIsLoaded(_loc6_);
         }
         objectClip = new GoodgameBitmapClipExternal(_loc6_,1,false);
         objectContainer.addItem(objectClip);
         return objectClip;
      }
      
      private static function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         clipLayerInfo = (param1 as DisplayObjectClipSource).layerInfo;
      }
   }
}

