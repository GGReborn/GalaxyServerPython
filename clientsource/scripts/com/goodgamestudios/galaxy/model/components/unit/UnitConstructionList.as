package com.goodgamestudios.galaxy.model.components.unit
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.buildlist.BasicBuildList;
   import com.goodgamestudios.galaxy.model.components.buildlist.IBuildList;
   import com.goodgamestudios.galaxy.model.components.buildlist.ISlotVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import com.goodgamestudios.signal.ArraySignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class UnitConstructionList extends BasicBuildList implements IBuildList
   {
      
      public var changeUnitConstructionListSignal:NoneValueSignal = new NoneValueSignal();
      
      public var changeUnitInConstructionSignal:ArraySignal = new ArraySignal();
      
      public var unitProductionFinishedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _unitProductionInProgress:Boolean = false;
      
      public function UnitConstructionList()
      {
         super();
      }
      
      public function parse_UCL(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         parseList(param1.UWIDL);
         if(_slotsInUse == 0 && this._unitProductionInProgress)
         {
            this._unitProductionInProgress = false;
            this.unitProductionFinishedSignal.signal();
         }
         if(_slotsInUse > 0)
         {
            this._unitProductionInProgress = true;
            if(GalaxyModel.tutorialData.active)
            {
               GalaxyModel.tutorialData.currentStep.processUserInteraction(this.parse_UCL);
            }
         }
         this.changeUnitConstructionListSignal.signal();
      }
      
      override protected function additionalSlotCheck() : void
      {
         var _loc1_:UnitConstructionSlotVO = null;
         if(!_slots || _slots.length == 0)
         {
            return;
         }
         for each(_loc1_ in _slots)
         {
         }
         if(this.firstConstructionSlotVO.isInProgress)
         {
            this.firstConstructionSlotVO.update();
            this.changeUnitInConstructionSignal.signal([this.firstConstructionSlotVO.progressTimeLeftInSeconds,this.firstConstructionSlotVO.progressInPercent,"!Unitsproduction"]);
         }
      }
      
      public function get firstConstructionSlotVO() : UnitConstructionSlotVO
      {
         return _slots[0] as UnitConstructionSlotVO;
      }
      
      public function get unitAmountInConstruction() : int
      {
         var _loc2_:UnitConstructionSlotVO = null;
         var _loc1_:int = 0;
         for each(var _loc5_ in _slots)
         {
            _loc2_ = _loc5_;
            _loc5_;
            if(!_loc2_.isFree)
            {
               _loc1_ = _loc1_ + _loc2_.amount;
            }
         }
         return _loc1_;
      }
      
      public function get unitSizeInConstruction() : int
      {
         var _loc2_:UnitConstructionSlotVO = null;
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:SizeComponent = null;
         var _loc1_:int = 0;
         for each(var _loc7_ in _slots)
         {
            _loc2_ = _loc7_;
            _loc7_;
            if(!_loc2_.isFree && _loc2_.wodId != -1)
            {
               _loc3_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc2_.wodId) as GalaxyWorldObjectVO;
               if(_loc3_)
               {
                  _loc4_ = _loc3_.getComponent(SizeComponent.TYPE) as SizeComponent;
                  _loc1_ = _loc1_ + _loc2_.amount * _loc4_.size;
                  _loc3_.destroy();
               }
            }
         }
         return _loc1_;
      }
      
      public function get inConstruction() : Boolean
      {
         return slotsInUse > 0;
      }
      
      override protected function createSlotVO() : ISlotVO
      {
         return new UnitConstructionSlotVO();
      }
      
      override public function playerCanBuyNextSlot() : Boolean
      {
         return false;
      }
      
      override public function allSlotsBought() : Boolean
      {
         return true;
      }
   }
}

