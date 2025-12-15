package com.goodgamestudios.galaxy.model.components.configurablefeature
{
   import com.goodgamestudios.galaxy.controller.commandVO.configurablefeature.C2SFeatureShowVO;
   import com.goodgamestudios.galaxy.factories.DynamicFeatureCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.components.IConfigurableFeature;
   
   public class GalaxyConfigurableFeatureData extends GalaxyBasicData
   {
      
      private var _featureList:Vector.<IConfigurableFeature>;
      
      private var featureCreator:DynamicFeatureCreator;
      
      public function GalaxyConfigurableFeatureData()
      {
         super();
         updateInterval = 500;
         this.createFeatureList();
         this.featureCreator = new DynamicFeatureCreator();
      }
      
      private function createFeatureList() : void
      {
         var _loc1_:IConfigurableFeature = null;
         for each(_loc1_ in this._featureList)
         {
            _loc1_.destroy();
         }
         this._featureList = new Vector.<IConfigurableFeature>();
      }
      
      public function parseStartupFeatures(param1:Object) : void
      {
         var _loc3_:IConfigurableFeature = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:Array = param1.L;
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = int(_loc4_.ID);
            _loc3_ = this.getFeatureById(_loc5_);
            if(_loc3_ == null)
            {
               _loc3_ = this.featureCreator.createFeature(_loc5_);
               this._featureList.push(_loc3_);
            }
            _loc3_.parseStartupData(_loc4_);
         }
         this.requestActiveFeatures();
      }
      
      public function requestActiveFeatures() : void
      {
         var _loc1_:IConfigurableFeature = null;
         for each(_loc1_ in this._featureList)
         {
            if(_loc1_.vo.active)
            {
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SFeatureShowVO(_loc1_.id));
            }
         }
      }
      
      public function showFeature(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = int(param1.ID);
         var _loc3_:IConfigurableFeature = this.getFeatureById(_loc2_);
         if(_loc3_ != null)
         {
            _loc3_.parseShowData(param1);
         }
      }
      
      public function hideFeature(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = int(param1.ID);
         var _loc3_:IConfigurableFeature = this.getFeatureById(_loc2_);
         if(_loc3_ != null)
         {
            _loc3_.hide();
         }
      }
      
      public function getFeatureById(param1:int) : IConfigurableFeature
      {
         var _loc2_:IConfigurableFeature = null;
         for each(_loc2_ in this._featureList)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         var _loc2_:IConfigurableFeature = null;
         for each(_loc2_ in this._featureList)
         {
            _loc2_.update(param1);
         }
      }
      
      override public function destroy() : void
      {
         this.createFeatureList();
         super.destroy();
      }
   }
}

