package com.goodgamestudios.rendering.clip
{
   import br.com.stimuli.loading.loadingtypes.LoadingItem;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.analyse.ClipLayerInfo;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   import flash.utils.getDefinitionByName;
   import org.osflash.signals.Signal;
   
   public class GoodgameDisplayObjectClipExternal extends AbstractDisplayObjectClip implements IGoodgameClip
   {
      
      private var sourcePath:String;
      
      private var _isLoaded:Boolean = false;
      
      private var priority:int;
      
      private var sourceClassName:String;
      
      private var _clipLoaded:Signal;
      
      public function GoodgameDisplayObjectClipExternal(param1:String, param2:String, param3:Vector.<ClipColor> = null, param4:uint = 24, param5:Boolean = true, param6:Class = null, param7:Boolean = false, param8:int = 1, param9:Boolean = false)
      {
         super();
         this._clipLoaded = new Signal(GoodgameDisplayObjectClipExternal);
         animationManager = GoodgameBitmapEngine.instance.animationManager;
         this.sourceClassName = param1;
         this.sourcePath = param2;
         clipColor = param3;
         targetFps = param4;
         this.priority = param8;
         _running = param5;
         this.hasSubLayer = param7;
         this.animationColorChange = param9;
         _startFrame = 1;
         if(param6)
         {
            initCurrentClip(param6);
         }
         this.loadClip();
      }
      
      public function get isLoaded() : Boolean
      {
         return this._isLoaded;
      }
      
      public function get clipLoaded() : Signal
      {
         return this._clipLoaded;
      }
      
      private function loadClip() : void
      {
         var _loc1_:LoaderContext = new LoaderContext();
         _loc1_.applicationDomain = ApplicationDomain.currentDomain;
         if(Security.sandboxType != Security.LOCAL_TRUSTED)
         {
            _loc1_.securityDomain = SecurityDomain.currentDomain;
         }
         GoodgameBitmapEngine.bulkLoader.add(this.sourcePath,{
            "id":this.sourcePath,
            "context":_loc1_,
            "priority":this.priority
         });
         var _loc2_:LoadingItem = GoodgameBitmapEngine.bulkLoader.get(this.sourcePath);
         if(_loc2_._isLoaded)
         {
            this.onLoaded(null);
         }
         else
         {
            _loc2_.addEventListener(Event.COMPLETE,this.onLoaded);
         }
         GoodgameBitmapEngine.bulkLoader.start(GoodgameBitmapEngine.numConnections);
      }
      
      private function onLoaded(param1:Event) : void
      {
         var sourceClass:Class = null;
         var event:Event = param1;
         if(currentDisplayObject)
         {
            removeChild(currentDisplayObject);
         }
         try
         {
            sourceClass = getDefinitionByName(this.sourceClassName) as Class;
         }
         catch(e:Error)
         {
            return;
         }
         initCurrentClip(sourceClass);
         _clipLayerInfo = new ClipLayerInfo(currentDisplayObject as DisplayObjectContainer);
         this._isLoaded = true;
         this._clipLoaded.dispatch(this);
      }
      
      override public function play() : void
      {
         super.play();
         cacheAsBitmap = false;
      }
      
      override public function stop() : void
      {
         super.stop();
         cacheAsBitmap = GoodgameBitmapEngine.useCacheAsBitmapForDisplayObjects;
      }
      
      public function dispose() : void
      {
         this._clipLoaded.removeAll();
      }
   }
}

