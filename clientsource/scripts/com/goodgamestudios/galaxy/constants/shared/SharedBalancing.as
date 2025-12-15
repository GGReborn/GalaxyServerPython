package com.goodgamestudios.galaxy.constants.shared
{
   public class SharedBalancing
   {
      
      public static const AMMUNITION_RELOAD_THRESHOLD:Number = 200;
      
      public static const AMMUNITION_RELOAD_DURATION:Number = 3 * 24 * 60 * 60;
      
      public static const CONSTRUCTION_SLOT_RENT_PREMIUM:Number = 625;
      
      public static const CONSTRUCTION_SLOT_RENT_TIME:Number = 604800;
      
      public static const BUILDING_FULL_REPAIR_TIME:Number = 1500;
      
      public static const BATTLE_SHIELD_TIME:Number = 1800;
      
      public static const BATTLE_MAX_DURATION_SECONDS:Number = 300;
      
      public static const BATTLE_TIME_BETWEEN_WAVES_SECONDS:Number = 10;
      
      public static const BATTLE_BUILDINGDISTANCE_RADIUS:Number = 3;
      
      public static const BATTLE_SPEEDUP_FACTOR:Number = 2;
      
      public static const BATTLE_SPEEDUP_DAMAGE_FACTOR:Number = 6;
      
      public static const BATTLE_WEAPONLOAD:Number = 10;
      
      public static const BATTLE_WEAPONLOAD_COUNT:Number = 3;
      
      public static const ALLIANCE_FOUND_COSTS:Number = 375;
      
      public static const ALLIANCE_MIN_LEVEL_FOR_DONATE_PREMIUM:Number = 20;
      
      public static const ALLIANCE_RENAMING_COSTS_TITAN:Number = 0;
      
      public static const ALLIANCE_RENAMING_COSTS_SILICON:Number = 0;
      
      public static const ALLIANCE_RENAMING_COSTS_ENERGY:Number = 0;
      
      public static const ALLIANCE_RENAMING_COSTS_PREMIUM:Number = 10000;
      
      public static const CANCEL_BUILD_PROGRESS_RESOURCE_PERCENT:Number = 50;
      
      public static const DISASSEMBLE_BUILDING_RESOURCE_PERCENT:Number = 15;
      
      public static const RESOURCES_TO_PREMIUM_TITAN_FACTOR:Number = 1;
      
      public static const RESOURCES_TO_PREMIUM_SILICON_FACTOR:Number = 1;
      
      public static const RESOURCES_TO_PREMIUM_ENERGY_FACTOR:Number = 4;
      
      public static const DAILYPRODUCTION:Number = 48977;
      
      public static const BUILDING_REPAIR_PREMIUM:Number = 19;
      
      public static const BUILDING_REPAIR_ALL_PREMIUM:Number = 125;
      
      public static const EMAIL_VALIDATION_PREMIUM:Number = 300;
      
      public static const NOOB_PROTECTION_SECONDS:Number = 259200;
      
      public static const BASE_TITAN_PRODUCTION:Number = 9;
      
      public static const BASE_SILICON_PRODUCTION:Number = 9;
      
      public static const BASE_ENERGY_PRODUCTION:Number = 1;
      
      public static const PORTALWARP_LOADING_TIME:Number = 1800;
      
      public static const SPACEPORT_LOADING_TIME:Number = 14400;
      
      public static const SPACEPORT_INSTANT_CAPACITY_COSTS:Number = 50;
      
      public static const PLAYER_CHANGE_FACTION_COSTS:Number = 12600;
      
      public static const BASE_CHANGE_NAME_COSTS:Number = 2500;
      
      public static const DISTANCE_SCALING_FACTOR:Number = 0.017;
      
      public function SharedBalancing()
      {
         super();
      }
      
      public static function calcPercentualHpBonusFromLevel(param1:Number) : Number
      {
         return Number(param1 / 20) * 100;
      }
      
      public static function calcPercentualDamageBonusFromLevel(param1:Number) : Number
      {
         return Number(param1 / 20) * 100;
      }
      
      public static function calcTitanBonusForLevelUp(param1:Number) : Number
      {
         var _loc2_:Number = Math.min(Math.exp(param1 * 0.16) * 30,15000);
         if(_loc2_ < 100)
         {
            return Math.round(_loc2_);
         }
         if(_loc2_ < 1000)
         {
            return Math.round(_loc2_ / 10) * 10;
         }
         if(_loc2_ < 10000)
         {
            return Math.round(_loc2_ / 100) * 100;
         }
         return Math.round(_loc2_ / 1000) * 1000;
      }
      
      public static function calcSiliconBonusForLevelUp(param1:Number) : Number
      {
         var _loc2_:Number = Math.min(Math.exp(param1 * 0.16) * 30,15000);
         if(_loc2_ < 100)
         {
            return Math.round(_loc2_);
         }
         if(_loc2_ < 1000)
         {
            return Math.round(_loc2_ / 10) * 10;
         }
         if(_loc2_ < 10000)
         {
            return Math.round(_loc2_ / 100) * 100;
         }
         return Math.round(_loc2_ / 1000) * 1000;
      }
      
      public static function calcEnergyBonusForLevelUp(param1:Number) : Number
      {
         var _loc2_:Number = Math.min(Math.exp(param1 * 0.16) * 30,15000);
         if(_loc2_ < 100)
         {
            return Number(Math.floor(Math.round(_loc2_) / 4));
         }
         if(_loc2_ < 1000)
         {
            return Number(Math.floor(Math.round(_loc2_ / 10) * 10 / 4));
         }
         if(_loc2_ < 10000)
         {
            return Number(Math.floor(Math.round(_loc2_ / 100) * 100 / 4));
         }
         return Number(Math.floor(Math.round(_loc2_ / 1000) * 1000 / 4));
      }
      
      public static function calcPremiumBonusForLevelUp(param1:Number) : Number
      {
         var _loc2_:Number = Number(param1 / 10);
         return Number(Math.ceil(_loc2_) * 10);
      }
      
      public static function calcTransportEnergyCosts(param1:Number, param2:Number, param3:Number) : Number
      {
         return Number(Math.ceil(Math.min(param1,param3) * 0.5 * Math.max(0.05,param2 / 55154)));
      }
      
      public static function calcSpaceportInstantCapacity(param1:Number) : Number
      {
         return Math.round(param1 * 0.25);
      }
      
      public static function calcLevelFromXP(param1:Number) : Number
      {
         if(param1 <= 1000)
         {
            return int(Math.sqrt(Math.pow(50 / 100,2) - 0 / 50 + param1 / 50) - 50 / 100 + 1);
         }
         if(param1 <= 3700)
         {
            return int(Math.sqrt(Math.pow(300 / 400,2) - 1000 / 200 + param1 / 200) - 300 / 400 + 5);
         }
         if(param1 <= 12900)
         {
            return int(Math.sqrt(Math.pow(1500 / 400,2) - 3700 / 200 + param1 / 200) - 1500 / 400 + 8);
         }
         if(param1 <= 42400)
         {
            return int(Math.sqrt(Math.pow(2650 / 1300,2) - 12900 / 650 + param1 / 650) - 2650 / 1300 + 12);
         }
         if(param1 <= 102400)
         {
            return int(Math.sqrt(Math.pow(9250 / 1100,2) - 42400 / 550 + param1 / 550) - 9250 / 1100 + 17);
         }
         if(param1 <= 194900)
         {
            return int(Math.sqrt(Math.pow(14500 / 1600,2) - 102400 / 800 + param1 / 800) - 14500 / 1600 + 22);
         }
         if(param1 <= 451400)
         {
            return int(Math.sqrt(Math.pow(16300 / 14000,2) - 194900 / 7000 + param1 / 7000) - 16300 / 14000 + 27);
         }
         if(param1 <= 922900)
         {
            return int(Math.sqrt(Math.pow(93050 / 500,2) - 451400 / 250 + param1 / 250) - 93050 / 500 + 32);
         }
         if(param1 <= 1406900)
         {
            return int(Math.sqrt(Math.pow(95550 / 500,2) - 922900 / 250 + param1 / 250) - 95550 / 500 + 37);
         }
         if(param1 <= 1998400)
         {
            return int(Math.sqrt(Math.pow(93300 / 10000,2) - 1406900 / 5000 + param1 / 5000) - 93300 / 10000 + 42);
         }
         return int(Math.sqrt(Math.pow(143300 / 10000,2) - 1998400 / 5000 + param1 / 5000) - 143300 / 10000 + 47);
      }
      
      public static function calcXpFromLevel(param1:Number) : Number
      {
         if(param1 <= 5)
         {
            return Math.round(50 * Math.pow(param1,2) - 50 * param1);
         }
         if(param1 <= 8)
         {
            return Math.round(200 * Math.pow(param1 - 5,2) + 300 * (param1 - 5) + 1000);
         }
         if(param1 <= 12)
         {
            return Math.round(200 * Math.pow(param1 - 8,2) + 1500 * (param1 - 8) + 3700);
         }
         if(param1 <= 17)
         {
            return Math.round(650 * Math.pow(param1 - 12,2) + 2650 * (param1 - 12) + 12900);
         }
         if(param1 <= 22)
         {
            return Math.round(550 * Math.pow(param1 - 17,2) + 9250 * (param1 - 17) + 42400);
         }
         if(param1 <= 27)
         {
            return Math.round(800 * Math.pow(param1 - 22,2) + 14500 * (param1 - 22) + 102400);
         }
         if(param1 <= 32)
         {
            return Math.round(7000 * Math.pow(param1 - 27,2) + 16300 * (param1 - 27) + 194900);
         }
         if(param1 <= 37)
         {
            return Math.round(250 * Math.pow(param1 - 32,2) + 93050 * (param1 - 32) + 451400);
         }
         if(param1 <= 42)
         {
            return Math.round(250 * Math.pow(param1 - 37,2) + 95550 * (param1 - 37) + 922900);
         }
         if(param1 <= 47)
         {
            return Math.round(5000 * Math.pow(param1 - 42,2) + 93300 * (param1 - 42) + 1406900);
         }
         return Math.round(5000 * Math.pow(param1 - 47,2) + 143300 * (param1 - 47) + 1998400);
      }
      
      public static function calcPremiumForResources(param1:Number, param2:Number, param3:Number) : Number
      {
         var _loc4_:Number = RESOURCES_TO_PREMIUM_TITAN_FACTOR * param1 + RESOURCES_TO_PREMIUM_SILICON_FACTOR * param2 + RESOURCES_TO_PREMIUM_ENERGY_FACTOR * param3;
         if(_loc4_ <= 1500)
         {
            return Number(Math.ceil(0.2 * _loc4_));
         }
         if(_loc4_ <= 20000)
         {
            return Number(Math.ceil(0.14 * _loc4_ + 90));
         }
         return Number(Math.ceil(0.11 * _loc4_ + 691));
      }
      
      public static function calcPremiumForTimeInSeconds(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = calcLevelFromXP(param2);
         return Math.max(1,int(Math.round(param1 * (3 / 60) * Math.min(1,Math.exp(_loc3_ * 0.05) - 1))));
      }
      
      public static function calcBaseInventoryMaxSize(param1:Number) : Number
      {
         return param1 * 5;
      }
      
      public static function calcGlobalInventorySlotPremiumCosts(param1:Number) : Number
      {
         return Number(Math.ceil(Math.pow(param1 - 4,1.75) * 15 / 10) * 10);
      }
      
      public static function isAttackPossibleByLevel(param1:Number, param2:Number) : Boolean
      {
         return param2 <= param1 * 2;
      }
      
      public static function getBuildTimeFactorForLevel(param1:Number) : Number
      {
         if(param1 == 5)
         {
            return 0.1;
         }
         if(param1 == 6)
         {
            return 0.1;
         }
         if(param1 == 7)
         {
            return 0.2;
         }
         if(param1 == 8)
         {
            return 0.4;
         }
         return 1;
      }
      
      private static function calcLoginBonusBaseValueResourcs(param1:Number) : Number
      {
         var _loc2_:Number = Number(Math.exp(param1 * 0.11) * 15);
         return Math.min(_loc2_,1000);
      }
      
      public static function roundBaseValueForLoginBonus(param1:Number) : Number
      {
         if(param1 < 100)
         {
            return Math.round(param1);
         }
         if(param1 < 1000)
         {
            return Math.round(param1 / 10) * 10;
         }
         if(param1 < 10000)
         {
            return Math.round(param1 / 100) * 100;
         }
         return Math.round(param1 / 1000) * 1000;
      }
      
      public static function calcLoginBonusTitanAndSilicon(param1:Number) : Number
      {
         var _loc2_:Number = calcLoginBonusBaseValueResourcs(param1);
         return roundBaseValueForLoginBonus(_loc2_);
      }
      
      public static function calcLoginBonusEnergy(param1:Number) : Number
      {
         var _loc2_:Number = calcLoginBonusBaseValueResourcs(param1) / 4;
         return roundBaseValueForLoginBonus(_loc2_);
      }
      
      public static function calcLoginBonusXP(param1:Number) : Number
      {
         var _loc2_:Number = Number(Math.exp(param1 * 0.11) * 15);
         var _loc3_:Number = Math.min(_loc2_,1000) * 0.25;
         return roundBaseValueForLoginBonus(_loc3_);
      }
      
      public static function calcLoginBonusPremium() : Number
      {
         return 40;
      }
   }
}

