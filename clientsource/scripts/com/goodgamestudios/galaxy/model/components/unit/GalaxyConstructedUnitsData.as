package com.goodgamestudios.galaxy.model.components.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.RecruitCorvetteUnitStep;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmountComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyConstructedUnitsData
   {
      
      public var changeConstructedUnitsSignal:NoneValueSignal = new NoneValueSignal();
      
      public var constructedUnits:Vector.<GalaxyWorldObjectVO>;
      
      public function GalaxyConstructedUnitsData()
      {
         super();
      }
      
      public function parseSAU(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.constructedUnits = GalaxyModel.worldObjectData.worldObjectCreator.disposeList(this.constructedUnits);
         this.constructedUnits = this.parseList(param1.UWIDL);
         this.changeConstructedUnitsSignal.signal();
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is RecruitCorvetteUnitStep && this.allAmountUnits == Constants_Tutorial.TOCREATEUNITS)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.parseSAU);
         }
      }
      
      private function parseList(param1:Array) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc7_:AmountComponent = null;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.worldObjectData.getAvailableItems(GalaxyModel.researchData.researchedUnits,GalaxyModel.unitShopData[Constants_Basic.UNIT_CATEGORY_UNIT.toLowerCase()] as Vector.<GalaxyWorldObjectVO>);
         var _loc3_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc4_ in _loc2_)
         {
            _loc3_.push(GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc4_.wodId));
         }
         for each(_loc4_ in _loc3_)
         {
            for each(_loc5_ in param1)
            {
               _loc6_ = int(_loc5_.WID);
               if(_loc6_ == _loc4_.wodId)
               {
                  _loc7_ = new AmountComponent();
                  _loc7_.amount = _loc5_.A;
                  _loc4_.composite.addUnique(_loc7_);
               }
            }
         }
         return _loc3_;
      }
      
      public function get sizeOfAllUnits() : int
      {
         var _loc1_:int = 0;
         var _loc2_:AmountComponent = null;
         var _loc3_:SizeComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         for each(_loc4_ in this.constructedUnits)
         {
            _loc2_ = _loc4_.getComponent(AmountComponent.TYPE) as AmountComponent;
            if(_loc2_)
            {
               _loc3_ = _loc4_.getComponent(SizeComponent.TYPE) as SizeComponent;
               _loc1_ += _loc3_.size * _loc2_.amount;
            }
         }
         return _loc1_;
      }
      
      public function sizeOfUnitByWodId(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:SizeComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         for each(_loc4_ in this.constructedUnits)
         {
            if(param1 == _loc4_.wodId)
            {
               _loc3_ = _loc4_.getComponent(SizeComponent.TYPE) as SizeComponent;
               _loc2_ = _loc3_.size;
            }
         }
         return _loc2_;
      }
      
      public function get allAmountUnits() : int
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:AmountComponent = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.constructedUnits)
         {
            _loc3_ = _loc2_.getComponent(AmountComponent.TYPE) as AmountComponent;
            if(_loc3_)
            {
               _loc1_ += _loc3_.amount;
            }
         }
         return _loc1_;
      }
      
      public function get allAmountUnitsSize() : int
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:AmountComponent = null;
         var _loc4_:SizeComponent = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.constructedUnits)
         {
            _loc3_ = _loc2_.getComponent(AmountComponent.TYPE) as AmountComponent;
            _loc4_ = _loc2_.getComponent(SizeComponent.TYPE) as SizeComponent;
            if(Boolean(_loc3_) && Boolean(_loc4_))
            {
               _loc1_ += _loc3_.amount * _loc4_.size;
            }
         }
         return _loc1_;
      }
      
      public function getAmountByWodID(param1:int) : int
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:AmountComponent = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this.constructedUnits)
         {
            if(param1 == _loc3_.wodId)
            {
               _loc4_ = _loc3_.getComponent(AmountComponent.TYPE) as AmountComponent;
               if(_loc4_)
               {
                  _loc2_ = _loc4_.amount;
               }
            }
         }
         return _loc2_;
      }
      
      public function removeUnitByUnitDeath(param1:int) : Boolean
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:AmountComponent = null;
         var _loc2_:Boolean = false;
         for each(_loc3_ in this.constructedUnits)
         {
            if(param1 == _loc3_.wodId)
            {
               _loc4_ = _loc3_.getComponent(AmountComponent.TYPE) as AmountComponent;
               if(_loc4_)
               {
                  --_loc4_.amount;
                  _loc2_ = true;
               }
            }
         }
         return _loc2_;
      }
   }
}

