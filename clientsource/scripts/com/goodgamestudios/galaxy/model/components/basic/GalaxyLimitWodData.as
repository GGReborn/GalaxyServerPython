package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.basic.model.components.BasicWodData;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import com.goodgamestudios.galaxy.world.vo.limit.LimitVO;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.utils.Dictionary;
   
   public class GalaxyLimitWodData extends BasicWodData
   {
      
      protected var _limitList:Dictionary = new Dictionary();
      
      private const LIMITS:String = "limits";
      
      public function GalaxyLimitWodData(param1:XML)
      {
         super(param1);
         this.parseLimitVOFromWODXml();
      }
      
      private function parseLimitVOFromWODXml() : void
      {
         var _loc2_:LimitVO = null;
         var _loc3_:XML = null;
         var _loc1_:XMLList = wodXML.child(this.LIMITS).elements();
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = new LimitVO();
            _loc2_.active = _loc3_.attribute("activ");
            _loc2_.baseID = _loc3_.attribute("baseID");
            _loc2_.hqID = _loc3_.attribute("hqID");
            _loc2_.limit = _loc3_.attribute("limit");
            this._limitList[_loc2_.baseID.toString() + _loc2_.hqID.toString()] = _loc2_;
         }
      }
      
      public function limitVOBybyBaseAndHqID(param1:int, param2:int) : LimitVO
      {
         var _loc3_:String = param1.toString() + param2.toString();
         if(DictionaryUtil.containsKey(this._limitList,_loc3_))
         {
            return this._limitList[_loc3_] as LimitVO;
         }
         return null;
      }
      
      public function getMaxAmountLimitOfVO(param1:GalaxyWorldObjectVO) : int
      {
         var _loc2_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:int = _loc2_.baseID;
         var _loc4_:int = GalaxyModel.stationData.hqWodID;
         var _loc5_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(_loc4_) as GalaxyWorldObjectVO;
         _loc2_ = _loc5_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc6_:int = _loc2_.baseID;
         var _loc7_:int = GalaxyModel.worldObjectData.getWodofHighestExpansion(_loc6_);
         var _loc8_:LimitVO = this.limitVOBybyBaseAndHqID(_loc3_,_loc7_);
         return _loc8_.limit;
      }
      
      public function getNeededHQLevelForMoreBuildings(param1:GalaxyWorldObjectVO) : int
      {
         var _loc4_:int = 0;
         var _loc7_:UpgradeComponent = null;
         var _loc8_:LevelComponent = null;
         var _loc2_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:int = _loc2_.getMaxBuildings(GalaxyModel.stationData.hqWodID);
         var _loc5_:int = _loc3_;
         var _loc6_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(GalaxyModel.stationData.hqWodID) as GalaxyWorldObjectVO;
         while(_loc5_ <= _loc3_ && Boolean(_loc6_))
         {
            _loc7_ = _loc6_.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
            _loc6_ = _loc7_.upgradeVO;
            _loc5_ = _loc2_.getMaxBuildings(_loc6_.wodId);
            _loc8_ = _loc6_.getComponent(LevelComponent.TYPE) as LevelComponent;
            _loc4_ = _loc8_.level;
         }
         return _loc8_.level;
      }
   }
}

