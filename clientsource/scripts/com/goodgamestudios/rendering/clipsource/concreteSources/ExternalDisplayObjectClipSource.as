package com.goodgamestudios.rendering.clipsource.concreteSources
{
   import br.com.stimuli.loading.loadingtypes.LoadingItem;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.components.ClipColor;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   import flash.utils.getDefinitionByName;
   import org.osflash.signals.Signal;
   
   public class ExternalDisplayObjectClipSource extends DisplayObjectClipSource implements IExternalClipSource
   {
      
      public static var surpressWarnings:Boolean = false;
      
      protected var _sourcePath:String;
      
      protected var _isLoaded:Boolean = false;
      
      protected var _clipLoadedAndConverted:Signal = new Signal(IExternalClipSource);
      
      public function ExternalDisplayObjectClipSource()
      {
         super();
      }
      
      public function get isLoaded() : Boolean
      {
         return this._isLoaded;
      }
      
      public function get clipLoadedAndConverted() : Signal
      {
         return this._clipLoadedAndConverted;
      }
      
      public function initExternalClipSource(param1:String, param2:String, param3:Vector.<ClipColor> = null, param4:uint = 0, param5:Boolean = false, param6:int = 1) : void
      {
         this._sourcePath = param2;
         sourceClassName = param1;
         this._colorData = param3;
         this.debugColor = param4;
         this.hasSubLayer = param5;
         this._isLoaded = false;
         var _loc7_:LoaderContext = new LoaderContext();
         _loc7_.applicationDomain = ApplicationDomain.currentDomain;
         if(Security.sandboxType != Security.LOCAL_TRUSTED)
         {
            _loc7_.securityDomain = SecurityDomain.currentDomain;
         }
         GoodgameBitmapEngine.bulkLoader.add(this._sourcePath,{
            "id":this._sourcePath,
            "context":_loc7_,
            "priority":param6
         });
         GoodgameBitmapEngine.bulkLoader.start(GoodgameBitmapEngine.numConnections);
         var _loc8_:LoadingItem = GoodgameBitmapEngine.bulkLoader.get(this._sourcePath);
         if(_loc8_)
         {
            if(_loc8_.isLoaded)
            {
               this.onLoaded(null);
            }
            else
            {
               _loc8_.addEventListener(Event.COMPLETE,this.onLoaded);
            }
         }
      }
      
      protected function onLoaded(param1:Event = null) : void
      {
         var event:Event = param1;
         if(event != null)
         {
            event.target.removeEventListener(Event.COMPLETE,this.onLoaded);
         }
         this._isLoaded = true;
         try
         {
            sourceClass = getDefinitionByName(sourceClassName) as Class;
            convertClass(sourceClass,_colorData,debugColor,hasSubLayer);
         }
         catch(e:Error)
         {
            if(!surpressWarnings)
            {
               throw e;
            }
         }
         this._clipLoadedAndConverted.dispatch(this);
      }
   }
}

