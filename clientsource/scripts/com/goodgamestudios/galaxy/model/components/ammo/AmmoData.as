package com.goodgamestudios.galaxy.model.components.ammo
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.AmountComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.signal.IntSignal;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class AmmoData extends GalaxyBasicData
   {
      
      private var ammoMap:Dictionary;
      
      private var ammoPackageMap:Dictionary;
      
      private var selectedAmmoMap:Dictionary;
      
      public var ammoAmountDataChanged:IntSignal = new IntSignal();
      
      public var ammoAutoReloadChanged:IntSignal = new IntSignal();
      
      public var ammoSelectedChanged:IntSignal = new IntSignal();
      
      public function AmmoData()
      {
         super();
         this.ammoMap = new Dictionary();
         this.ammoPackageMap = new Dictionary();
         this.destroy();
         this.parseAmmoXML();
         this.parseAmmoPackages();
      }
      
      private function parseAmmoPackages() : void
      {
         var _loc1_:WodElementVO = null;
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node == GalaxyWodData.CONSUMABLES)
            {
               if(_loc1_.type == GalaxyWorldObjectCreator.TYPE_AMMUNITIONPACKAGE)
               {
                  this.ammoPackageMap[_loc1_.wodID] = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.CONSUMABLES,_loc1_.wodID);
               }
            }
         }
      }
      
      private function parseAmmoXML() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:AmountComponent = null;
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node == GalaxyWodData.AMMOS)
            {
               _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.AMMOS,_loc1_.wodID) as GalaxyWorldObjectVO;
               _loc3_ = new AmountComponent();
               _loc2_.addComponent(_loc3_,false);
               this.ammoMap[_loc1_.wodID] = _loc2_;
            }
         }
      }
      
      private function setAmountOfAmmo(param1:int, param2:Number) : void
      {
         var _loc3_:GalaxyWorldObjectVO = this.getAmmoByWodID(param1) as GalaxyWorldObjectVO;
         var _loc4_:AmountComponent = _loc3_.getComponent(AmountComponent.TYPE) as AmountComponent;
         _loc4_.amount = param2;
      }
      
      public function getAmmoByWodID(param1:int) : GalaxyWorldObjectVO
      {
         return this.ammoMap[param1];
      }
      
      public function getAmmoComponentbyWodId(param1:int) : AmmoComponent
      {
         var _loc2_:GalaxyWorldObjectVO = this.getAmmoByWodID(param1);
         return _loc2_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
      }
      
      public function parseAMS(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:Object = null;
         var _loc2_:Array = param1.AD;
         var _loc3_:Array = param1.AAR;
         var _loc4_:Array = param1.ASS;
         for each(_loc8_ in _loc2_)
         {
            this.addAmount(_loc8_);
         }
         for each(_loc8_ in _loc3_)
         {
            this.parseAmmoReload(_loc8_);
         }
         for each(_loc8_ in _loc4_)
         {
            this.setSelectedAmmo(_loc8_);
         }
      }
      
      public function parseAMB(param1:Object) : void
      {
         this.addAmount(param1);
         this.ammoAmountDataChanged.signal(param1.BID);
      }
      
      private function addAmount(param1:Object) : void
      {
         var _loc2_:int = int(param1.BID);
         var _loc3_:int = int(param1.A);
         var _loc4_:GalaxyWorldObjectVO = this.getAmmoByWodID(_loc2_);
         var _loc5_:AmountComponent = _loc4_.getComponent(AmountComponent.TYPE) as AmountComponent;
         _loc5_.amount = _loc3_;
      }
      
      public function parseAMR(param1:Object) : void
      {
         this.parseAmmoReload(param1);
         this.ammoAutoReloadChanged.signal(param1.BID);
      }
      
      private function parseAmmoReload(param1:Object) : void
      {
         var _loc4_:AmmoComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc2_:int = int(param1.BID);
         var _loc3_:Number = Number(param1.RT);
         var _loc5_:Vector.<GalaxyWorldObjectVO> = this.getAllAmmosByBaseID(_loc2_);
         for each(_loc6_ in _loc5_)
         {
            _loc4_ = _loc6_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
            if(_loc3_ < 0)
            {
               _loc4_.isAutoReloading = false;
            }
            else
            {
               _loc4_.isAutoReloading = true;
               this.addDurationComponent(this.getAmmoByWodID(_loc2_),_loc3_);
            }
         }
      }
      
      private function addDurationComponent(param1:GalaxyWorldObjectVO, param2:Number) : void
      {
         var _loc3_:DurationComponent = param1.getComponent(DurationComponent.TYPE) as DurationComponent;
         if(!_loc3_)
         {
            _loc3_ = new DurationComponent();
            param1.addComponent(_loc3_,true);
         }
         _loc3_.remainingDuration = param2 * Constants_Time.SEC2MILLISEC + getTimer();
      }
      
      public function getAmmoPackageByWodID(param1:int) : GalaxyWorldObjectVO
      {
         return this.ammoPackageMap[param1];
      }
      
      public function parseAMT(param1:Object) : void
      {
         this.setSelectedAmmo(param1);
         this.ammoSelectedChanged.signal(param1.OID);
      }
      
      private function setSelectedAmmo(param1:Object) : void
      {
         var _loc2_:int = int(param1.OID);
         var _loc3_:int = int(param1.BID);
         this.selectedAmmoMap[_loc2_] = _loc3_;
      }
      
      public function getSelectedAmmoBaseId(param1:int) : int
      {
         return this.selectedAmmoMap[param1];
      }
      
      private function getAllAmmosByBaseID(param1:int) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:BaseDefinitionComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc4_ in this.ammoMap)
         {
            _loc3_ = _loc4_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            if(param1 == _loc3_.baseID)
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      public function getAmmoFittingAmmoByBaseIdAndLevel(param1:int, param2:int) : GalaxyWorldObjectVO
      {
         var _loc3_:LevelComponent = null;
         var _loc4_:BaseDefinitionComponent = null;
         var _loc5_:GalaxyWorldObjectVO = null;
         for each(_loc5_ in this.ammoMap)
         {
            _loc4_ = _loc5_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            if(param1 == _loc4_.baseID)
            {
               _loc3_ = _loc5_.getComponent(LevelComponent.TYPE) as LevelComponent;
               if(param2 == _loc3_.level)
               {
                  return _loc5_;
               }
            }
         }
         return null;
      }
      
      override public function destroy() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:AmountComponent = null;
         var _loc3_:AmmoComponent = null;
         this.selectedAmmoMap = new Dictionary();
         for each(_loc1_ in this.ammoMap)
         {
            _loc2_ = _loc1_.getComponent(AmountComponent.TYPE) as AmountComponent;
            _loc2_.amount = 0;
            _loc3_ = _loc1_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
            _loc3_.isAutoReloading = false;
         }
      }
   }
}

