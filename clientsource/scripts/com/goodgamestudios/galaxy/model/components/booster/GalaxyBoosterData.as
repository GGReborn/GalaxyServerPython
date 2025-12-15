package com.goodgamestudios.galaxy.model.components.booster
{
   import com.goodgamestudios.galaxy.constants.Constants_Booster;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.controller.commandVO.booster.C2SShowPlayerBoosterVO;
   import com.goodgamestudios.galaxy.factories.ActiveBoosterListItemFactory;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.misc.VectorSortHelper;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class GalaxyBoosterData extends GalaxyBasicData
   {
      
      public static const TYPE_RESOURCE:String = "Resource";
      
      public static const TYPE_COMBAT:String = "Combat";
      
      public static const TYPE_SUPPORT:String = "Support";
      
      private var _boosterList:Vector.<GalaxyWorldObjectVO>;
      
      private var _viewBoosterList:Vector.<GalaxyWorldObjectVO>;
      
      public var changePlayerBoosterSignal:NoneValueSignal = new NoneValueSignal();
      
      public var activeBoosterListItemFactory:ActiveBoosterListItemFactory;
      
      public function GalaxyBoosterData()
      {
         super();
         updateInterval = 500;
         this.activeBoosterListItemFactory = new ActiveBoosterListItemFactory();
         this.destroy();
      }
      
      public function parseSPB(param1:Object) : void
      {
         var _loc2_:DurationComponent = null;
         var _loc5_:Object = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         this.destroy();
         var _loc3_:Number = getTimer();
         var _loc4_:int = 2;
         for each(_loc5_ in param1.BL)
         {
            _loc6_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.BOOSTERS,_loc5_.BID) as GalaxyWorldObjectVO;
            _loc2_ = _loc6_.getComponent(DurationComponent.TYPE) as DurationComponent;
            _loc6_.composite.observerManager.subscripe(_loc2_);
            _loc2_.remainingDuration = (_loc5_.TLS + _loc4_) * Constants_Time.SEC2MILLISEC + _loc3_;
            this.boosterList.push(_loc6_);
         }
         VectorSortHelper.sort(this.boosterList,this.sortBoosterByRemainingTime);
         this.createViewBoosterList();
         this.changePlayerBoosterSignal.signal();
      }
      
      private function createViewBoosterList() : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:BoostComponent = null;
         var _loc6_:DurationComponent = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:GalaxyWorldObjectVO = null;
         var _loc1_:Dictionary = new Dictionary();
         for each(_loc7_ in this.boosterList)
         {
            _loc2_ = _loc7_.type;
            _loc3_ = _loc7_.name;
            _loc5_ = _loc7_.getComponent(BoostComponent.TYPE) as BoostComponent;
            _loc6_ = _loc7_.getComponent(DurationComponent.TYPE) as DurationComponent;
            if(_loc1_[_loc2_ + _loc3_] != null)
            {
               _loc4_ = _loc1_[_loc2_ + _loc3_];
               _loc4_[1] = _loc4_[1] + _loc5_.boostValue;
               _loc4_[2] = Math.min(_loc4_[2],_loc6_.remainingDuration);
            }
            else
            {
               _loc4_ = [_loc7_.wodId,_loc5_.boostValue,_loc6_.remainingDuration];
               _loc1_[_loc2_ + _loc3_] = _loc4_;
            }
         }
         for each(_loc4_ in _loc1_)
         {
            _loc8_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.BOOSTERS,_loc4_[0]) as GalaxyWorldObjectVO;
            _loc5_ = _loc8_.getComponent(BoostComponent.TYPE) as BoostComponent;
            _loc5_.boostValue = _loc4_[1];
            _loc6_ = _loc8_.getComponent(DurationComponent.TYPE) as DurationComponent;
            _loc6_.remainingDuration = _loc4_[2];
            _loc8_.composite.observerManager.subscripe(_loc6_);
            this.viewboosterList.push(_loc8_);
         }
         VectorSortHelper.sort(this.viewboosterList,this.sortBoosterByRemainingTime);
      }
      
      protected function sortBoosterByRemainingTime(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : int
      {
         var _loc3_:DurationComponent = param1.getComponent(DurationComponent.TYPE) as DurationComponent;
         var _loc4_:DurationComponent = param2.getComponent(DurationComponent.TYPE) as DurationComponent;
         if(_loc3_.remainingDuration < _loc4_.remainingDuration)
         {
            return -1;
         }
         if(_loc3_.remainingDuration > _loc4_.remainingDuration)
         {
            return 1;
         }
         return 0;
      }
      
      public function get boosterList() : Vector.<GalaxyWorldObjectVO>
      {
         return this._boosterList;
      }
      
      public function get viewboosterList() : Vector.<GalaxyWorldObjectVO>
      {
         return this._viewBoosterList;
      }
      
      public function get boosterAmount() : int
      {
         return this._boosterList.length;
      }
      
      public function get hasBooster() : Boolean
      {
         return Boolean(this._boosterList) && this._boosterList.length > 0;
      }
      
      public function getBoosterByWodId(param1:int) : GalaxyWorldObjectVO
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         for each(_loc2_ in this.boosterList)
         {
            if(_loc2_.wodId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         var _loc2_:DurationComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:int = 0;
         var _loc3_:Boolean = false;
         _loc5_ = 0;
         while(_loc5_ < this.boosterList.length)
         {
            _loc4_ = this.boosterList[_loc5_];
            _loc2_ = _loc4_.getComponent(DurationComponent.TYPE) as DurationComponent;
            if(_loc2_.remainingDurationInSeconds <= 0)
            {
               _loc3_ = true;
            }
            else
            {
               _loc4_.update(param1);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < this.viewboosterList.length)
         {
            _loc4_ = this.viewboosterList[_loc5_];
            _loc2_ = _loc4_.getComponent(DurationComponent.TYPE) as DurationComponent;
            if(_loc2_.remainingDurationInSeconds > 0)
            {
               _loc4_.update(param1);
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowPlayerBoosterVO());
         }
      }
      
      public function listOfBoostersFromSameBooster(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         var _loc3_:int = 0;
         while(_loc3_ < this._boosterList.length)
         {
            _loc4_ = this._boosterList[_loc3_];
            if(_loc4_.type == param1.type && _loc4_.name == param1.name)
            {
               _loc2_.push(_loc4_);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get fightBoosters() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.type == TYPE_COMBAT)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get hasFightBooster() : Boolean
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         for each(_loc1_ in this._boosterList)
         {
            if(_loc1_.type == TYPE_COMBAT)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get hitPointBoosters() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.type == TYPE_COMBAT && _loc2_.name == GalaxyWorldObjectCreator.NAME_HITPOINTS)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get damageBoosters() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.type == TYPE_COMBAT && _loc2_.name == GalaxyWorldObjectCreator.NAME_DAMAGE)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get combatXPBooster() : GalaxyWorldObjectVO
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         for each(_loc1_ in this._boosterList)
         {
            if(_loc1_.type == TYPE_COMBAT && _loc1_.name == GalaxyWorldObjectCreator.NAME_COMBAT_XP)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function get resourcelootBooster() : GalaxyWorldObjectVO
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         for each(_loc1_ in this._boosterList)
         {
            if(_loc1_.type == TYPE_COMBAT && _loc1_.name == GalaxyWorldObjectCreator.NAME_RESLOOT)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function get honorBooster() : GalaxyWorldObjectVO
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         for each(_loc1_ in this._boosterList)
         {
            if(_loc1_.type == TYPE_COMBAT && _loc1_.name == GalaxyWorldObjectCreator.NAME_HONOR)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function get supportBooster() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.type == TYPE_SUPPORT)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get buildSpeedBoosters() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.name == Constants_Booster.BUILDSPEED)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get buildSpeedBoost() : int
      {
         var _loc1_:BoostComponent = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.name == Constants_Booster.BUILDSPEED)
            {
               _loc1_ = _loc2_.getComponent(BoostComponent.TYPE) as BoostComponent;
               return _loc1_.boostValue;
            }
         }
         return 0;
      }
      
      public function get resourceProductionBooster() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc2_ in this._boosterList)
         {
            if(_loc2_.name == Constants_Booster.RESPRODUCTION)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function getResourceBoosterByName(param1:String) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:StringComponent = null;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc3_ in this._boosterList)
         {
            _loc4_ = _loc3_.getComponent(StringComponent.TYPE) as StringComponent;
            if(_loc4_.objectType == Constants_Storage.RESOURCE && _loc4_.objectName == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      override public function destroy() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:DurationComponent = null;
         for each(_loc1_ in this._boosterList)
         {
            _loc2_ = _loc1_.getComponent(DurationComponent.TYPE) as DurationComponent;
            _loc2_.durationComponentTimerChangedSignal.removeAll();
            _loc1_.destroy();
         }
         this._boosterList = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc1_ in this._viewBoosterList)
         {
            _loc2_ = _loc1_.getComponent(DurationComponent.TYPE) as DurationComponent;
            _loc2_.durationComponentTimerChangedSignal.removeAll();
            _loc1_.destroy();
         }
         this._viewBoosterList = new Vector.<GalaxyWorldObjectVO>();
         super.destroy();
      }
   }
}

