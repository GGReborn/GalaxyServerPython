package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class ShopComponent extends AComponent
   {
      
      public static const TYPE:String = "SHOP";
      
      private var _costPremium:Number;
      
      private var _costTitanium:int;
      
      private var _costSilicon:int;
      
      private var _costEnergy:int;
      
      private var _costPopulation:int;
      
      private var _costPopulationUpgrade:int;
      
      private var _shopCategory:String;
      
      private var _requiredHqRank:int;
      
      private var _requiredTechRank:int;
      
      private var _requiredLevel:int;
      
      private var _sortId:int;
      
      public function ShopComponent()
      {
         super();
         type = TYPE;
      }
      
      public function setItToFree() : void
      {
         this._costPremium = 0;
         this._costTitanium = 0;
         this._costSilicon = 0;
         this._costEnergy = 0;
      }
      
      public function get costPremium() : Number
      {
         return this._costPremium;
      }
      
      public function get modifiedCostPremium() : Number
      {
         return GalaxyModel.costsData.getFinalCostsPremium(this.costPremium,false);
      }
      
      public function set costPremium(param1:Number) : void
      {
         this._costPremium = param1;
      }
      
      public function get costTitan() : int
      {
         return this._costTitanium;
      }
      
      public function getBoostCostTitanium(param1:Number) : int
      {
         return this._costTitanium;
      }
      
      public function set costTitan(param1:int) : void
      {
         this._costTitanium = param1;
      }
      
      public function get costSilicon() : int
      {
         return this._costSilicon;
      }
      
      public function getBoostCostSilicon(param1:Number) : int
      {
         return this._costSilicon;
      }
      
      public function set costSilicon(param1:int) : void
      {
         this._costSilicon = param1;
      }
      
      public function get costEnergy() : int
      {
         return this._costEnergy;
      }
      
      public function getBoostCostEnergy(param1:Number) : int
      {
         return this._costEnergy;
      }
      
      public function set costEnergy(param1:int) : void
      {
         this._costEnergy = param1;
      }
      
      public function get shopCategory() : String
      {
         return this._shopCategory;
      }
      
      public function set shopCategory(param1:String) : void
      {
         this._shopCategory = param1;
      }
      
      public function get costPopulation() : int
      {
         return this._costPopulation;
      }
      
      public function set costPopulation(param1:int) : void
      {
         this._costPopulation = param1;
      }
      
      public function get costPopulationUpgrade() : int
      {
         return this._costPopulationUpgrade;
      }
      
      public function set costPopulationUpgrade(param1:int) : void
      {
         this._costPopulationUpgrade = param1;
      }
      
      public function isVisibleInShop() : Boolean
      {
         return this.shopCategory != Constants_Basic.SHOP_NOT_IN_SHOP;
      }
      
      public function get requiredTechRank() : int
      {
         return this._requiredTechRank;
      }
      
      public function set requiredTechRank(param1:int) : void
      {
         this._requiredTechRank = param1;
      }
      
      public function get requiredHqRank() : int
      {
         return this._requiredHqRank;
      }
      
      public function set requiredHqRank(param1:int) : void
      {
         this._requiredHqRank = param1;
      }
      
      public function get hasUserLevelToBuy() : Boolean
      {
         return this._requiredLevel <= GalaxyModel.userData.userLevel;
      }
      
      public function get requiredLevel() : int
      {
         return this._requiredLevel;
      }
      
      public function set requiredLevel(param1:int) : void
      {
         this._requiredLevel = param1;
      }
      
      public function get isPremiumOnly() : Boolean
      {
         return this.costEnergy == this.costSilicon == this.costTitan == 0 && Math.ceil(this.modifiedCostPremium) > 0;
      }
      
      public function get sortId() : int
      {
         return this._sortId;
      }
      
      public function set sortId(param1:int) : void
      {
         this._sortId = param1;
      }
   }
}

