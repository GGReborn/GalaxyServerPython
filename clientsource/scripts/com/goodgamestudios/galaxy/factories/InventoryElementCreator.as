package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.AmmoPackageInventoryElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.BoosterInventoryElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.BuildingInventoryElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.ConsumableInventoryElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.EmptySlotElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.IInventoryElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.ResourcePackageInventoryElement;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.UnitInventoryElement;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class InventoryElementCreator
   {
      
      private var _elementDict:Dictionary;
      
      private const EMPTY_SLOT_ELEMENT:String = "emptySlotElement";
      
      public function InventoryElementCreator()
      {
         super();
         this.createElementDict();
      }
      
      private function createElementDict() : void
      {
         this._elementDict = new Dictionary();
         this._elementDict[GalaxyWorldObjectCreator.GROUP_CONSUMABLES + GalaxyWorldObjectCreator.TYPE_SHIELD] = ConsumableInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_CONSUMABLES + GalaxyWorldObjectCreator.TYPE_SLOT] = ConsumableInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_BOOSTER + GalaxyWorldObjectCreator.TYPE_COMBAT] = BoosterInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_BOOSTER + GalaxyWorldObjectCreator.TYPE_RESOURCE] = BoosterInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_BOOSTER + GalaxyWorldObjectCreator.TYPE_SUPPORT] = BoosterInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_CONSUMABLES + GalaxyWorldObjectCreator.TYPE_RESOURCEPACKAGE] = ResourcePackageInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_CONSUMABLES + GalaxyWorldObjectCreator.TYPE_AMMUNITIONPACKAGE] = AmmoPackageInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_UNIT + GalaxyWorldObjectCreator.TYPE_UNIT] = UnitInventoryElement;
         this._elementDict[GalaxyWorldObjectCreator.GROUP_BUILDING + GalaxyWorldObjectCreator.TYPE_DECORATION] = BuildingInventoryElement;
         this._elementDict[this.EMPTY_SLOT_ELEMENT] = EmptySlotElement;
      }
      
      public function createElement(param1:int) : IInventoryElement
      {
         if(param1 < 0)
         {
            return new this._elementDict[this.EMPTY_SLOT_ELEMENT]();
         }
         var _loc2_:WodElementVO = GalaxyModel.worldObjectData.wodXmlElements[param1] as WodElementVO;
         var _loc3_:String = _loc2_.group + _loc2_.type;
         var _loc4_:Class = this._elementDict[_loc3_];
         var _loc5_:IInventoryElement = new _loc4_();
         _loc5_.createElement(_loc2_.wodID);
         var _loc6_:InventoryComponent = _loc5_.element.getComponent(InventoryComponent.TYPE) as InventoryComponent;
         if(_loc6_ == null)
         {
            _loc6_ = new InventoryComponent();
            _loc5_.element.addComponent(_loc6_);
         }
         return _loc5_;
      }
   }
}

