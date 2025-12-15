package com.goodgamestudios.galaxy.model.components.globalinventory.elements
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.panels.globalinventory.element.ConsumableGlobalInventoryElementItem;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class ConsumableInventoryElement extends AInventoryElement implements IInventoryElement
   {
      
      public function ConsumableInventoryElement()
      {
         super();
      }
      
      public function createElement(param1:int) : void
      {
         element = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.CONSUMABLES,param1) as GalaxyWorldObjectVO;
      }
      
      public function get itemRender() : IItemRender
      {
         return new ConsumableGlobalInventoryElementItem();
      }
   }
}

