package com.goodgamestudios.galaxy
{
   import com.goodgamestudios.basic.BasicFrameOne;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.BasicConstants;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.controller.clientCommands.inits.GalaxyInitAvailableCountriesCommand;
   import com.goodgamestudios.galaxy.controller.clientCommands.inits.GalaxyInitServerListCommand;
   import com.goodgamestudios.galaxy.factories.GalaxyAdvancedTextFieldFactory;
   import com.goodgamestudios.galaxy.model.GalaxyFontData;
   import com.goodgamestudios.galaxy.view.GalaxyBackgroundComponent;
   import com.goodgamestudios.galaxy.view.textfield.behaviour.GalaxyGGSTextFieldMouseOutBehaviour;
   import com.goodgamestudios.galaxy.view.textfield.behaviour.GalaxyGGSTextFieldMouseOverBehaviour;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.net.URLLoaderDataFormat;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   
   public class GalaxyFrameOne extends BasicFrameOne
   {
      
      public function GalaxyFrameOne()
      {
         EnvGlobalsHandler.setEnvGlobalsClass(GalaxyEnvironmentGlobals);
         super();
      }
      
      override protected function isAddedToStage() : void
      {
         super.isAddedToStage();
         GoodgameBitmapEngine.instance.init(stage,false);
      }
      
      override protected function get mainGameClassName() : String
      {
         return "com.goodgamestudios.galaxy.GalaxyGame";
      }
      
      override protected function loadXMLs() : void
      {
         super.loadXMLs();
         BasicModel.basicLoaderData.appLoader.addXMLLoader(BasicConstants.ITEM_XML_LOADER,(env as GalaxyEnvironmentGlobals).itemXMLUrl,URLLoaderDataFormat.BINARY,this.itemXMLComplete);
      }
      
      override protected function initFontModel() : void
      {
         BasicModel.fontData = new GalaxyFontData();
      }
      
      override protected function loadAdditionalAssets() : void
      {
         var _loc1_:LoaderContext = new LoaderContext();
         _loc1_.applicationDomain = ApplicationDomain.currentDomain;
         if(Security.sandboxType != Security.LOCAL_TRUSTED)
         {
            _loc1_.securityDomain = SecurityDomain.currentDomain;
         }
         BasicModel.basicLoaderData.assetLoader.add(EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("Placeholder"),{
            "id":"Placeholder",
            "context":_loc1_
         });
         BasicModel.basicLoaderData.assetLoader.add(EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("WeaponEffects"),{
            "id":"WeaponEffects",
            "context":_loc1_
         });
         BasicModel.basicLoaderData.assetLoader.add(EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("DamageEffectsAssets"),{
            "id":"DamageEffectsAssets",
            "context":_loc1_
         });
         BasicModel.basicLoaderData.assetLoader.add(EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("ExplosionEffectsAssets"),{
            "id":"ExplosionEffectsAssets",
            "context":_loc1_
         });
         BasicModel.basicLoaderData.appLoader.addSWFLoader("SoundEffects",EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("SoundEffects"));
      }
      
      override protected function initPreClientCommands() : void
      {
         CommandController.instance.registerCommand(BasicController.COMMAND_INIT_COUNTRIES,GalaxyInitAvailableCountriesCommand);
         CommandController.instance.registerCommand(BasicController.COMMAND_INIT_SERVERLIST,GalaxyInitServerListCommand);
      }
      
      override protected function initTextFieldFactory(param1:ITextFieldManager) : void
      {
         ITextFieldManager(param1).textFieldFactory = new GalaxyAdvancedTextFieldFactory();
      }
      
      override protected function initTextFieldBehaviours() : void
      {
         var _loc1_:ITextFieldManager = GoodgameTextFieldManager.getInstance();
         _loc1_.mouseOverBehaviour = new GalaxyGGSTextFieldMouseOverBehaviour();
         _loc1_.mouseOutBehaviour = new GalaxyGGSTextFieldMouseOutBehaviour();
      }
      
      override protected function createView() : void
      {
         preloaderView = new GalaxyBackgroundComponent(new GalaxyTitle());
      }
   }
}

