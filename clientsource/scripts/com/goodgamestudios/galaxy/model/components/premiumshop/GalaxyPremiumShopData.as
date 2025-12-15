package com.goodgamestudios.galaxy.model.components.premiumshop
{
   import com.goodgamestudios.galaxy.constants.Constants_Shop;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.getTimer;
   
   public class GalaxyPremiumShopData extends GalaxyBasicData
   {
      
      private var _boosterList:Vector.<GalaxyWorldObjectVO>;
      
      private var _weaponList:Vector.<GalaxyWorldObjectVO>;
      
      private var _consumablesList:Vector.<GalaxyWorldObjectVO>;
      
      private var _resourcesList:Vector.<GalaxyWorldObjectVO>;
      
      public var selectBuildingToBuySignal:IntSignal = new IntSignal();
      
      public var onBoughtConfirmedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var onUsedConfirmedSignal:NoneValueSignal = new NoneValueSignal();
      
      private const VACATIONSHIELD:int = 71005;
      
      private const SHOPBUTTON_ANIMATIONDELAY:int = 10000;
      
      private var nextShopButtonAnimationTime:Number;
      
      public var animateShopButton:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyPremiumShopData()
      {
         super();
         updateInterval = 500;
         this.destroy();
      }
      
      private function buildList() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:ShopComponent = null;
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            loop2:
            switch(_loc1_.node)
            {
               case GalaxyWodData.BOOSTERS:
                  _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.BOOSTERS,_loc1_.wodID) as GalaxyWorldObjectVO;
                  _loc3_ = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
                  if(_loc3_.isVisibleInShop())
                  {
                     this.boosterList.push(_loc2_);
                  }
                  break;
               case GalaxyWodData.CONSUMABLES:
                  _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.CONSUMABLES,_loc1_.wodID) as GalaxyWorldObjectVO;
                  _loc3_ = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
                  switch(_loc3_.shopCategory)
                  {
                     case Constants_Shop.CONSUMABLES:
                        this.consumablesList.push(_loc2_);
                        break loop2;
                     case Constants_Shop.RESOURCEPACKAGE:
                        this.resourcesList.push(_loc2_);
                        break loop2;
                     default:
                        break loop2;
                  }
            }
         }
      }
      
      public function get boosterList() : Vector.<GalaxyWorldObjectVO>
      {
         return this._boosterList;
      }
      
      public function get weaponList() : Vector.<GalaxyWorldObjectVO>
      {
         return this._weaponList;
      }
      
      public function get consumablesList() : Vector.<GalaxyWorldObjectVO>
      {
         return this._consumablesList;
      }
      
      public function isVacationShield(param1:int) : Boolean
      {
         return param1 == this.VACATIONSHIELD;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(param1 >= this.nextShopButtonAnimationTime)
         {
            this.resetNextShopButtonAnimationTime();
            this.animateShopButton.signal();
         }
      }
      
      private function resetNextShopButtonAnimationTime() : void
      {
         this.nextShopButtonAnimationTime = this.SHOPBUTTON_ANIMATIONDELAY + getTimer();
      }
      
      public function get resourcesList() : Vector.<GalaxyWorldObjectVO>
      {
         return this._resourcesList;
      }
      
      override public function destroy() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         super.destroy();
         this.resetNextShopButtonAnimationTime();
         for each(_loc1_ in this._boosterList)
         {
            _loc1_.destroy();
         }
         this._boosterList = new Vector.<GalaxyWorldObjectVO>();
         this._weaponList = new Vector.<GalaxyWorldObjectVO>();
         this._consumablesList = new Vector.<GalaxyWorldObjectVO>();
         this._resourcesList = new Vector.<GalaxyWorldObjectVO>();
         this.buildList();
      }
   }
}

