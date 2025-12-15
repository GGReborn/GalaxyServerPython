package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.factories.components.AmmoComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.AmmoPackageComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.AssetComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.AvailabilityComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.BaseDefinitionComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.BoostComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.BuildComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.ConnectionComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.CoolDownComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.DurationComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.HealthComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.HqComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.IComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.InteractiveAnimationComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.InventoryComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.LevelComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.ModuleComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.PortalComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.ProductionComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.ResearchComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.ResourceGainComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.ShopComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.SizeComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.SpecialAbilityComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.SpeedComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.StorageComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.StringComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.TechComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.TransportCapacityComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.UpgradeComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.WeaponComponentCreator;
   import com.goodgamestudios.galaxy.factories.components.XpComponentCreator;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.ground.GalaxyGroundVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.utils.Dictionary;
   import flash.xml.XMLDocument;
   
   public class GalaxyWorldObjectCreator implements IWorldObjectCreator
   {
      
      public static const GROUP_EXPANSION:String = "Expansion";
      
      public static const GROUP_BACKGROUND:String = "Background";
      
      public static const GROUP_MAPOBJECT:String = "Mapobject";
      
      public static const GROUP_GROUND:String = "Ground";
      
      public static const GROUP_MODULE:String = "Module";
      
      public static const GROUP_AMMO:String = "Ammunition";
      
      public static const GROUP_TUBE:String = "Tube";
      
      public static const GROUP_BUILDING:String = "Building";
      
      public static const GROUP_UNIT:String = "Unit";
      
      public static const GROUP_DISTANCEWEAPON:String = "Distanceweapon";
      
      public static const GROUP_WEAPONEFFECT:String = "WeaponEffect";
      
      public static const GROUP_DAMAGEEFFECT:String = "DamageEffect";
      
      public static const GROUP_DROP:String = "Drop";
      
      public static const GROUP_NOTIFICATION:String = "Notification";
      
      public static const GROUP_BOOSTER:String = "Booster";
      
      public static const GROUP_CONSUMABLES:String = "Consumables";
      
      public static const TYPE_DEFENSE:String = "Defense";
      
      public static const TYPE_UNIT:String = "Unit";
      
      public static const TYPE_BOOSTER:String = "Booster";
      
      public static const TYPE_BASIC:String = "Basic";
      
      public static const TYPE_DECORATION:String = "Decoration";
      
      public static const TYPE_SHIELD:String = "Shield";
      
      public static const TYPE_SLOT:String = "Slot";
      
      public static const TYPE_RESOURCE:String = "Resource";
      
      public static const TYPE_COMBAT:String = "Combat";
      
      public static const TYPE_SUPPORT:String = "Support";
      
      public static const TYPE_RESOURCEPACKAGE:String = "Resourcepackage";
      
      public static const TYPE_AMMUNITIONPACKAGE:String = "AmmunitionPackage";
      
      public static const NAME_HQ:String = "Hq";
      
      public static const NAME_TECH:String = "Tech";
      
      public static const NAME_SPACEPORT:String = "Spaceport";
      
      public static const NAME_PORTAL:String = "Portal";
      
      public static const NAME_HITPOINTS:String = "Hitpoints";
      
      public static const NAME_POPULATION:String = "Population";
      
      public static const NAME_SHIPYARD:String = "Shipyard";
      
      public static const NAME_DAMAGE:String = "Damage";
      
      public static const NAME_HONOR:String = "Honor";
      
      public static const NAME_COMBAT_XP:String = "CombatXP";
      
      public static const NAME_RESLOOT:String = "ResLoot";
      
      public static const NAME_CHALLENGECUPBRONZE:String = "Challengecupbronze";
      
      public static const NAME_CHALLENGECUPSILVER:String = "Challengecupsilver";
      
      public static const NAME_CHALLENGECUPGOLD:String = "Challengecupgold";
      
      public var stringComponentCreator:StringComponentCreator = new StringComponentCreator();
      
      private var shopComponentCreator:ShopComponentCreator = new ShopComponentCreator();
      
      private var levelComponentCreator:LevelComponentCreator = new LevelComponentCreator();
      
      private var upgradeComponentCreator:UpgradeComponentCreator = new UpgradeComponentCreator();
      
      private var baseDefinitionComponentCreator:BaseDefinitionComponentCreator = new BaseDefinitionComponentCreator();
      
      private var xpComponentCreator:XpComponentCreator = new XpComponentCreator();
      
      private var availabilityComponentCreator:AvailabilityComponentCreator = new AvailabilityComponentCreator();
      
      private var interactiveAnimationComponentCreator:InteractiveAnimationComponentCreator = new InteractiveAnimationComponentCreator();
      
      private var buildComponentCreator:BuildComponentCreator = new BuildComponentCreator();
      
      private var weaponComponentCreator:WeaponComponentCreator = new WeaponComponentCreator();
      
      private var ammoComponentCreator:AmmoComponentCreator = new AmmoComponentCreator();
      
      private var moduleComponentCreator:ModuleComponentCreator = new ModuleComponentCreator();
      
      private var specialAbilityComponentCreator:SpecialAbilityComponentCreator = new SpecialAbilityComponentCreator();
      
      private var healthComponentCreator:HealthComponentCreator = new HealthComponentCreator();
      
      private var speedComponentCreator:SpeedComponentCreator = new SpeedComponentCreator();
      
      private var sizeComponentCreator:SizeComponentCreator = new SizeComponentCreator();
      
      private var productionComponentCreator:ProductionComponentCreator = new ProductionComponentCreator();
      
      private var storageComponentCreator:StorageComponentCreator = new StorageComponentCreator();
      
      private var researchComponentCreator:ResearchComponentCreator = new ResearchComponentCreator();
      
      private var boostComponentCreator:BoostComponentCreator = new BoostComponentCreator();
      
      private var inventoryComponentCreator:InventoryComponentCreator = new InventoryComponentCreator();
      
      private var durationComponentCreator:DurationComponentCreator = new DurationComponentCreator();
      
      private var coolDownComponentCreator:CoolDownComponentCreator = new CoolDownComponentCreator();
      
      private var resourceGainComponentCreator:ResourceGainComponentCreator = new ResourceGainComponentCreator();
      
      private var ammoPackageComponentCreator:AmmoPackageComponentCreator = new AmmoPackageComponentCreator();
      
      private var portalComponentCreator:PortalComponentCreator = new PortalComponentCreator();
      
      private var techComponentCreator:TechComponentCreator = new TechComponentCreator();
      
      private var transportCapacityComponent:TransportCapacityComponentCreator = new TransportCapacityComponentCreator();
      
      private var hqComponentCreator:HqComponentCreator = new HqComponentCreator();
      
      private var connectionComponentCreator:ConnectionComponentCreator = new ConnectionComponentCreator();
      
      private var assetComponentCreator:AssetComponentCreator = new AssetComponentCreator();
      
      private var creatorRefList:Dictionary;
      
      public function GalaxyWorldObjectCreator()
      {
         super();
         this.creatorRefList = new Dictionary(true);
         this.creatorRefList["shopcategory"] = this.shopComponentCreator;
         this.creatorRefList["objectLevel"] = this.levelComponentCreator;
         this.creatorRefList["upgradeWodID"] = this.upgradeComponentCreator;
         this.creatorRefList["xp"] = this.xpComponentCreator;
         this.creatorRefList["eventID"] = this.availabilityComponentCreator;
         this.creatorRefList["damage"] = this.ammoComponentCreator;
         this.creatorRefList["moduleDamage"] = this.weaponComponentCreator;
         this.creatorRefList["modules"] = this.moduleComponentCreator;
         this.creatorRefList["special"] = this.specialAbilityComponentCreator;
         this.creatorRefList["hitpoints"] = this.healthComponentCreator;
         this.creatorRefList["speed"] = this.speedComponentCreator;
         this.creatorRefList["size"] = this.sizeComponentCreator;
         this.creatorRefList["production"] = this.productionComponentCreator;
         this.creatorRefList["capacity"] = this.storageComponentCreator;
         this.creatorRefList["boost"] = this.boostComponentCreator;
         this.creatorRefList["storable"] = this.inventoryComponentCreator;
         this.creatorRefList["duration"] = this.durationComponentCreator;
      }
      
      public function create(param1:WodElementVO) : VisualVO
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc6_:String = null;
         var _loc7_:GalaxyGroundVO = null;
         var _loc8_:IComponentCreator = null;
         var _loc9_:AComponent = null;
         var _loc2_:VisualVO = new VisualVO();
         var _loc4_:XML = param1.xmlElement;
         switch(param1.group)
         {
            case GROUP_GROUND:
               _loc2_ = _loc7_ = new GalaxyGroundVO();
               _loc2_.fillFromParamXML(_loc4_);
               return _loc2_;
            case GROUP_BUILDING:
               _loc3_ = new GalaxyWorldObjectVO();
               switch(param1.name)
               {
                  case NAME_HQ:
                     _loc3_.addComponent(this.hqComponentCreator.createComponent(param1));
                     break;
                  case NAME_PORTAL:
                     _loc3_.addComponent(this.portalComponentCreator.createComponent(param1));
                     break;
                  case NAME_TECH:
                     _loc3_.addComponent(this.techComponentCreator.createComponent(param1));
                     break;
                  case NAME_SPACEPORT:
                     _loc3_.addComponent(this.transportCapacityComponent.createComponent(param1));
               }
               _loc3_.addComponent(this.connectionComponentCreator.createComponent(param1));
               _loc3_.addComponent(this.assetComponentCreator.createComponent(param1));
               break;
            case GROUP_UNIT:
            case GROUP_MODULE:
            case GROUP_BOOSTER:
            case GROUP_CONSUMABLES:
            case GROUP_DISTANCEWEAPON:
            default:
               _loc3_ = new GalaxyWorldObjectVO();
         }
         var _loc5_:XMLDocument = new XMLDocument();
         _loc5_.parseXML(_loc4_.toXMLString());
         for(_loc6_ in _loc5_.firstChild.attributes)
         {
            if(this.creatorRefList[_loc6_])
            {
               _loc8_ = this.creatorRefList[_loc6_] as IComponentCreator;
               _loc9_ = _loc8_.createComponent(param1);
               if(_loc9_ != null)
               {
                  _loc3_.addComponent(_loc9_);
               }
            }
         }
         _loc3_.addComponent(this.interactiveAnimationComponentCreator.createComponent(param1),true);
         if(Boolean(_loc5_.firstChild.attributes.baseID) || Boolean(_loc5_.firstChild.attributes.forBaseID))
         {
            _loc3_.addComponent(this.baseDefinitionComponentCreator.createComponent(param1));
         }
         _loc3_.addComponent(this.buildComponentCreator.createComponent(param1),param1.group == GROUP_BUILDING);
         if(Boolean(_loc5_.firstChild.attributes.unlocksWodID) || Boolean(_loc5_.firstChild.attributes.unlocksModuleID))
         {
            _loc3_.addComponent(this.researchComponentCreator.createComponent(param1));
         }
         if(_loc5_.firstChild.attributes.cooldown)
         {
            _loc3_.addComponent(this.coolDownComponentCreator.createComponent(param1),true);
         }
         if(_loc5_.firstChild.attributes.type == GalaxyWorldObjectCreator.TYPE_RESOURCEPACKAGE)
         {
            _loc3_.addComponent(this.resourceGainComponentCreator.createComponent(param1));
         }
         if(_loc5_.firstChild.attributes.type == GalaxyWorldObjectCreator.TYPE_AMMUNITIONPACKAGE)
         {
            _loc3_.addComponent(this.ammoPackageComponentCreator.createComponent(param1));
         }
         _loc3_.addComponent(this.stringComponentCreator.createComponent(param1));
         _loc2_ = _loc3_;
         if(!_loc2_)
         {
            return null;
         }
         _loc2_.fillFromParamXML(_loc4_);
         return _loc2_;
      }
      
      public function updateVO(param1:Object, param2:VisualVO) : void
      {
         var _loc4_:BuildComponent = null;
         var _loc5_:HealthComponent = null;
         var _loc3_:GalaxyWorldObjectVO = param2 as GalaxyWorldObjectVO;
         if(_loc3_.composite)
         {
            _loc4_ = _loc3_.getComponent(BuildComponent.TYPE) as BuildComponent;
            _loc5_ = _loc3_.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(Boolean(param1) && Boolean(_loc4_))
            {
               _loc4_.objectProgressInMS = param1.PIS;
               _loc4_.objectBuildRestInMS = param1.RIS;
               _loc4_.buildingState = param1.S;
            }
            if(_loc5_)
            {
               if(param1.HP)
               {
                  _loc5_.hitpoints = param1.HP;
               }
               if(param1.MHP)
               {
                  _loc5_.maxHitpoints = param1.MHP;
               }
            }
         }
      }
      
      public function disposeList(param1:Vector.<GalaxyWorldObjectVO>) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         if(param1)
         {
            for each(_loc2_ in param1)
            {
               if(_loc2_)
               {
                  _loc2_.destroy();
               }
            }
         }
         return new Vector.<GalaxyWorldObjectVO>();
      }
   }
}

