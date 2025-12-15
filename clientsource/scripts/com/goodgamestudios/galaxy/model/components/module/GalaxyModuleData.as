package com.goodgamestudios.galaxy.model.components.module
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpecialAbilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.misc.VectorSortHelper;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyModuleData
   {
      
      public var modulesBought:Vector.<int>;
      
      public var changedBoughtModulesSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyModuleData()
      {
         super();
      }
      
      public function parseSBM(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.parseBoughtModules(param1.ML);
         this.changedBoughtModulesSignal.signal();
      }
      
      private function parseBoughtModules(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this.modulesBought = new Vector.<int>();
         for each(_loc2_ in param1)
         {
            _loc3_ = _loc2_;
            this.modulesBought.push(_loc3_);
         }
         VectorSortHelper.sort(this.modulesBought,this.sortModuleId);
      }
      
      private function sortModuleId(param1:int, param2:int) : Number
      {
         if(param1 > param2)
         {
            return -1;
         }
         if(param1 < param2)
         {
            return 1;
         }
         return 0;
      }
      
      public function findModulesForBaseId(param1:int) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:WodElementVO = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:BaseDefinitionComponent = null;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc3_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc3_.node == GalaxyWodData.MODULES)
            {
               _loc4_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.MODULES,_loc3_.wodID) as GalaxyWorldObjectVO;
               _loc5_ = _loc4_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               if((Boolean(_loc5_)) && _loc5_.forBaseID == param1)
               {
                  _loc2_.push(_loc4_);
               }
            }
         }
         VectorSortHelper.sort(_loc2_,this.sortModuleByWodId);
         return _loc2_;
      }
      
      public function getBoughtModulesForAObject(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc6_:int = 0;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         var _loc3_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:Vector.<GalaxyWorldObjectVO> = this.findModulesForBaseId(_loc3_.baseID);
         for each(_loc5_ in _loc4_)
         {
            for each(_loc6_ in GalaxyModel.moduleData.modulesBought)
            {
               if(_loc5_.wodId == _loc6_)
               {
                  _loc2_.push(_loc5_);
               }
            }
         }
         VectorSortHelper.sort(_loc2_,this.sortModuleByWodId);
         return _loc2_;
      }
      
      private function sortModuleByWodId(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : Number
      {
         if(param1.wodId < param2.wodId)
         {
            return -1;
         }
         if(param1.wodId > param2.wodId)
         {
            return 1;
         }
         return 0;
      }
      
      public function moduleIsBought(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         for each(_loc2_ in this.modulesBought)
         {
            if(_loc2_ == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getModuleValues(param1:GalaxyWorldObjectVO) : GalaxyWOValueVO
      {
         var _loc3_:HealthComponent = null;
         var _loc4_:WeaponComponent = null;
         var _loc5_:SpeedComponent = null;
         var _loc8_:StringComponent = null;
         var _loc2_:GalaxyWOValueVO = new GalaxyWOValueVO();
         _loc3_ = param1.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(Boolean(_loc3_) && _loc3_.maxHitpoints > 0)
         {
            _loc2_.type = Constants_XML_Ids.VALUES_TT_HITPOINTS;
            _loc2_.value = _loc3_.maxHitpoints;
            _loc2_.icon = Icon_BonusShield;
         }
         _loc4_ = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         if((Boolean(_loc4_)) && _loc4_.firerate > 0)
         {
            _loc2_.type = Constants_XML_Ids.VALUES_TT_ATTACKSPEED;
            _loc2_.value = _loc4_.firerate;
            _loc2_.icon = Icon_Firerate;
         }
         if(Boolean(_loc4_) && _loc4_.moduleDamage > 0)
         {
            _loc2_.type = Constants_XML_Ids.VALUES_TT_DAMAGE;
            _loc2_.value = _loc4_.moduleDamage;
            _loc2_.icon = Icon_BonusDamage;
         }
         _loc5_ = param1.getComponent(SpeedComponent.TYPE) as SpeedComponent;
         if((Boolean(_loc5_)) && _loc5_.speed > 0)
         {
            _loc2_.type = Constants_XML_Ids.VALUES_TT_SPEED;
            _loc2_.value = _loc5_.speed;
            _loc2_.icon = Icon_Speed;
         }
         var _loc6_:BoostComponent = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
         if((Boolean(_loc6_)) && Boolean(_loc6_.boostValue))
         {
            _loc2_.value = _loc6_.boostValue;
            _loc2_.isPercentageValue = true;
            switch(_loc6_.boostType)
            {
               case Constants_Storage.RESOURCE:
                  _loc2_.type = Constants_XML_Ids.VALUES_TT_BOOST_RESOURCE;
                  _loc2_.icon = Icon_BoosterDeco;
                  break;
               case Constants_Resources.TITAN:
                  _loc2_.type = Constants_XML_Ids.VALUES_TT_BOOST_TITANPRODUCTION;
                  _loc2_.icon = Icon_BoosterTitan;
                  break;
               case Constants_Resources.SILICON:
                  _loc2_.type = Constants_XML_Ids.VALUES_TT_BOOST_SILICONPRODUCTION;
                  _loc2_.icon = Icon_BoosterSilicon;
                  break;
               case Constants_Resources.ENERGY:
                  _loc2_.type = Constants_XML_Ids.VALUES_TT_BOOST_ENERGYPRODUCTION;
                  _loc2_.icon = Icon_BoosterEnergy;
                  break;
               case GalaxyWorldObjectCreator.NAME_HITPOINTS:
                  _loc2_.type = Constants_XML_Ids.VALUES_TT_BOOST_HITPOINTS;
                  _loc2_.icon = Icon_BoosterHitpoints;
            }
         }
         var _loc7_:SpecialAbilityComponent = param1.getComponent(SpecialAbilityComponent.TYPE) as SpecialAbilityComponent;
         if(_loc7_)
         {
            _loc8_ = param1.getComponent(StringComponent.TYPE) as StringComponent;
            switch(_loc7_.ability)
            {
               case SpecialAbilityComponent.ABILITY_AUTORELOAD:
                  _loc2_.type = _loc8_.textId + Constants_XML_Ids.MODULE_NAME;
                  _loc2_.icon = Icon_Autoreload;
            }
         }
         return _loc2_;
      }
   }
}

