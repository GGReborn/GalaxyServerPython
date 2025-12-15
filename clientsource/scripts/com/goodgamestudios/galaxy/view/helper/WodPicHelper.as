package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.MovieClip;
   
   public class WodPicHelper
   {
      
      public function WodPicHelper()
      {
         super();
      }
      
      public static function addWodPicWithClassName(param1:String, param2:MovieClip, param3:int = 0, param4:int = 0, param5:Number = 1, param6:Boolean = false) : MovieClip
      {
         var _loc7_:IGoodgameClip = null;
         var _loc10_:IExternalClipSource = null;
         var _loc11_:ClipSizeComponent = null;
         MovieClipHelper.clearMovieClip(param2);
         var _loc8_:* = EnvGlobalsHandler.globals.baseURL + "/";
         var _loc9_:String = ItemVersions.instance.getItemPath(param1);
         if(_loc9_)
         {
            _loc8_ += _loc9_;
            if(param6)
            {
               _loc7_ = new GoodgameDisplayObjectClipExternal(param1,_loc8_,null,Constants_Basic.FRAME_RATE,false,null,false);
            }
            else
            {
               _loc10_ = GoodgameBitmapEngine.clipFactory.getExternalClipSource(param1,_loc8_,null,null);
               _loc7_ = new GoodgameBitmapClipExternal(_loc10_,4,true,null);
            }
            _loc7_.isInteractive = false;
            if(param4 > 0 && param3 > 0)
            {
               _loc11_ = new ClipSizeComponent(param3,param3);
               _loc7_.clipSizeComponent = _loc11_;
            }
            else
            {
               _loc7_.scaleX = _loc7_.scaleY = param5;
            }
            param2.addChild(_loc7_.asDisplayObject());
         }
         return param2;
      }
   }
}

