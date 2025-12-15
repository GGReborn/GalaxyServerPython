package com.goodgamestudios.galaxy.constants
{
   import com.goodgamestudios.galaxy.outerspace.objects.outerspaceobject.PvEOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.objects.outerspaceobject.StationOuterSpaceObject;
   import com.goodgamestudios.galaxy.world.objects.background.immobile.ImmobileBackground;
   import com.goodgamestudios.galaxy.world.objects.building.basic.HqBasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.basic.PortalBasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.basic.SpaceportBasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.basic.TechBasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.booster.BoosterBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.booster.EnergyBoosterBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.booster.HitpointsBoosterBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.booster.SiliconBoosterBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.booster.TitanBoosterBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.decoration.DecorationBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.decoration.ResourceDecorationBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.DefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.EmpDefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.IonDefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.LaserDefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.PlasmaDefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.RailgunDefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.RocketDefenseBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.production.PopulationProductionBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.production.ProductionBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.production.ShipyardProductionBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.resource.EnergyResourceBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.resource.ResourceBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.resource.SiliconResourceBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.resource.TitanResourceBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.storage.ResourceStorageBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.storage.StorageBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.storage.UnitStorageBuilding;
   import com.goodgamestudios.galaxy.world.objects.drop.BasicDrop;
   import com.goodgamestudios.galaxy.world.objects.notification.HQDestroyedNotification;
   import com.goodgamestudios.galaxy.world.objects.notification.HonorNotification;
   import com.goodgamestudios.galaxy.world.objects.notification.ResourceNotification;
   import com.goodgamestudios.galaxy.world.objects.notification.TeaserHonorNotification;
   import com.goodgamestudios.galaxy.world.objects.notification.XPNotification;
   import com.goodgamestudios.galaxy.world.objects.rangebooster.BasicRangeBooster;
   import com.goodgamestudios.galaxy.world.objects.rangecircle.BasicRangeCircle;
   import com.goodgamestudios.galaxy.world.objects.tube.BuildingTube;
   import com.goodgamestudios.galaxy.world.objects.tube.MainTube;
   import com.goodgamestudios.galaxy.world.objects.tube.SecondaryTube;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.CorvetteUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.CruiserUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.DestroyerUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.DreadnoughtUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.EventSpyShipUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.FrigateUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.HarvesterUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.HeavyCruiserUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.HeavyDestroyerUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.HeavyFrigateUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.SpaceBusUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.unit.unit.WrackedCargoShipUnitUnit;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.EmpWeaponEffect;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.IonWeaponEffect;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.LaserWeaponEffect;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.PlasmaWeaponEffect;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.RailgunWeaponEffect;
   import com.goodgamestudios.galaxy.world.objects.weaponeffect.RocketWeaponEffect;
   
   public class Constants_Imports
   {
      
      private static const FORCE_EMBED_WORLD_BASIC_CLASSES:Array = [ImmobileBackground,MainTube,SecondaryTube,BuildingTube];
      
      private static const FORCE_EMBED_WORLD_BASIC_BUILDING_CLASSES:Array = [HqBasicBuilding,PortalBasicBuilding,SpaceportBasicBuilding,TechBasicBuilding];
      
      private static const FORCE_EMBED_WORLD_BOOSTER_BUILDING_CLASSES:Array = [BoosterBuilding,EnergyBoosterBuilding,SiliconBoosterBuilding,TitanBoosterBuilding,HitpointsBoosterBuilding];
      
      private static const FORCE_EMBED_WORLD_DECORATION_BUILDING_CLASSES:Array = [DecorationBuilding,ResourceDecorationBuilding];
      
      private static const FORCE_EMBED_WORLD_DEFENSE_BUILDING_CLASSES:Array = [DefenseBuilding,RocketDefenseBuilding,EmpDefenseBuilding,IonDefenseBuilding,LaserDefenseBuilding,PlasmaDefenseBuilding,RailgunDefenseBuilding];
      
      private static const FORCE_EMBED_WORLD_PRODUCTION_BUILDING_CLASSES:Array = [ProductionBuilding,PopulationProductionBuilding,ShipyardProductionBuilding];
      
      private static const FORCE_EMBED_WORLD_RESOURCE_BUILDING_CLASSES:Array = [ResourceBuilding,EnergyResourceBuilding,SiliconResourceBuilding,TitanResourceBuilding];
      
      private static const FORCE_EMBED_WORLD_STORAGE_BUILDING_CLASSES:Array = [StorageBuilding,ResourceStorageBuilding,UnitStorageBuilding];
      
      private static const FORCE_EMBED_WORLD_UNITS:Array = [SpaceBusUnitUnit,CorvetteUnitUnit,CruiserUnitUnit,DestroyerUnitUnit,DreadnoughtUnitUnit,FrigateUnitUnit,HarvesterUnitUnit,HeavyCruiserUnitUnit,HeavyDestroyerUnitUnit,HeavyFrigateUnitUnit,WrackedCargoShipUnitUnit,EventSpyShipUnitUnit];
      
      private static const FORCE_EMBED_WORLD_WEAPONEFFECTS:Array = [EmpWeaponEffect,LaserWeaponEffect,IonWeaponEffect,RailgunWeaponEffect,PlasmaWeaponEffect,RocketWeaponEffect];
      
      private static const FORCE_EMBED_WORLD_NOTIFICATIONS:Array = [XPNotification,HQDestroyedNotification,ResourceNotification,TeaserHonorNotification,HonorNotification];
      
      private static const FORCE_EMBED_WORLD_DROPS:Array = [BasicDrop];
      
      private static const FORCE_EMBED_WORLD_CIRCLES:Array = [BasicRangeCircle,BasicRangeBooster];
      
      private static const FORCE_EMBED_NPC_ICONS:Array = [NPC_0_Icon,NPC_7_Icon,NPC_8_Icon,NPC_9_Icon,NPC_2_Icon,NPC_3_Icon,NPC_4_Icon,NPC_5_Icon,NPC_6_Icon];
      
      private static const FORCE_EMBED_ALLIANCE_EFFECT_ICONS:Array = [Icon_Members,Icon_BonusXP,Icon_BonusBuild,Icon_BonusResearch,Icon_BonusUnitProduction,Icon_BonusXP,Icon_BonusHonor];
      
      private static const FORCE_EMBED_OUTERSPACE_OBJECTS:Array = [StationOuterSpaceObject,PvEOuterSpaceObject];
      
      public function Constants_Imports()
      {
         super();
      }
   }
}

