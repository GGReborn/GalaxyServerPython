package com.goodgamestudios.galaxy.model.components.configurablefeature.components
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class AConfigurableFeatureProxy
   {
      
      private var _vo:AConfigurableFeatureVO;
      
      public function AConfigurableFeatureProxy()
      {
         super();
      }
      
      public function parseStartupData(param1:Object) : void
      {
         this._vo.active = param1.A;
      }
      
      protected function addServerCommands(param1:String, param2:Class) : void
      {
         BasicController.commandDict[param1] = new param2();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function get id() : int
      {
         return this._vo.id;
      }
      
      public function set id(param1:int) : void
      {
         this._vo.id = param1;
      }
      
      public function get vo() : AConfigurableFeatureVO
      {
         return this._vo;
      }
      
      public function set vo(param1:AConfigurableFeatureVO) : void
      {
         this._vo = param1;
      }
   }
}

