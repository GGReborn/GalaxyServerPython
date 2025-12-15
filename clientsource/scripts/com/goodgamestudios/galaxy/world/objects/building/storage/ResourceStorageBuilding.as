package com.goodgamestudios.galaxy.world.objects.building.storage
{
   import br.com.stimuli.loading.BulkProgressEvent;
   import br.com.stimuli.loading.loadingtypes.LoadingItem;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.station.GalaxyStationRessources;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.graphics.utils.ColorUtils;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   import flash.utils.getDefinitionByName;
   
   public class ResourceStorageBuilding extends StorageBuilding
   {
      
      private var bottomFxLayer:Sprite;
      
      private var storageLevelBar:MovieClip;
      
      private var cm:ColorMatrix;
      
      public function ResourceStorageBuilding()
      {
         super();
      }
      
      override protected function addObjectContainer() : void
      {
         this.bottomFxLayer = new Sprite();
         disp.addChild(this.bottomFxLayer);
         this.bottomFxLayer.mouseChildren = false;
         this.bottomFxLayer.mouseEnabled = false;
         super.addObjectContainer();
      }
      
      override protected function objectMainBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
         super.objectMainBitmapClipIsLoaded(param1);
         this.loadStorageBuildingAssets(this.storageBuildingAssetsUrl);
      }
      
      private function get storageBuildingAssetsUrl() : String
      {
         return EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("StorageBuildingAssets");
      }
      
      private function loadStorageBuildingAssets(param1:String) : void
      {
         this.cm = new ColorMatrix();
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
            this.onAssetsLoaded(null);
         }
         else
         {
            _loc3_.addEventListener(BulkProgressEvent.COMPLETE,this.onAssetsLoaded);
         }
      }
      
      private function onAssetsLoaded(param1:Event = null) : void
      {
         var _loc3_:LoadingItem = null;
         if(param1 != null)
         {
            _loc3_ = param1.target as LoadingItem;
            _loc3_.removeEventListener(BulkProgressEvent.COMPLETE,this.onAssetsLoaded);
         }
         this.addStorageLevelBar();
         var _loc2_:Boolean = GalaxyModel.stationData.isUserStation;
         this.updateStorageLevel(!_loc2_);
         if(_loc2_)
         {
            GalaxyModel.stationData.stationResource.resourceChangeSignal.add(this.onResourcesChanged);
         }
      }
      
      override protected function removeEventListener() : void
      {
         BasicModel.basicLoaderData.assetLoader.removeEventListener(BulkProgressEvent.COMPLETE,this.onAssetsLoaded);
         GalaxyModel.stationData.stationResource.resourceChangeSignal.remove(this.onResourcesChanged);
         super.removeEventListener();
      }
      
      override public function onVisualDestroyed() : void
      {
         super.onVisualDestroyed();
         if(this.storageLevelBar)
         {
            this.storageLevelBar.visible = false;
         }
      }
      
      private function addStorageLevelBar() : void
      {
         var iClass:Class = null;
         var level:LevelComponent = buildingVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         try
         {
            iClass = getDefinitionByName("StorageBuildingLevelAsset_lvl_" + level.level) as Class;
            this.storageLevelBar = new iClass() as MovieClip;
            MovieClipHelper.clearMovieClip(this.bottomFxLayer);
            this.bottomFxLayer.addChild(this.storageLevelBar);
            this.storageLevelBar.x = world.map.grid.tileH;
            this.storageLevelBar.y = world.map.grid.tileH * buildingVO.height / 2;
         }
         catch(e:Error)
         {
         }
      }
      
      private function updateStorageLevel(param1:Boolean = false) : void
      {
         var _loc2_:GalaxyStationRessources = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(this.storageLevelBar)
         {
            this.cm.reset();
            if(param1)
            {
               this.storageLevelBar.levelBar.bar.scaleY = 1;
               this.cm.colorize(ColorUtils.toColor("0x14ACDB"),1);
            }
            else
            {
               _loc2_ = GalaxyModel.stationData.stationResource;
               _loc3_ = _loc2_.allStorage * 3;
               _loc4_ = _loc2_.energy + _loc2_.titan + _loc2_.silicon;
               _loc5_ = _loc4_ / _loc3_;
               this.storageLevelBar.levelBar.bar.scaleY = Math.min(_loc5_,1);
               if(_loc5_ > 0.9)
               {
                  this.cm.colorize(ColorUtils.toColor(Constants_Basic.NORMAL_COLOR),1);
               }
               else if(_loc5_ > 0.5)
               {
                  this.cm.colorize(ColorUtils.toColor(Constants_Basic.MID_COLOR),1);
               }
               else
               {
                  this.cm.colorize(ColorUtils.toColor(Constants_Basic.LOW_COLOR),1);
               }
            }
            this.storageLevelBar.levelBar.bar.filters = [this.cm.filter];
         }
      }
      
      private function onResourcesChanged() : void
      {
         if(this.storageLevelBar)
         {
            this.updateStorageLevel();
         }
      }
      
      override public function get ringMenuState() : String
      {
         return Constants_Storage.RESOURCE + StorageComponent.TYPE;
      }
   }
}

