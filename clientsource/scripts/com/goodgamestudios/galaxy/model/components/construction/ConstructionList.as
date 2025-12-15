package com.goodgamestudios.galaxy.model.components.construction
{
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.buildlist.BasicBuildList;
   import com.goodgamestudios.galaxy.model.components.buildlist.ISlotVO;
   
   public class ConstructionList extends BasicBuildList
   {
      
      public function ConstructionList()
      {
         super();
      }
      
      override protected function createSlotVO() : ISlotVO
      {
         return new ConstructionSlotVO();
      }
      
      public function getConstructionSlotByPos(param1:int) : ConstructionSlotVO
      {
         return _slots[param1] as ConstructionSlotVO;
      }
      
      override public function allSlotsBought() : Boolean
      {
         return _useableSlots == SharedConstants.MAX_BUILDING_SLOTS;
      }
      
      override public function playerCanBuyNextSlot() : Boolean
      {
         return GalaxyModel.userData.premium >= GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM);
      }
   }
}

