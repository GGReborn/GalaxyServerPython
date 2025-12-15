package com.goodgamestudios.galaxy.model.components.research
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.signal.BooleanSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.getTimer;
   
   public class GalaxyReserachData extends GalaxyBasicData
   {
      
      private const RESEARCH_CATEGORY_DEFENSE:String = "defense";
      
      private const RESEARCH_CATEGORY_BOOSTER:String = "booster";
      
      private const RESEARCH_CATEGORY_UNIT:String = "unit";
      
      public var changeResearchedItemsSignal:BooleanSignal = new BooleanSignal();
      
      public var researchCompletedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var researchedUnits:Vector.<GalaxyWorldObjectVO>;
      
      public var researchedDefence:Vector.<GalaxyWorldObjectVO>;
      
      public var researchedBooster:Vector.<GalaxyWorldObjectVO>;
      
      private var _defenseResearchItemVOs:Vector.<GalaxyWorldObjectVO>;
      
      private var _unitResearchItemVOs:Vector.<GalaxyWorldObjectVO>;
      
      private var _boosterResearchItemVOs:Vector.<GalaxyWorldObjectVO>;
      
      public var changeResearchProgressSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _inProgressWodId:int;
      
      private var _buildDuration:Number;
      
      private var _objectProgressInMS:Number;
      
      private var _objectRestInMS:Number;
      
      public function GalaxyReserachData()
      {
         super();
         this.destroy();
         this.buildResearchShop();
         updateInterval = 500;
      }
      
      public function parseSRI(param1:Object) : void
      {
         this.disposeReserachedLists();
         if(!param1)
         {
            return;
         }
         this.parseList(param1.RL);
         this.changeResearchedItemsSignal.signal(false);
         if(GalaxyModel.tutorialData.active && Boolean(GalaxyModel.tutorialData.currentStep) && this.isItemResearched(Constants_Basic.BUILDING_CATEGORY_DEFENSE,Constants_Tutorial.LASERDEFENCEBUILDING_FOR_TUTORIAL))
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.parseSRI);
         }
      }
      
      public function parseSRP(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._inProgressWodId = param1.WID;
         this._objectProgressInMS = param1.PIS * Constants_Time.SEC2MILLISEC + getTimer();
         this._objectRestInMS = param1.RIS * Constants_Time.SEC2MILLISEC + getTimer();
         this._buildDuration = (param1.PIS + param1.RIS) * Constants_Time.SEC2MILLISEC;
         this.changeResearchedItemsSignal.signal(true);
         if(this._inProgressWodId == 0)
         {
            this.researchCompletedSignal.signal();
         }
      }
      
      private function parseList(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:GalaxyWorldObjectVO = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = int(_loc2_.WID);
            _loc4_ = (GalaxyModel.worldObjectData.wodXmlElements[_loc3_] as WodElementVO).type;
            switch(_loc4_)
            {
               case GalaxyWorldObjectCreator.TYPE_DEFENSE:
                  _loc5_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc3_) as GalaxyWorldObjectVO;
                  this.researchedDefence.push(_loc5_);
                  break;
               case GalaxyWorldObjectCreator.TYPE_UNIT:
                  _loc5_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc3_) as GalaxyWorldObjectVO;
                  this.researchedUnits.push(_loc5_);
                  break;
               case GalaxyWorldObjectCreator.TYPE_BOOSTER:
                  _loc5_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc3_) as GalaxyWorldObjectVO;
                  this.researchedBooster.push(_loc5_);
            }
         }
      }
      
      private function buildResearchShop() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         this._defenseResearchItemVOs = new Vector.<GalaxyWorldObjectVO>();
         this._unitResearchItemVOs = new Vector.<GalaxyWorldObjectVO>();
         this._boosterResearchItemVOs = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node != GalaxyWodData.TECHS)
            {
               continue;
            }
            _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.TECHS,_loc1_.wodID) as GalaxyWorldObjectVO;
            switch(_loc1_.type)
            {
               case GalaxyWorldObjectCreator.TYPE_DEFENSE:
                  this._defenseResearchItemVOs.push(_loc2_);
                  break;
               case GalaxyWorldObjectCreator.TYPE_UNIT:
                  this._unitResearchItemVOs.push(_loc2_);
                  break;
               case GalaxyWorldObjectCreator.TYPE_BOOSTER:
                  this._boosterResearchItemVOs.push(_loc2_);
            }
         }
      }
      
      public function isModuleResearched(param1:String, param2:int) : Boolean
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc4_:ResearchComponent = null;
         var _loc5_:GalaxyWorldObjectVO = null;
         switch(param1)
         {
            case GalaxyWorldObjectCreator.TYPE_DEFENSE:
               _loc3_ = this._defenseResearchItemVOs;
               break;
            case GalaxyWorldObjectCreator.TYPE_UNIT:
               _loc3_ = this._unitResearchItemVOs;
               break;
            case GalaxyWorldObjectCreator.TYPE_BOOSTER:
               _loc3_ = this._boosterResearchItemVOs;
         }
         for each(_loc5_ in _loc3_)
         {
            _loc4_ = _loc5_.getComponent(ResearchComponent.TYPE) as ResearchComponent;
            if((Boolean(_loc4_)) && param2 == _loc4_.unlocksModuleID)
            {
               return this.isItemResearched(param1,_loc4_.unlocksWodID);
            }
         }
         return false;
      }
      
      public function isItemResearched(param1:String, param2:int) : Boolean
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:BaseDefinitionComponent = null;
         switch(param1.toLocaleUpperCase())
         {
            case Constants_Basic.BUILDING_CATEGORY_DEFENSE:
               _loc3_ = this.researchedDefence;
               break;
            case Constants_Basic.UNIT_CATEGORY_UNIT:
               _loc3_ = this.researchedUnits;
               break;
            case Constants_Basic.BUILDING_CATEGORY_BOOSTER:
               _loc3_ = this.researchedBooster;
         }
         var _loc4_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(param2) as GalaxyWorldObjectVO;
         var _loc5_:BaseDefinitionComponent = _loc4_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc6_:int = _loc5_.baseID;
         _loc4_.destroy();
         for each(_loc7_ in _loc3_)
         {
            _loc8_ = _loc7_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            if(_loc6_ == _loc8_.baseID && _loc7_.wodId >= _loc4_.wodId)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getRequiredTechLevelToUnlock(param1:String, param2:int) : int
      {
         var _loc3_:Vector.<GalaxyWorldObjectVO> = null;
         var _loc4_:ResearchComponent = null;
         var _loc5_:ShopComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         switch(param1)
         {
            case Constants_Basic.BUILDING_CATEGORY_DEFENSE:
               _loc3_ = this._defenseResearchItemVOs;
               break;
            case Constants_Basic.UNIT_CATEGORY_UNIT:
               _loc3_ = this._unitResearchItemVOs;
               break;
            case Constants_Basic.BUILDING_CATEGORY_BOOSTER:
               _loc3_ = this._boosterResearchItemVOs;
         }
         for each(_loc6_ in _loc3_)
         {
            _loc4_ = _loc6_.getComponent(ResearchComponent.TYPE) as ResearchComponent;
            _loc5_ = _loc6_.getComponent(ShopComponent.TYPE) as ShopComponent;
            if(param2 == _loc4_.unlocksWodID)
            {
               return _loc5_.requiredTechRank;
            }
         }
         return int.MAX_VALUE;
      }
      
      public function getResearchItems(param1:String) : Vector.<GalaxyWorldObjectVO>
      {
         if(param1 == this.RESEARCH_CATEGORY_DEFENSE)
         {
            return this._defenseResearchItemVOs;
         }
         if(param1 == this.RESEARCH_CATEGORY_BOOSTER)
         {
            return this._boosterResearchItemVOs;
         }
         if(param1 == this.RESEARCH_CATEGORY_UNIT)
         {
            return this._unitResearchItemVOs;
         }
         return null;
      }
      
      override public function destroy() : void
      {
         this.disposeReserachedLists();
         this._inProgressWodId = 0;
         this._objectProgressInMS = 0;
         this._objectRestInMS = 0;
         this._buildDuration = 0;
         super.destroy();
      }
      
      private function disposeReserachedLists() : void
      {
         this.researchedUnits = GalaxyModel.worldObjectData.worldObjectCreator.disposeList(this.researchedUnits);
         this.researchedDefence = GalaxyModel.worldObjectData.worldObjectCreator.disposeList(this.researchedDefence);
         this.researchedBooster = GalaxyModel.worldObjectData.worldObjectCreator.disposeList(this.researchedBooster);
      }
      
      public function get progressInPercent() : Number
      {
         var _loc1_:Number = this._objectRestInMS - getTimer();
         return 1 - _loc1_ / this._buildDuration;
      }
      
      public function get progressTimeLeftInSeconds() : Number
      {
         return Math.ceil((this._objectRestInMS - getTimer()) * Constants_Time.MILLISEC2SEC);
      }
      
      public function get inProgressWodId() : int
      {
         return this._inProgressWodId;
      }
      
      public function get inProgress() : Boolean
      {
         return this._inProgressWodId > 0;
      }
      
      public function get isPaused() : Boolean
      {
         return this._inProgressWodId == -3;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(this._buildDuration > 0 && !this.isPaused)
         {
            this.changeResearchProgressSignal.signal();
         }
      }
   }
}

