package com.goodgamestudios.galaxy.world.objects.building.states
{
   import br.com.stimuli.loading.BulkProgressEvent;
   import br.com.stimuli.loading.loadingtypes.LoadingItem;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.components.IProgressBarComponent;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   import flash.utils.getDefinitionByName;
   
   public class ABuildingState implements IBuildingState
   {
      
      protected var parentBuilding:BasicBuilding;
      
      protected var buildingBar:IProgressBarComponent;
      
      protected var frameworksLoadedCallbackMehod:Function;
      
      public function ABuildingState(param1:BasicBuilding)
      {
         super();
         this.parentBuilding = param1;
         this.buildingBar = param1.buildingBar;
      }
      
      public function init() : void
      {
         this.parentBuilding.removeBuildingBar();
         this.removeBuildFrameWork();
      }
      
      protected function showBuildFrameWork() : void
      {
         this.frameworksLoadedCallbackMehod = this.onBuildFrameworksLoaded;
         this.loadBuildFrameworkAssets();
      }
      
      public function showFinishFrameWork() : void
      {
         this.frameworksLoadedCallbackMehod = this.onFinishFrameworksLoaded;
         this.loadBuildFrameworkAssets();
      }
      
      private function loadBuildFrameworkAssets() : void
      {
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("BuildFrameworkAssets");
         var _loc2_:LoaderContext = new LoaderContext();
         _loc2_.applicationDomain = ApplicationDomain.currentDomain;
         if(Security.sandboxType != Security.LOCAL_TRUSTED)
         {
            _loc2_.securityDomain = SecurityDomain.currentDomain;
         }
         var _loc3_:LoadingItem = BasicModel.basicLoaderData.assetLoader.add(_loc1_,{
            "id":_loc1_,
            "context":_loc2_
         });
         if(_loc3_.isLoaded)
         {
            this.frameworksLoadedCallbackMehod(null);
         }
         else
         {
            _loc3_.addEventListener(BulkProgressEvent.COMPLETE,this.frameworksLoadedCallbackMehod);
         }
      }
      
      private function onBuildFrameworksLoaded(param1:Event = null) : void
      {
         var iClass:Class = null;
         var framework:LoadingItem = null;
         var frameworkFront:MovieClip = null;
         var frameworkBack:MovieClip = null;
         var event:Event = param1;
         if(event != null)
         {
            framework = event.target as LoadingItem;
            framework.removeEventListener(BulkProgressEvent.COMPLETE,this.frameworksLoadedCallbackMehod);
         }
         BasicModel.basicLoaderData.assetLoader.removeEventListener(BulkProgressEvent.COMPLETE,this.onBuildFrameworksLoaded);
         try
         {
            iClass = getDefinitionByName("BuildFramework_Front_" + this.parentBuilding.buildingVO.height) as Class;
            frameworkFront = new iClass() as MovieClip;
            MovieClipHelper.clearMovieClip(this.parentBuilding.frameworkFrontLayer);
            if(GalaxyModel.gfxData.animationActive)
            {
               frameworkFront.play();
            }
            else
            {
               MovieClipHelper.stopAllMovies(frameworkFront);
            }
            this.parentBuilding.frameworkFrontLayer.addChild(frameworkFront);
            frameworkFront.x = this.parentBuilding.world.map.grid.tileH;
            frameworkFront.y = this.parentBuilding.world.map.grid.tileH * this.parentBuilding.buildingVO.height / 2;
            frameworkFront.top_ring.y -= this.parentBuilding.interactiveAnimation.frameworkOffset;
            iClass = getDefinitionByName("BuildFramework_Back_" + this.parentBuilding.buildingVO.height) as Class;
            frameworkBack = new iClass() as MovieClip;
            if(GalaxyModel.gfxData.animationActive)
            {
               frameworkBack.play();
            }
            else
            {
               MovieClipHelper.stopAllMovies(frameworkBack);
            }
            MovieClipHelper.clearMovieClip(this.parentBuilding.frameworkBackLayer);
            this.parentBuilding.frameworkBackLayer.addChild(frameworkBack);
            frameworkBack.x = this.parentBuilding.world.map.grid.tileH;
            frameworkBack.y = this.parentBuilding.world.map.grid.tileH * this.parentBuilding.buildingVO.height / 2;
         }
         catch(e:Error)
         {
         }
      }
      
      private function onFinishFrameworksLoaded(param1:Event = null) : void
      {
         var iClass:Class = null;
         var framework:LoadingItem = null;
         var frameworkFinish:MovieClip = null;
         var event:Event = param1;
         if(event != null)
         {
            framework = event.target as LoadingItem;
            framework.removeEventListener(BulkProgressEvent.COMPLETE,this.frameworksLoadedCallbackMehod);
         }
         BasicModel.basicLoaderData.assetLoader.removeEventListener(BulkProgressEvent.COMPLETE,this.onFinishFrameworksLoaded);
         try
         {
            iClass = getDefinitionByName("BuildFramework_Finish") as Class;
            frameworkFinish = new iClass() as MovieClip;
            MovieClipHelper.clearMovieClip(this.parentBuilding.frameworkFrontLayer);
            this.parentBuilding.frameworkFrontLayer.addChild(frameworkFinish);
            frameworkFinish.x = this.parentBuilding.world.map.grid.tileH;
            frameworkFinish.y = this.parentBuilding.world.map.grid.tileH * this.parentBuilding.buildingVO.height / 2;
         }
         catch(e:Error)
         {
         }
      }
      
      private function removeBuildFrameWork() : void
      {
         MovieClipHelper.clearMovieClip(this.parentBuilding.frameworkFrontLayer);
         MovieClipHelper.clearMovieClip(this.parentBuilding.frameworkBackLayer);
      }
      
      public function destroy() : void
      {
      }
      
      public function update(param1:AComponent) : void
      {
         BasicModel.basicLoaderData.assetLoader.removeEventListener(BulkProgressEvent.COMPLETE,this.onFinishFrameworksLoaded);
         BasicModel.basicLoaderData.assetLoader.removeEventListener(BulkProgressEvent.COMPLETE,this.onBuildFrameworksLoaded);
      }
      
      public function updateProgressBar() : void
      {
      }
   }
}

