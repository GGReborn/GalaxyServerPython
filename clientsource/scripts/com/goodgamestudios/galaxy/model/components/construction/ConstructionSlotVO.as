package com.goodgamestudios.galaxy.model.components.construction
{
   import com.goodgamestudios.galaxy.model.components.buildlist.BasicSlotVO;
   import com.goodgamestudios.galaxy.model.components.buildlist.ISlotVO;
   
   public class ConstructionSlotVO extends BasicSlotVO implements ISlotVO
   {
      
      public var objectId:int;
      
      public function ConstructionSlotVO()
      {
         super();
      }
      
      override public function fillFromParamObj(param1:Object) : void
      {
         this.objectId = param1.OID;
         _timeTillLocked = param1.TTL;
         setLockTimestamp();
      }
      
      override public function get isFree() : Boolean
      {
         return this.objectId == SLOTSTATE_FREE;
      }
      
      override public function get isLocked() : Boolean
      {
         return this.objectId < SLOTSTATE_FREE;
      }
   }
}

