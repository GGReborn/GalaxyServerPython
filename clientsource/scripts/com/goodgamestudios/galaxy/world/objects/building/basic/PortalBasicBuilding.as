package com.goodgamestudios.galaxy.world.objects.building.basic
{
   import br.com.stimuli.loading.BulkProgressEvent;
   import br.com.stimuli.loading.loadingtypes.LoadingItem;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.portalwarp.PortalWarpVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   import flash.utils.getDefinitionByName;
   
   public class PortalBasicBuilding extends BasicBuilding
   {
      
      private var ring:MovieClip;
      
      public function PortalBasicBuilding()
      {
         super();
      }
      
      override protected function objectMainBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         super.objectMainBitmapClipIsLoaded(param1);
         if(GalaxyModel.portalWarpData.portalWarpEmpty)
         {
            stopAllAnimations();
         }
         this.loadPortalRing(this.portalEffectsAssetsUrl);
      }
      
      private function get portalEffectsAssetsUrl() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("PortalEffectsAssets");
      }
      
      private function loadPortalRing(param1:String) : void
      {
         var _loc2_:LoaderContext = new LoaderContext();
         _loc2_.applicationDomain = ApplicationDomain.currentDomain;
         if(Security.sandboxType != Security.LOCAL_TRUSTED)
         {
            _loc2_.securityDomain = SecurityDomain.currentDomain;
         }
         var _loc3_:LoadingItem = BasicModel.basicLoaderData.assetLoader.add(param1,{
            "id":param1,
            "context":_loc2_
         });
         if(_loc3_.isLoaded)
         {
            this.onRingsLoaded(null);
         }
         else
         {
            _loc3_.addEventListener(BulkProgressEvent.COMPLETE,this.onRingsLoaded);
         }
      }
      
      private function onRingsLoaded(param1:Event = null) : void
      {
         var _loc2_:LoadingItem = null;
         if(param1 != null)
         {
            _loc2_ = param1.target as LoadingItem;
            _loc2_.removeEventListener(BulkProgressEvent.COMPLETE,this.onRingsLoaded);
         }
         this.addStatusRing();
         this.warpProgressed();
         if(GalaxyModel.stationData.isUserStation)
         {
            GalaxyModel.portalWarpData.warpStatusChangedSignal.add(this.warpStatusChanged);
            GalaxyModel.portalWarpData.warpsProgressedSignal.add(this.warpProgressed);
         }
      }
      
      private function addStatusRing() : void
      {
         var iClass:Class = null;
         var level:LevelComponent = buildingVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         try
         {
            iClass = getDefinitionByName("Portal_lvl_" + level.level) as Class;
            this.ring = new iClass() as MovieClip;
            MovieClipHelper.clearMovieClip(fxLayer);
            fxLayer.addChild(this.ring);
            this.ring.x = world.map.grid.tileH;
            this.ring.y = world.map.grid.tileH * buildingVO.height / 2;
         }
         catch(e:Error)
         {
         }
      }
      
      override protected function removeEventListener() : void
      {
         BasicModel.basicLoaderData.assetLoader.removeEventListener(BulkProgressEvent.COMPLETE,this.onRingsLoaded);
         GalaxyModel.portalWarpData.warpStatusChangedSignal.remove(this.warpStatusChanged);
         GalaxyModel.portalWarpData.warpsProgressedSignal.remove(this.warpProgressed);
         super.removeEventListener();
      }
      
      private function warpProgressed() : void
      {
         if(this.ring)
         {
            this.updateRings();
         }
      }
      
      private function warpStatusChanged() : void
      {
         if(GalaxyModel.portalWarpData.portalWarpEmpty)
         {
            stopAllAnimations();
         }
         else
         {
            startAllAnimations();
         }
      }
      
      private function updateRings() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:PortalWarpVO = null;
         var _loc1_:int = 0;
         while(_loc1_ < GalaxyModel.portalWarpData.warpList.length)
         {
            _loc2_ = this.ring["r" + (_loc1_ + 1)] as MovieClip;
            _loc3_ = GalaxyModel.portalWarpData.warpList[_loc1_];
            if(!GalaxyModel.stationData.isUserStation || _loc3_.isLoaded)
            {
               _loc2_.gotoAndStop(1);
            }
            else
            {
               _loc2_.gotoAndStop(2);
            }
            _loc1_++;
         }
      }
      
      override public function onVisualDestroyed() : void
      {
         super.onVisualDestroyed();
         MovieClipHelper.clearMovieClip(fxLayer);
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.NAME_PORTAL;
      }
   }
}

