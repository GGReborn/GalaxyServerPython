package com.goodgamestudios.galaxy.model.components.battle
{
   import com.adobe.utils.DictionaryUtil;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmountComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class GalaxyBattleUnitSelectionManager
   {
      
      public var _unitsSelected:Dictionary;
      
      private var _unitsInFight:Dictionary;
      
      private var unitsAmountOnBattleStart:Dictionary;
      
      private var portalCapacity:int;
      
      public function GalaxyBattleUnitSelectionManager()
      {
         super();
      }
      
      public function init(param1:int) : void
      {
         this.dispose();
         this.portalCapacity = param1;
         this.trackUnitAmountOnBattleStart();
      }
      
      public function getSelectedPlacedUnits(param1:Point) : Array
      {
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc11_:Object = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc2_:Array = [];
         var _loc6_:Number = 0;
         var _loc7_:Number = 1;
         var _loc8_:Number = 2;
         var _loc9_:Number = Math.PI * 2 / 6 / _loc7_;
         var _loc10_:Number = 1;
         for(_loc11_ in this.unitsSelected)
         {
            _loc12_ = int(this.unitsSelected[_loc11_]);
            _loc13_ = 0;
            while(_loc13_ < _loc12_)
            {
               _loc4_ = Math.cos(_loc6_) * _loc7_;
               _loc5_ = -Math.sin(_loc6_) * _loc7_;
               _loc14_ = param1.x + _loc4_;
               _loc15_ = param1.y + _loc5_;
               _loc3_ = {
                  "WID":_loc11_,
                  "X":_loc14_,
                  "Y":_loc15_
               };
               _loc2_.push(_loc3_);
               _loc6_ += _loc9_;
               if(_loc6_ >= Math.PI * 2)
               {
                  _loc6_ = 0;
                  _loc7_ += _loc10_;
                  if(_loc7_ > _loc8_)
                  {
                     _loc7_ = 1;
                  }
                  _loc9_ = Math.PI * 2 / 6 / _loc7_;
               }
               _loc13_++;
            }
         }
         return _loc2_;
      }
      
      public function getUnitAmountOnBattleStart(param1:int) : int
      {
         return this.unitsAmountOnBattleStart[param1];
      }
      
      public function getUnitListOnBattleStart() : Vector.<int>
      {
         var _loc2_:* = undefined;
         var _loc1_:Vector.<int> = new Vector.<int>();
         for(_loc2_ in this.unitsAmountOnBattleStart)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function trackUnitAmountOnBattleStart() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:int = 0;
         var _loc3_:AmountComponent = null;
         this.unitsAmountOnBattleStart = new Dictionary();
         for each(_loc1_ in GalaxyModel.constructedUnitsData.constructedUnits)
         {
            _loc2_ = _loc1_.wodId;
            _loc3_ = _loc1_.getComponent(AmountComponent.TYPE) as AmountComponent;
            if(Boolean(_loc3_) && _loc3_.amount > 0)
            {
               this.unitsAmountOnBattleStart[_loc2_] = _loc3_.amount;
            }
         }
      }
      
      public function addUnitToSelected(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = int(this.unitsAmountOnBattleStart[param1]);
         var _loc4_:int = this.unitsSelected[param1] ? int(this.unitsSelected[param1]) : 0;
         var _loc5_:int = this.getAmountofFightingUnitsByWodId(param1);
         if(_loc4_ + _loc5_ >= _loc3_)
         {
            return false;
         }
         var _loc6_:int = GalaxyModel.constructedUnitsData.sizeOfUnitByWodId(param1);
         if(_loc6_ * param2 > this.freeCapacity)
         {
            param2 = int(this.freeCapacity / _loc6_);
            if(param2 < 1)
            {
               return false;
            }
         }
         if(DictionaryUtil.containsKey(this._unitsSelected,param1))
         {
            if(param2 == 1)
            {
               this._unitsSelected[param1] += 1;
            }
            else if(isNaN(this._unitsSelected[param1]))
            {
               this._unitsSelected[param1] = param2;
            }
            else
            {
               this._unitsSelected[param1] += param2;
            }
         }
         else if(param2 == 1)
         {
            this._unitsSelected[param1] = 1;
         }
         else if(isNaN(this._unitsSelected[param1]))
         {
            this._unitsSelected[param1] = param2;
         }
         else
         {
            this._unitsSelected[param1] += param2;
         }
         return true;
      }
      
      public function removeUnitFromSelected(param1:int) : void
      {
         if(DictionaryUtil.containsKey(this._unitsSelected,param1))
         {
            this._unitsSelected[param1] = this._unitsSelected[param1] - 1;
            if(this._unitsSelected[param1] < 1)
            {
               delete this._unitsSelected[param1];
            }
         }
      }
      
      public function get unitsSelected() : Dictionary
      {
         return this._unitsSelected;
      }
      
      public function get unitsSelectedSize() : int
      {
         var _loc3_:SizeComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:* = undefined;
         var _loc1_:int = 0;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.constructedUnitsData.constructedUnits;
         for each(_loc4_ in _loc2_)
         {
            for(_loc5_ in this._unitsSelected)
            {
               if(_loc5_ == _loc4_.wodId)
               {
                  _loc3_ = _loc4_.getComponent(SizeComponent.TYPE) as SizeComponent;
                  _loc1_ += _loc3_.size * this._unitsSelected[_loc5_];
               }
            }
         }
         return _loc1_;
      }
      
      public function addFightingUnit(param1:int, param2:GalaxyWorldObjectVO) : void
      {
         if(DictionaryUtil.containsKey(this._unitsInFight,param2.wodId))
         {
            ++this._unitsInFight[param2.wodId];
         }
         else
         {
            this._unitsInFight[param2.wodId] = 1;
         }
      }
      
      public function getAmountofFightingUnitsByWodId(param1:int) : int
      {
         var _loc2_:int = 0;
         if(DictionaryUtil.containsKey(this._unitsInFight,param1))
         {
            _loc2_ = int(this._unitsInFight[param1]);
         }
         return _loc2_;
      }
      
      public function getAmountofFightingUnits() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         for each(_loc2_ in this._unitsInFight)
         {
            _loc1_ += _loc2_;
         }
         return _loc1_;
      }
      
      public function get unitsFightSize() : int
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:SizeComponent = null;
         var _loc1_:int = 0;
         for each(_loc2_ in GalaxyModel.battleData.unitsInFight)
         {
            _loc3_ = _loc2_.getComponent(SizeComponent.TYPE) as SizeComponent;
            _loc1_ += _loc3_.size;
         }
         return _loc1_;
      }
      
      public function get freeCapacity() : int
      {
         return this.portalCapacity - (this.unitsSelectedSize + this.unitsFightSize);
      }
      
      public function disposeSelectedUnits() : void
      {
         this._unitsSelected = new Dictionary();
      }
      
      public function dispose() : void
      {
         this._unitsSelected = new Dictionary();
         this._unitsInFight = new Dictionary();
      }
   }
}

